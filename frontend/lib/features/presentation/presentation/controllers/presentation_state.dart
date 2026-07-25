import '../../domain/entities/presentation_entity.dart';

enum PresentationStateStatus { initial, loading, success, error }

class PresentationState {
  final PresentationStateStatus status;
  final List<PresentationEntity> items;
  final String searchQuery;
  final bool favoritesOnly;
  final String? errorMessage;

  const PresentationState({
    this.status = PresentationStateStatus.initial,
    this.items = const [],
    this.searchQuery = '',
    this.favoritesOnly = false,
    this.errorMessage,
  });

  PresentationState copyWith({
    PresentationStateStatus? status,
    List<PresentationEntity>? items,
    String? searchQuery,
    bool? favoritesOnly,
    String? errorMessage,
  }) {
    return PresentationState(
      status: status ?? this.status,
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      favoritesOnly: favoritesOnly ?? this.favoritesOnly,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
