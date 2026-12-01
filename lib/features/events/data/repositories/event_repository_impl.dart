import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/data/data_sources/event_data_source.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/data/models/event_model.dart';
import 'package:evently_app_abbas/features/events/domain/repositories/event_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: EventRepository)
class EventRepositoryImpl implements EventRepository {
  final EventDataSource _eventDataSource;

  EventRepositoryImpl(this._eventDataSource);

  @override
  Future<Result<void>> createEvent(EventEntity event) async {
    try {
      await _eventDataSource.addEvent(EventModel.fromEntity(event));
      return const Success(null);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to create event. Please try again.'),
      );
    }
  }

  @override
  Future<Result<void>> updateEvent(EventEntity event) async {
    try {
      await _eventDataSource.updateEvent(EventModel.fromEntity(event));
      return const Success(null);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to update event. Please try again.'),
      );
    }
  }

  @override
  Future<Result<void>> deleteEvent(EventEntity event) async {
    try {
      await _eventDataSource.deleteEvent(EventModel.fromEntity(event));
      return const Success(null);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to delete event. Please try again.'),
      );
    }
  }

  @override
  Stream<List<EventEntity>> getEventsStream(String categoryId) {
    return _eventDataSource.getEventsStream(categoryId);
  }

  @override
  Stream<List<EventEntity>> getFavEventsStream(String userId) {
    return _eventDataSource.getFavEventsStream(userId);
  }

  @override
  Future<Result<void>> addEventToFav({
    required String userId,
    required String eventId,
  }) async {
    try {
      await _eventDataSource.addEventToFav(userId: userId, eventId: eventId);
      return const Success(null);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to add event to favorites.'),
      );
    }
  }

  @override
  Future<Result<void>> removeEventFromFav({
    required String userId,
    required String eventId,
  }) async {
    try {
      await _eventDataSource.removeEventFromFav(
        userId: userId,
        eventId: eventId,
      );
      return const Success(null);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to remove event from favorites.'),
      );
    }
  }
}
