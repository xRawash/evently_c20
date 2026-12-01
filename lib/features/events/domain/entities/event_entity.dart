import 'package:equatable/equatable.dart';

class EventEntity extends Equatable {
  final String id;
  final String ownerId;
  final String categoryId;
  final String title;
  final String description;
  final DateTime dateTime;
  final double? latitude;
  final double? longitude;
  final String? city;
  final String? country;
  final String? address;

  const EventEntity({
    required this.id,
    required this.ownerId,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.dateTime,
    this.latitude,
    this.longitude,
    this.city,
    this.country,
    this.address,
  });

  bool get hasLocation => latitude != null && longitude != null;

  String? get formattedLocation {
    if (address != null && address!.trim().isNotEmpty) {
      return address!.trim();
    }
    final parts = [city, country]
        .where((e) => e != null && e.trim().isNotEmpty)
        .cast<String>()
        .toList();
    if (parts.isNotEmpty) return parts.join(', ');
    if (hasLocation) {
      return '${latitude!.toStringAsFixed(4)}, ${longitude!.toStringAsFixed(4)}';
    }
    return null;
  }

  EventEntity copyWith({
    String? id,
    String? ownerId,
    String? categoryId,
    String? title,
    String? description,
    DateTime? dateTime,
    double? latitude,
    double? longitude,
    String? city,
    String? country,
    String? address,
  }) {
    return EventEntity(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      city: city ?? this.city,
      country: country ?? this.country,
      address: address ?? this.address,
    );
  }

  @override
  List<Object?> get props => [
        id,
        ownerId,
        categoryId,
        title,
        description,
        dateTime,
        latitude,
        longitude,
        city,
        country,
        address,
      ];
}
