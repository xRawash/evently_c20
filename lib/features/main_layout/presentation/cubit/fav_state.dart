import 'package:equatable/equatable.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';

class FavState extends Equatable {
  final List<EventEntity> events;
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;

  const FavState({
    this.events = const [],
    this.searchQuery = '',
    this.isLoading = true,
    this.errorMessage,
  });

  List<EventEntity> get filteredEvents {
    if (searchQuery.isEmpty) return events;
    return events
        .where((event) => event.title.toLowerCase().contains(searchQuery))
        .toList();
  }

  FavState copyWith({
    List<EventEntity>? events,
    String? searchQuery,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return FavState(
      events: events ?? this.events,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [events, searchQuery, isLoading, errorMessage];
}
