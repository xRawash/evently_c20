import 'package:evently_app_abbas/features/events/data/models/event_model.dart';

abstract class EventDataSource {
  Future<void> addEvent(EventModel event);
  Future<void> updateEvent(EventModel event);
  Future<void> deleteEvent(EventModel event);
  Stream<List<EventModel>> getEventsStream(String categoryId);
  Stream<List<EventModel>> getFavEventsStream(String userId);
  Future<void> addEventToFav({
    required String userId,
    required String eventId,
  });
  Future<void> removeEventFromFav({
    required String userId,
    required String eventId,
  });
}
