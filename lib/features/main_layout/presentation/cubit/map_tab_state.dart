import 'package:equatable/equatable.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';

class MapTabState extends Equatable {
  final List<EventEntity> locatedEvents;
  final String? selectedEventId;
  final LocationEntity? userLocation;
  final double? cameraLat;
  final double? cameraLng;
  final int cameraMoveId;
  final bool isLoading;
  final String? errorMessage;
  final int errorId;

  const MapTabState({
    this.locatedEvents = const [],
    this.selectedEventId,
    this.userLocation,
    this.cameraLat,
    this.cameraLng,
    this.cameraMoveId = 0,
    this.isLoading = true,
    this.errorMessage,
    this.errorId = 0,
  });

  MapTabState copyWith({
    List<EventEntity>? locatedEvents,
    String? selectedEventId,
    LocationEntity? userLocation,
    double? cameraLat,
    double? cameraLng,
    int? cameraMoveId,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    int? errorId,
  }) {
    return MapTabState(
      locatedEvents: locatedEvents ?? this.locatedEvents,
      selectedEventId: selectedEventId ?? this.selectedEventId,
      userLocation: userLocation ?? this.userLocation,
      cameraLat: cameraLat ?? this.cameraLat,
      cameraLng: cameraLng ?? this.cameraLng,
      cameraMoveId: cameraMoveId ?? this.cameraMoveId,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      errorId: errorId ?? this.errorId,
    );
  }

  @override
  List<Object?> get props => [
        locatedEvents,
        selectedEventId,
        userLocation,
        cameraLat,
        cameraLng,
        cameraMoveId,
        isLoading,
        errorMessage,
        errorId,
      ];
}
