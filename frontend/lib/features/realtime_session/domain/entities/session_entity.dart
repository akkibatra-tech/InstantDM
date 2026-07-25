enum SessionStatus { scheduled, live, paused, ended }

class SessionEntity {
  final String id;
  final String presentationId;
  final String sessionPin;
  final String activeSlideId;
  final int activeSlideIndex;
  final SessionStatus status;
  final int audienceCount;

  const SessionEntity({
    required this.id,
    required this.presentationId,
    required this.sessionPin,
    required this.activeSlideId,
    required this.activeSlideIndex,
    required this.status,
    required this.audienceCount,
  });

  SessionEntity copyWith({
    String? activeSlideId,
    int? activeSlideIndex,
    SessionStatus? status,
    int? audienceCount,
  }) {
    return SessionEntity(
      id: id,
      presentationId: presentationId,
      sessionPin: sessionPin,
      activeSlideId: activeSlideId ?? this.activeSlideId,
      activeSlideIndex: activeSlideIndex ?? this.activeSlideIndex,
      status: status ?? this.status,
      audienceCount: audienceCount ?? this.audienceCount,
    );
  }
}
