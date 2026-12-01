import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';

class EventModel extends EventEntity {
  const EventModel({
    required super.id,
    required super.ownerId,
    required super.categoryId,
    required super.title,
    required super.description,
    required super.dateTime,
    super.latitude,
    super.longitude,
    super.city,
    super.country,
    super.address,
  });

  factory EventModel.fromEntity(EventEntity entity) {
    return EventModel(
      id: entity.id,
      ownerId: entity.ownerId,
      categoryId: entity.categoryId,
      title: entity.title,
      description: entity.description,
      dateTime: entity.dateTime,
      latitude: entity.latitude,
      longitude: entity.longitude,
      city: entity.city,
      country: entity.country,
      address: entity.address,
    );
  }

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      ownerId: json['ownerId'] as String? ?? '',
      id: json['id'] as String? ?? '',
      categoryId: json['categoryId'] as String? ?? '1',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      dateTime:
          DateTime.tryParse(json['dateTime'] as String? ?? '') ?? DateTime.now(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      city: json['city'] as String?,
      country: json['country'] as String?,
      address: json['address'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ownerId': ownerId,
      'id': id,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'city': city,
      'country': country,
      'address': address,
    };
  }
}
