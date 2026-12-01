import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:evently_app_abbas/features/maps/domain/repositories/location_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCurrentLocationUseCase {
  final LocationRepository _locationRepository;

  GetCurrentLocationUseCase(this._locationRepository);

  Future<Result<LocationEntity>> call() {
    return _locationRepository.getCurrentLocation();
  }
}
