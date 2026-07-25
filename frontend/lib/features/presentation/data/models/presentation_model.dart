import '../../domain/entities/presentation_entity.dart';

class PresentationModel extends PresentationEntity {
  @override
  final String id;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String? pinCode;
  @override
  final int slideCount;
  @override
  final bool isFavorite;
  @override
  final List<String> tags;
  @override
  final String? folderId;
  @override
  final String? thumbnailUrl;
  @override
  final DateTime createdAt;

  const PresentationModel({
    required this.id,
    required this.title,
    this.description,
    this.pinCode,
    this.slideCount = 0,
    this.isFavorite = false,
    this.tags = const [],
    this.folderId,
    this.thumbnailUrl,
    required this.createdAt,
  }) : super(
          id: id,
          title: title,
          description: description,
          pinCode: pinCode,
          slideCount: slideCount,
          isFavorite: isFavorite,
          tags: tags,
          folderId: folderId,
          thumbnailUrl: thumbnailUrl,
          createdAt: createdAt,
        );

  factory PresentationModel.fromJson(Map<String, dynamic> json) {
    return PresentationModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      pinCode: json['pin_code'] as String?,
      slideCount: json['slide_count'] as int? ?? 0,
      isFavorite: json['is_favorite'] as bool? ?? false,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      folderId: json['folder_id'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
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
