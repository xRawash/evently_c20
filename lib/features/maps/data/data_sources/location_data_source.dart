import 'package:evently_app_abbas/features/maps/data/models/location_model.dart';

abstract class LocationDataSource {
  Future<LocationModel> getCurrentLocation();
  Future<LocationModel> getAddressFromCoordinates({
    required double latitude,
    required double longitude,
  });
}
