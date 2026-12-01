import 'package:equatable/equatable.dart';

class LocationEntity extends Equatable {
  final double latitude;
  final double longitude;
  final String? city;
  final String? country;
  final String? street;
  final String? houseNo;

  const LocationEntity({
    required this.latitude,
    required this.longitude,
    this.city,
    this.country,
    this.street,
    this.houseNo,
  });

  String get formattedAddress {
    final parts = [city, country]
        .where((e) => e != null && e.trim().isNotEmpty)
        .cast<String>()
        .toList();
    if (parts.isNotEmpty) return parts.join(', ');
    return '${latitude.toStringAsFixed(4)}, ${longitude.toStringAsFixed(4)}';
  }

  String get detailedAddress {
    final parts = <String>[];
    void addUnique(String? value) {
      final trimmed = value?.trim();
      if (trimmed == null || trimmed.isEmpty) return;
      final alreadyIncluded = parts.any(
        (existing) => existing.toLowerCase().contains(trimmed.toLowerCase()),
      );
      if (!alreadyIncluded) parts.add(trimmed);
    }

    addUnique(city);
    addUnique(street);
    addUnique(houseNo);

    if (parts.isNotEmpty) return parts.join(', ');
    return formattedAddress;
  }

  LocationEntity copyWith({
    double? latitude,
    double? longitude,
    String? city,
    String? country,
    String? street,
    String? houseNo,
  }) {
    return LocationEntity(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      city: city ?? this.city,
      country: country ?? this.country,
      street: street ?? this.street,
      houseNo: houseNo ?? this.houseNo,
    );
  }

  @override
  List<Object?> get props => [latitude, longitude, city, country, street, houseNo];
}
