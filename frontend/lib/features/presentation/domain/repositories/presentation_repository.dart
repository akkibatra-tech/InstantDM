import '../entities/presentation_entity.dart';

abstract class PresentationRepository {
  Future<List<PresentationEntity>> getPresentations({
    String? searchQuery,
    String? folderId,
    bool? favoritesOnly,
  });

  Future<PresentationEntity> uploadDocument({
    required String filePath,
    required String fileName,
  });

  Future<void> toggleFavorite({required String presentationId});

  Future<void> deletePresentation({required String presentationId});
}
