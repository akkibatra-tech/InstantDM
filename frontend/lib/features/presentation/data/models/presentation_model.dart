import '../domain/entities/presentation_entity.dart';

class PresentationModel extends PresentationEntity {
  const PresentationModel({
    required super.id,
    required super.title,
    super.description,
    super.pinCode,
    super.slideCount,
    super.isFavorite,
    super.tags,
    super.folderId,
    super.thumbnailUrl,
    required super.createdAt,
  });

  factory PresentationModel.fromJson(Map<String, dynamic> json) {
    return PresentationModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      pinCode: json['pin_code'] as String?,
      slideCount: json['slide_count'] as int? ?? 0,
      isFavorite: json['is_favorite'] as bool? ?? false,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      folderId: json['folder_id'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'pin_code': pinCode,
      'slide_count': slideCount,
      'is_favorite': isFavorite,
      'tags': tags,
      'folder_id': folderId,
      'thumbnail_url': thumbnailUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
