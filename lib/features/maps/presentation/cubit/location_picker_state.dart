import 'package:equatable/equatable.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';

class LocationPickerState extends Equatable {
  final LocationEntity? selectedLocation;
  final bool isLoading;
  final String? errorMessage;
  final int errorId;

  const LocationPickerState({
    this.selectedLocation,
    this.isLoading = false,
    this.errorMessage,
    this.errorId = 0,
  });

  LocationPickerState copyWith({
    LocationEntity? selectedLocation,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    int? errorId,
  }) {
    return LocationPickerState(
      selectedLocation: selectedLocation ?? this.selectedLocation,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      errorId: errorId ?? this.errorId,
    );
  }

  @override
  List<Object?> get props => [selectedLocation, isLoading, errorMessage, errorId];
}
