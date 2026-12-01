import 'package:equatable/equatable.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';

class HomeState extends Equatable {
  final String selectedCategoryId;
  final List<EventEntity> events;
  final bool isLoading;
  final String? errorMessage;
  final String? feedbackMessage;
  final bool isFeedbackError;
  final int feedbackId;

  const HomeState({
    this.selectedCategoryId = '0',
    this.events = const [],
    this.isLoading = true,
    this.errorMessage,
    this.feedbackMessage,
    this.isFeedbackError = false,
    this.feedbackId = 0,
  });

  HomeState copyWith({
    String? selectedCategoryId,
    List<EventEntity>? events,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    String? feedbackMessage,
    bool? isFeedbackError,
    int? feedbackId,
  }) {
    return HomeState(
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      events: events ?? this.events,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      feedbackMessage: feedbackMessage ?? this.feedbackMessage,
      isFeedbackError: isFeedbackError ?? this.isFeedbackError,
      feedbackId: feedbackId ?? this.feedbackId,
    );
  }

  @override
  List<Object?> get props => [
        selectedCategoryId,
        events,
        isLoading,
        errorMessage,
        feedbackMessage,
        isFeedbackError,
        feedbackId,
      ];
}
