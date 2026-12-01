import 'package:evently_app_abbas/features/maps/data/data_sources/location_data_source.dart';
import 'package:evently_app_abbas/features/maps/data/models/location_model.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';

class LocationServiceException implements Exception {
  final String message;
  const LocationServiceException(this.message);
}

@LazySingleton(as: LocationDataSource)
class LocationDataSourceImpl implements LocationDataSource {
  @override
  Future<LocationModel> getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationServiceException(
        'Location services are disabled. Please enable GPS.',
      );
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw const LocationServiceException('Location permission was denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw const LocationServiceException(
        'Location permissions are permanently denied. Please enable them in settings.',
      );
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    return getAddressFromCoordinates(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }

  @override
  Future<LocationModel> getAddressFromCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final placemarks = await Geocoding().placemarkFromCoordinates(
        latitude,
        longitude,
      );
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final city = (place.locality != null && place.locality!.isNotEmpty)
            ? place.locality
            : place.administrativeArea;
        final street =
            (place.thoroughfare != null && place.thoroughfare!.isNotEmpty)
                ? place.thoroughfare
                : place.street;
        final houseNo =
            (place.subThoroughfare != null && place.subThoroughfare!.isNotEmpty)
                ? place.subThoroughfare
                : null;
        return LocationModel(
          latitude: latitude,
          longitude: longitude,
          city: city,
          country: place.country,
          street: street,
          houseNo: houseNo,
        );
      }
    } catch (_) {
      // Fallback to coordinates if reverse geocoding fails or is offline.
    }
    return LocationModel(latitude: latitude, longitude: longitude);
  }
}
