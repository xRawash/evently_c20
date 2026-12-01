import 'package:equatable/equatable.dart';

class EventEntity extends Equatable {
  final String id;
  final String ownerId;
  final String categoryId;
  final String title;
  final String description;
  final DateTime dateTime;

  const EventEntity({
    required this.id,
    required this.ownerId,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.dateTime,
  });

  EventEntity copyWith({
    String? id,
    String? ownerId,
    String? categoryId,
    String? title,
    String? description,
    DateTime? dateTime,
  }) {
    return EventEntity(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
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
      ];
}
