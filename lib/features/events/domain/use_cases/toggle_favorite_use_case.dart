import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/domain/repositories/event_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ToggleFavoriteUseCase {
  final EventRepository _eventRepository;

  ToggleFavoriteUseCase(this._eventRepository);

  Future<Result<void>> call({
    required String userId,
    required String eventId,
    required bool isCurrentlyFavorite,
  }) {
    if (isCurrentlyFavorite) {
      return _eventRepository.removeEventFromFav(
        userId: userId,
        eventId: eventId,
      );
    }
    return _eventRepository.addEventToFav(
      userId: userId,
      eventId: eventId,
    );
  }
}
