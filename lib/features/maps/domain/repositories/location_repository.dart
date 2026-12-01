import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';

abstract class LocationRepository {
  Future<Result<LocationEntity>> getCurrentLocation();
  Future<Result<LocationEntity>> getAddressFromCoordinates({
    required double latitude,
    required double longitude,
  });
}
