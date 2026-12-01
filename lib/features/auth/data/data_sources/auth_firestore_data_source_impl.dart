import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_abbas/features/auth/data/data_sources/auth_data_source.dart';
import 'package:evently_app_abbas/features/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthDataSource)
class AuthFirestoreDataSourceImpl implements AuthDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;

  static const String _googleServerClientId =
      '249340315739-m3ff47n74k3da51lumklbin7vgeg5bjc.apps.googleusercontent.com';

  AuthFirestoreDataSourceImpl(
    this._firebaseAuth,
    this._firestore,
    this._googleSignIn,
  );

  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  @override
  String? getCurrentUserId() => _firebaseAuth.currentUser?.uid;

  @override
  Future<void> addUserToFireStore(UserModel user) {
    return _usersCollection.doc(user.id).set(user.toJson());
  }

  @override
  Future<UserModel?> getUserById(String uid) async {
    final snapshot = await _usersCollection.doc(uid).get();
    if (!snapshot.exists || snapshot.data() == null) {
      return null;
    }
    return UserModel.fromJson(snapshot.data()!);
  }

  @override
  Stream<UserModel?> watchUser(String uid) {
    return _usersCollection.doc(uid).snapshots().map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) {
        return null;
      }
      return UserModel.fromJson(snapshot.data()!);
    });
  }

  @override
  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) {
    return _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<UserCredential> createUserWithEmailAndPassword(
    String email,
    String password,
  ) {
    return _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<UserModel?> signInWithGoogle() async {
    await _googleSignIn.initialize(serverClientId: _googleServerClientId);
    final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
    final GoogleSignInAuthentication googleAuth = googleUser.authentication;
    final AuthCredential credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    final uid = userCredential.user!.uid;

    UserModel? user = await getUserById(uid);
    if (user == null) {
      user = UserModel(
        id: uid,
        name: googleUser.displayName ?? '',
        email: googleUser.email,
      );
      await addUserToFireStore(user);
    }
    return user;
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
