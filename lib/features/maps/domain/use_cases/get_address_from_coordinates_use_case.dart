import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:evently_app_abbas/features/maps/domain/repositories/location_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAddressFromCoordinatesUseCase {
  final LocationRepository _locationRepository;

  GetAddressFromCoordinatesUseCase(this._locationRepository);

  Future<Result<LocationEntity>> call({
    required double latitude,
    required double longitude,
  }) {
    return _locationRepository.getAddressFromCoordinates(
      latitude: latitude,
      longitude: longitude,
    );
  }
}
