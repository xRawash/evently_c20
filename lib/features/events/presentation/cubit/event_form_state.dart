import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum EventFormStatus { initial, loading, success, error }

class EventFormState extends Equatable {
  final String selectedCategoryId;
  final DateTime dateTime;
  final EventFormStatus status;
  final String? successMessage;
  final String? errorMessage;

  const EventFormState({
    required this.selectedCategoryId,
    required this.dateTime,
    this.status = EventFormStatus.initial,
    this.successMessage,
    this.errorMessage,
  });

  TimeOfDay get timeOfDay => TimeOfDay.fromDateTime(dateTime);

  EventFormState copyWith({
    String? selectedCategoryId,
    DateTime? dateTime,
    EventFormStatus? status,
    String? successMessage,
    bool clearSuccess = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return EventFormState(
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      dateTime: dateTime ?? this.dateTime,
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
        status,
        successMessage,
        errorMessage,
      ];
}
