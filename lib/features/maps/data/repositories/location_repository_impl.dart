import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/maps/data/data_sources/location_data_source.dart';
import 'package:evently_app_abbas/features/maps/data/data_sources/location_data_source_impl.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:evently_app_abbas/features/maps/domain/repositories/location_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LocationRepository)
class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource _locationDataSource;

  LocationRepositoryImpl(this._locationDataSource);

  @override
  Future<Result<LocationEntity>> getCurrentLocation() async {
    try {
      final location = await _locationDataSource.getCurrentLocation();
      return Success(location);
    } on LocationServiceException catch (e) {
      return ErrorResult(LocationFailure(e.message));
    } catch (_) {
      return const ErrorResult(
        LocationFailure('Failed to get current location.'),
      );
    }
  }

  @override
  Future<Result<LocationEntity>> getAddressFromCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final location = await _locationDataSource.getAddressFromCoordinates(
        latitude: latitude,
        longitude: longitude,
      );
      return Success(location);
    } catch (_) {
      return Success(LocationEntity(latitude: latitude, longitude: longitude));
    }
  }
}
