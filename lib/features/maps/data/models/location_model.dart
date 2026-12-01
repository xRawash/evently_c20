import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';

class LocationModel extends LocationEntity {
  const LocationModel({
    required super.latitude,
    required super.longitude,
    super.city,
    super.country,
    super.street,
    super.houseNo,
  });
}
