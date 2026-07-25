class AudienceQnaEntity {
  final String id;
  final String questionText;
  final int upvotesCount;
  final bool isAnswered;
  final bool userHasUpvoted;

  const AudienceQnaEntity({
    required this.id,
    required this.questionText,
    required this.upvotesCount,
    this.isAnswered = false,
    this.userHasUpvoted = false,
  });

  AudienceQnaEntity copyWith({
    int? upvotesCount,
    bool? userHasUpvoted,
  }) {
    return AudienceQnaEntity(
      id: id,
      questionText: questionText,
      upvotesCount: upvotesCount ?? this.upvotesCount,
      isAnswered: isAnswered,
      userHasUpvoted: userHasUpvoted ?? this.userHasUpvoted,
    );
  }
}
