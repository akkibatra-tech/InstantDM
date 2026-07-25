class PresentationEntity {
  final String id;
  final String title;
  final String? description;
  final String? pinCode;
  final int slideCount;
  final bool isFavorite;
  final List<String> tags;
  final String? folderId;
  final String? thumbnailUrl;
  final DateTime createdAt;

  const PresentationEntity({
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
  });

  PresentationEntity copyWith({
    bool? isFavorite,
    String? folderId,
    List<String>? tags,
  }) {
    return PresentationEntity(
      id: id,
      title: title,
      description: description,
      pinCode: pinCode,
      slideCount: slideCount,
      isFavorite: isFavorite ?? this.isFavorite,
      tags: tags ?? this.tags,
      folderId: folderId ?? this.folderId,
      thumbnailUrl: thumbnailUrl,
      createdAt: createdAt,
    );
  }
}
