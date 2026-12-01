import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/domain/repositories/event_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFavEventsStreamUseCase {
  final EventRepository _eventRepository;

  GetFavEventsStreamUseCase(this._eventRepository);

  Stream<List<EventEntity>> call(String userId) {
    return _eventRepository.getFavEventsStream(userId);
  }
}
