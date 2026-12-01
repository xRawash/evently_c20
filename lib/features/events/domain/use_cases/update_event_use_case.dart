import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/domain/repositories/event_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateEventUseCase {
  final EventRepository _eventRepository;

  UpdateEventUseCase(this._eventRepository);

  Future<Result<void>> call(EventEntity event) {
    return _eventRepository.updateEvent(event);
  }
}
