import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/core_providers.dart';
import '../../domain/repositories/presentation_repository.dart';
import '../../data/datasources/presentation_remote_datasource.dart';
import '../../data/repositories/presentation_repository_impl.dart';
import 'presentation_state.dart';

final presentationRepositoryProvider = Provider<PresentationRepository>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  final localCache = ref.watch(localCacheProvider);
  final remoteDatasource = PresentationRemoteDatasource(dioClient);
  return PresentationRepositoryImpl(remoteDatasource, localCache);
});

final presentationListControllerProvider =
    StateNotifierProvider<PresentationListController, PresentationState>((ref) {
  final repository = ref.watch(presentationRepositoryProvider);
  return PresentationListController(repository);
});

class PresentationListController extends StateNotifier<PresentationState> {
  final PresentationRepository _repository;

  PresentationListController(this._repository) : super(const PresentationState()) {
    fetchPresentations();
  }

  Future<void> fetchPresentations() async {
    state = state.copyWith(status: PresentationStateStatus.loading);
    try {
      final items = await _repository.getPresentations(
        searchQuery: state.searchQuery,
        favoritesOnly: state.favoritesOnly,
      );
      state = state.copyWith(status: PresentationStateStatus.success, items: items);
    } catch (e) {
      state = state.copyWith(
        status: PresentationStateStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
    fetchPresentations();
  }

  void toggleFavoritesFilter() {
    state = state.copyWith(favoritesOnly: !state.favoritesOnly);
    fetchPresentations();
  }
}
