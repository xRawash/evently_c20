import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final List<String> favEvents;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.favEvents = const [],
  });

  UserEntity copyWith({
    String? id,
    String? name,
    String? email,
    List<String>? favEvents,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      favEvents: favEvents ?? this.favEvents,
    );
  }

  @override
  List<Object?> get props => [id, name, email, favEvents];
}
