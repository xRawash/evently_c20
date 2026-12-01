import 'dart:async';

import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/get_events_stream_use_case.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/map_tab_state.dart';
import 'package:evently_app_abbas/features/maps/domain/use_cases/get_current_location_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class MapTabCubit extends Cubit<MapTabState> {
  final GetEventsStreamUseCase _getEventsStreamUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;

  StreamSubscription<List<EventEntity>>? _eventsSubscription;

  MapTabCubit(
    this._getEventsStreamUseCase,
    this._getCurrentLocationUseCase,
  ) : super(const MapTabState());

  void loadMapEvents() {
    _eventsSubscription?.cancel();
    _eventsSubscription = _getEventsStreamUseCase('0').listen(
      (events) {
        if (isClosed) return;
        final located = events.where((e) => e.hasLocation).toList();
        final shouldCenterFirst =
            state.cameraLat == null && located.isNotEmpty;
        emit(state.copyWith(
          locatedEvents: located,
          selectedEventId: state.selectedEventId ??
              (located.isNotEmpty ? located.first.id : null),
          cameraLat: shouldCenterFirst ? located.first.latitude : null,
          cameraLng: shouldCenterFirst ? located.first.longitude : null,
          cameraMoveId:
              shouldCenterFirst ? state.cameraMoveId + 1 : state.cameraMoveId,
          isLoading: false,
          clearError: true,
        ));
      },
      onError: (_) {
        if (isClosed) return;
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load events on map.',
          errorId: state.errorId + 1,
        ));
      },
    );
  }

  void selectEvent(EventEntity event) {
    if (!event.hasLocation) return;
    emit(state.copyWith(
      selectedEventId: event.id,
      cameraLat: event.latitude,
      cameraLng: event.longitude,
      cameraMoveId: state.cameraMoveId + 1,
    ));
  }

  Future<void> locateUser() async {
    final result = await _getCurrentLocationUseCase();
    if (isClosed) return;
    switch (result) {
      case Success(data: final location):
        emit(state.copyWith(
          userLocation: location,
          cameraLat: location.latitude,
          cameraLng: location.longitude,
          cameraMoveId: state.cameraMoveId + 1,
          clearError: true,
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          errorMessage: failure.message,
          errorId: state.errorId + 1,
        ));
    }
  }

  @override
  Future<void> close() {
    _eventsSubscription?.cancel();
    return super.close();
  }
}
