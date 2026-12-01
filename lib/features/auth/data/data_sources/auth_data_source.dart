import 'package:evently_app_abbas/features/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthDataSource {
  String? getCurrentUserId();
  Future<void> addUserToFireStore(UserModel user);
  Future<UserModel?> getUserById(String uid);
  Stream<UserModel?> watchUser(String uid);
  Future<UserCredential> signInWithEmailAndPassword(
      String email, String password);
  Future<UserCredential> createUserWithEmailAndPassword(
      String email, String password);
  Future<UserModel?> signInWithGoogle();
  Future<void> signOut();
}
