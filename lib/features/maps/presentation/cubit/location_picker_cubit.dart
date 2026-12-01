import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:evently_app_abbas/features/maps/domain/use_cases/get_address_from_coordinates_use_case.dart';
import 'package:evently_app_abbas/features/maps/domain/use_cases/get_current_location_use_case.dart';
import 'package:evently_app_abbas/features/maps/presentation/cubit/location_picker_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LocationPickerCubit extends Cubit<LocationPickerState> {
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetAddressFromCoordinatesUseCase _getAddressFromCoordinatesUseCase;

  LocationPickerCubit(
    this._getCurrentLocationUseCase,
    this._getAddressFromCoordinatesUseCase,
  ) : super(const LocationPickerState());

  void setInitialLocation(LocationEntity? initialLocation) {
    if (initialLocation != null) {
      emit(state.copyWith(selectedLocation: initialLocation));
    } else {
      locateUser();
    }
  }

  Future<void> locateUser() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _getCurrentLocationUseCase();
    if (isClosed) return;
    switch (result) {
      case Success(data: final location):
        emit(state.copyWith(
          selectedLocation: location,
          isLoading: false,
          clearError: true,
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
          errorId: state.errorId + 1,
        ));
    }
  }

  Future<void> pickPoint({
    required double latitude,
    required double longitude,
  }) async {
    emit(state.copyWith(
      selectedLocation: LocationEntity(
        latitude: latitude,
        longitude: longitude,
      ),
      isLoading: true,
      clearError: true,
    ));

    final result = await _getAddressFromCoordinatesUseCase(
      latitude: latitude,
      longitude: longitude,
    );
    if (isClosed) return;
    switch (result) {
      case Success(data: final location):
        emit(state.copyWith(
          selectedLocation: location,
          isLoading: false,
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
          errorId: state.errorId + 1,
        ));
    }
  }
}
