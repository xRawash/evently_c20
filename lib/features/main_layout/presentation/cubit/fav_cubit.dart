import 'dart:async';

import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/get_fav_events_stream_use_case.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/toggle_favorite_use_case.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/fav_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class FavCubit extends Cubit<FavState> {
  final GetFavEventsStreamUseCase _getFavEventsStreamUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;

  StreamSubscription<List<EventEntity>>? _favSubscription;

  FavCubit(
    this._getFavEventsStreamUseCase,
    this._toggleFavoriteUseCase,
  ) : super(const FavState());

  void loadFavEvents(String userId) {
    _favSubscription?.cancel();
    if (userId.isEmpty) {
      emit(state.copyWith(events: const [], isLoading: false, clearError: true));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    _favSubscription = _getFavEventsStreamUseCase(userId).listen(
      (events) {
        if (!isClosed) {
          emit(state.copyWith(
            events: events,
            isLoading: false,
            clearError: true,
          ));
        }
      },
      onError: (_) {
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: 'Something went wrong',
          ));
        }
      },
    );
  }

  void setSearchQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (state.searchQuery == normalized) return;
    emit(state.copyWith(searchQuery: normalized));
  }

  Future<void> removeFavorite({
    required String userId,
    required String eventId,
  }) async {
    if (userId.isEmpty) return;
    await _toggleFavoriteUseCase(
      userId: userId,
      eventId: eventId,
      isCurrentlyFavorite: true,
    );
  }

  @override
  Future<void> close() {
    _favSubscription?.cancel();
    return super.close();
  }
}
