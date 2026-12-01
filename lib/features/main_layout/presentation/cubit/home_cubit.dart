import 'dart:async';

import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/get_events_stream_use_case.dart';
import 'package:evently_app_abbas/features/events/domain/use_cases/toggle_favorite_use_case.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetEventsStreamUseCase _getEventsStreamUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;

  StreamSubscription<List<EventEntity>>? _eventsSubscription;

  HomeCubit(
    this._getEventsStreamUseCase,
    this._toggleFavoriteUseCase,
  ) : super(const HomeState());

  void loadEvents([String categoryId = '0']) {
    _eventsSubscription?.cancel();
    emit(state.copyWith(
      selectedCategoryId: categoryId,
      isLoading: true,
      clearError: true,
    ));

    _eventsSubscription = _getEventsStreamUseCase(categoryId).listen(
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

  void selectCategory(String categoryId) {
    if (state.selectedCategoryId == categoryId && _eventsSubscription != null) {
      return;
    }
    loadEvents(categoryId);
  }

  Future<void> toggleFavorite({
    required String userId,
    required String eventId,
    required bool isCurrentlyFavorite,
  }) async {
    if (userId.isEmpty) {
      emit(state.copyWith(
        feedbackMessage: 'Please sign in first.',
        isFeedbackError: true,
        feedbackId: state.feedbackId + 1,
      ));
      return;
    }

    final result = await _toggleFavoriteUseCase(
      userId: userId,
      eventId: eventId,
      isCurrentlyFavorite: isCurrentlyFavorite,
    );

    if (isClosed) return;
    switch (result) {
      case Success():
        emit(state.copyWith(
          feedbackMessage: isCurrentlyFavorite
              ? 'Removed from favorites'
              : 'Added to favorites',
          isFeedbackError: false,
          feedbackId: state.feedbackId + 1,
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          feedbackMessage: failure.message,
          isFeedbackError: true,
          feedbackId: state.feedbackId + 1,
        ));
    }
  }

  @override
  Future<void> close() {
    _eventsSubscription?.cancel();
    return super.close();
  }
}
