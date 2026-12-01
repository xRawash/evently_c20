import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';

class EventModel extends EventEntity {
  const EventModel({
    required super.id,
    required super.ownerId,
    required super.categoryId,
    required super.title,
    required super.description,
    required super.dateTime,
  });

  factory EventModel.fromEntity(EventEntity entity) {
    return EventModel(
      id: entity.id,
      ownerId: entity.ownerId,
      categoryId: entity.categoryId,
      title: entity.title,
      description: entity.description,
      dateTime: entity.dateTime,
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
    };
  }
}
