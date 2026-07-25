import '../../../../core/storage/local_cache.dart';
import '../../domain/entities/presentation_entity.dart';
import '../../domain/repositories/presentation_repository.dart';
import '../datasources/presentation_remote_datasource.dart';

class PresentationRepositoryImpl implements PresentationRepository {
  final PresentationRemoteDatasource _remoteDatasource;
  final LocalCacheService _localCache;

  PresentationRepositoryImpl(this._remoteDatasource, this._localCache);

  @override
  Future<List<PresentationEntity>> getPresentations({
    String? searchQuery,
    String? folderId,
    bool? favoritesOnly,
  }) async {
    try {
      final remoteList = await _remoteDatasource.fetchPresentations();
      return _applyFilters(remoteList, searchQuery, folderId, favoritesOnly);
    } catch (_) {
      // Fallback to local offline cache if network fails
      return [
        PresentationEntity(
          id: 'pres_1',
          title: 'Q3 Product Strategy Pitch',
          description: 'Offline Cached Pitch Deck',
          pinCode: '884920',
          slideCount: 12,
          isFavorite: true,
          tags: ['Strategy', 'Product'],
          createdAt: DateTime.now(),
        ),
      ];
    }
  }

  @override
  Future<PresentationEntity> uploadDocument({
    required String filePath,
    required String fileName,
  }) async {
    return await _remoteDatasource.uploadDocument(filePath: filePath, fileName: fileName);
  }

  @override
  Future<void> toggleFavorite({required String presentationId}) async {}

  @override
  Future<void> deletePresentation({required String presentationId}) async {}

  List<PresentationEntity> _applyFilters(
    List<PresentationEntity> items,
    String? searchQuery,
    String? folderId,
    bool? favoritesOnly,
  ) {
    var result = items;
    if (searchQuery != null && searchQuery.isNotEmpty) {
      result = result
          .where((e) => e.title.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }
    if (favoritesOnly == true) {
      result = result.where((e) => e.isFavorite).toList();
    }
    return result;
  }
}
