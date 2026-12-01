import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/create_event_use_case.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/delete_event_use_case.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/update_event_use_case.dart';
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_state.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class EventFormCubit extends Cubit<EventFormState> {
  final CreateEventUseCase _createEventUseCase;
  final UpdateEventUseCase _updateEventUseCase;
  final DeleteEventUseCase _deleteEventUseCase;

  EventFormCubit(
    this._createEventUseCase,
    this._updateEventUseCase,
    this._deleteEventUseCase,
  ) : super(
          EventFormState(
            selectedCategoryId: '1',
            dateTime: DateTime.now(),
          ),
        );

  void initForUpdate(EventEntity event) {
    final location = event.hasLocation
        ? LocationEntity(
            latitude: event.latitude!,
            longitude: event.longitude!,
            city: event.city,
            country: event.country,
          )
        : null;
    emit(state.copyWith(
      selectedCategoryId: event.categoryId,
      dateTime: event.dateTime,
      location: location,
      status: EventFormStatus.initial,
      clearSuccess: true,
      clearError: true,
    ));
  }

  void selectCategory(String categoryId) {
    emit(state.copyWith(selectedCategoryId: categoryId));
  }

  void setDate(DateTime date) {
    final currentTime = state.timeOfDay;
    emit(state.copyWith(
      dateTime: date.copyWith(
        hour: currentTime.hour,
        minute: currentTime.minute,
      ),
    ));
  }

  void setTime(TimeOfDay time) {
    emit(state.copyWith(
      dateTime: state.dateTime.copyWith(
        hour: time.hour,
        minute: time.minute,
      ),
    ));
  }

  void setLocation(LocationEntity location) {
    emit(state.copyWith(location: location));
  }

  Future<void> createEvent({
    required String ownerId,
    required String title,
    required String description,
    String? address,
  }) async {
    emit(state.copyWith(
      status: EventFormStatus.loading,
      clearSuccess: true,
      clearError: true,
    ));
    final trimmedAddress = address?.trim();
    final event = EventEntity(
      id: '',
      ownerId: ownerId,
      categoryId: state.selectedCategoryId,
      title: title.trim(),
      description: description.trim(),
      dateTime: state.dateTime,
      latitude: state.location?.latitude,
      longitude: state.location?.longitude,
      city: state.location?.city,
      country: state.location?.country,
      address: (trimmedAddress != null && trimmedAddress.isNotEmpty)
          ? trimmedAddress
          : null,
    );

    final result = await _createEventUseCase(event);
    switch (result) {
      case Success():
        emit(state.copyWith(
          status: EventFormStatus.success,
          successMessage: 'Event added successfully',
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: EventFormStatus.error,
          errorMessage: failure.message,
        ));
    }
  }

  Future<void> updateEvent({
    required EventEntity originalEvent,
    required String title,
    required String description,
    String? address,
  }) async {
    emit(state.copyWith(
      status: EventFormStatus.loading,
      clearSuccess: true,
      clearError: true,
    ));
    final trimmedAddress = address?.trim();
    final updatedEvent = originalEvent.copyWith(
      title: title.trim(),
      description: description.trim(),
      categoryId: state.selectedCategoryId,
      dateTime: state.dateTime,
      latitude: state.location?.latitude,
      longitude: state.location?.longitude,
      city: state.location?.city,
      country: state.location?.country,
      address: (trimmedAddress != null && trimmedAddress.isNotEmpty)
          ? trimmedAddress
          : null,
    );

    final result = await _updateEventUseCase(updatedEvent);
    switch (result) {
      case Success():
        emit(state.copyWith(
          status: EventFormStatus.success,
          successMessage: 'Event updated successfully',
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: EventFormStatus.error,
          errorMessage: failure.message,
        ));
    }
  }

  Future<void> deleteEvent(EventEntity event) async {
    emit(state.copyWith(
      status: EventFormStatus.loading,
      clearSuccess: true,
      clearError: true,
    ));
    final result = await _deleteEventUseCase(event);
    switch (result) {
      case Success():
        emit(state.copyWith(
          status: EventFormStatus.success,
          successMessage: 'Event deleted successfully',
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: EventFormStatus.error,
          errorMessage: failure.message,
        ));
    }
  }
}
