import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_abbas/features/events/data/data_sources/event_data_source.dart';
import 'package:evently_app_abbas/features/events/data/models/event_model.dart';
import 'package:evently_app_abbas/features/auth/data/models/user_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: EventDataSource)
class EventFirestoreDataSourceImpl implements EventDataSource {
  final FirebaseFirestore _firestore;

  EventFirestoreDataSourceImpl(this._firestore);

  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get _eventsCollection =>
      _firestore.collection('Events');

  @override
  Future<void> addEvent(EventModel event) {
    final docRef = _eventsCollection.doc();
    final eventWithId = EventModel.fromEntity(event.copyWith(id: docRef.id));
    return docRef.set(eventWithId.toJson());
  }

  @override
  Future<void> updateEvent(EventModel event) {
    return _eventsCollection.doc(event.id).update(event.toJson());
  }

  @override
  Future<void> deleteEvent(EventModel event) async {
    if (event.ownerId.isNotEmpty) {
      await _usersCollection.doc(event.ownerId).update({
        'favEvents': FieldValue.arrayRemove([event.id]),
      });
    }
    await _eventsCollection.doc(event.id).delete();
  }

  @override
  Stream<List<EventModel>> getEventsStream(String categoryId) {
    Query<Map<String, dynamic>> query = _eventsCollection;
    if (categoryId != '0') {
      query = query.where('categoryId', isEqualTo: categoryId);
    }
    return query.snapshots().map((snapshot) {
      final events =
          snapshot.docs.map((doc) => EventModel.fromJson(doc.data())).toList();
      events.sort((a, b) => b.dateTime.compareTo(a.dateTime));
      return events;
    });
  }

  @override
  Stream<List<EventModel>> getFavEventsStream(String userId) {
    if (userId.isEmpty) return Stream.value([]);

    late StreamController<List<EventModel>> controller;
    StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? userSub;
    final List<StreamSubscription<QuerySnapshot<Map<String, dynamic>>>>
        eventSubs = [];

    void cancelEventSubs() {
      for (final sub in eventSubs) {
        sub.cancel();
      }
      eventSubs.clear();
    }

    void subscribeToFavEvents(List<String> favIds) {
      cancelEventSubs();
      if (favIds.isEmpty) {
        if (!controller.isClosed) controller.add([]);
        return;
      }

      const int chunkSize = 30;
      final List<List<String>> chunks = [];
      for (int i = 0; i < favIds.length; i += chunkSize) {
        chunks.add(
          favIds.sublist(
            i,
            i + chunkSize > favIds.length ? favIds.length : i + chunkSize,
          ),
        );
      }

      final List<List<EventModel>> chunkResults =
          List.generate(chunks.length, (_) => []);

      for (int i = 0; i < chunks.length; i++) {
        final int chunkIndex = i;
        final sub = _eventsCollection
            .where('id', whereIn: chunks[chunkIndex])
            .snapshots()
            .listen(
          (snap) {
            chunkResults[chunkIndex] = snap.docs
                .map((doc) => EventModel.fromJson(doc.data()))
                .toList();
            final allEvents = chunkResults.expand((e) => e).toList()
              ..sort((a, b) => b.dateTime.compareTo(a.dateTime));
            if (!controller.isClosed) controller.add(allEvents);
          },
          onError: (e) {
            if (!controller.isClosed) controller.addError(e);
          },
        );
        eventSubs.add(sub);
      }
    }

    controller = StreamController<List<EventModel>>(
      onListen: () {
        userSub = _usersCollection.doc(userId).snapshots().listen(
          (userSnap) {
            if (!userSnap.exists || userSnap.data() == null) {
              subscribeToFavEvents([]);
              return;
            }
            final user = UserModel.fromJson(userSnap.data()!);
            subscribeToFavEvents(user.favEvents);
          },
          onError: (e) {
            if (!controller.isClosed) controller.addError(e);
          },
        );
      },
      onCancel: () {
        userSub?.cancel();
        cancelEventSubs();
      },
    );

    return controller.stream;
  }

  @override
  Future<void> addEventToFav({
    required String userId,
    required String eventId,
  }) {
    return _usersCollection.doc(userId).update({
      'favEvents': FieldValue.arrayUnion([eventId]),
    });
  }

  @override
  Future<void> removeEventFromFav({
    required String userId,
    required String eventId,
  }) {
    return _usersCollection.doc(userId).update({
      'favEvents': FieldValue.arrayRemove([eventId]),
    });
  }
}
