import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';

abstract class EventRepository {
  Future<Result<void>> createEvent(EventEntity event);
  Future<Result<void>> updateEvent(EventEntity event);
  Future<Result<void>> deleteEvent(EventEntity event);
  Stream<List<EventEntity>> getEventsStream(String categoryId);
  Stream<List<EventEntity>> getFavEventsStream(String userId);
  Future<Result<void>> addEventToFav({
    required String userId,
    required String eventId,
  });
  Future<Result<void>> removeEventFromFav({
    required String userId,
    required String eventId,
  });
}
