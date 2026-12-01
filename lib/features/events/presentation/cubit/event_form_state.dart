import 'package:equatable/equatable.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:flutter/material.dart';

enum EventFormStatus { initial, loading, success, error }

class EventFormState extends Equatable {
  final String selectedCategoryId;
  final DateTime dateTime;
  final LocationEntity? location;
  final EventFormStatus status;
  final String? successMessage;
  final String? errorMessage;

  const EventFormState({
    required this.selectedCategoryId,
    required this.dateTime,
    this.location,
    this.status = EventFormStatus.initial,
    this.successMessage,
    this.errorMessage,
  });

  TimeOfDay get timeOfDay => TimeOfDay.fromDateTime(dateTime);

  EventFormState copyWith({
    String? selectedCategoryId,
    DateTime? dateTime,
    LocationEntity? location,
    EventFormStatus? status,
    String? successMessage,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return EventFormState(
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      status: status ?? this.status,
      successMessage:
          clearSuccess ? null : (successMessage ?? this.successMessage),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        selectedCategoryId,
        dateTime,
        location,
        status,
        successMessage,
        errorMessage,
      ];
}
