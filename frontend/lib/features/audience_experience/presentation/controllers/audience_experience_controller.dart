import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/entities/audience_qna_entity.dart';

class AudienceExperienceState {
  final Set<String> bookmarkedSlideIds;
  final Map<String, String> slideNotes;
  final List<AudienceQnaEntity> qnaList;

  const AudienceExperienceState({
    this.bookmarkedSlideIds = const {},
    this.slideNotes = const {},
    this.qnaList = const [],
  });

  AudienceExperienceState copyWith({
    Set<String>? bookmarkedSlideIds,
    Map<String, String>? slideNotes,
    List<AudienceQnaEntity>? qnaList,
  }) {
    return AudienceExperienceState(
      bookmarkedSlideIds: bookmarkedSlideIds ?? this.bookmarkedSlideIds,
      slideNotes: slideNotes ?? this.slideNotes,
      qnaList: qnaList ?? this.qnaList,
    );
  }
}

final audienceExperienceControllerProvider =
    StateNotifierProvider<AudienceExperienceController, AudienceExperienceState>((ref) {
  return AudienceExperienceController();
});

class AudienceExperienceController extends StateNotifier<AudienceExperienceState> {
  AudienceExperienceController()
      : super(const AudienceExperienceState(
          qnaList: [
            AudienceQnaEntity(
              id: 'q_1',
              questionText: 'What is the expected latency for global WebSocket slide sync?',
              upvotesCount: 14,
            ),
            AudienceQnaEntity(
              id: 'q_2',
              questionText: 'Is the Qdrant vector database self-hosted in Docker?',
              upvotesCount: 8,
            ),
          ],
        ));

  void toggleBookmark(String slideId) {
    final updated = Set<String>.from(state.bookmarkedSlideIds);
    if (updated.contains(slideId)) {
      updated.remove(slideId);
    } else {
      updated.add(slideId);
    }
    state = state.copyWith(bookmarkedSlideIds: updated);
  }

  void saveNote(String slideId, String noteText) {
    final updated = Map<String, String>.from(state.slideNotes);
    updated[slideId] = noteText;
    state = state.copyWith(slideNotes: updated);
  }

  void submitQuestion(String questionText) {
    final newQuestion = AudienceQnaEntity(
      id: 'q_${DateTime.now().millisecondsSinceEpoch}',
      questionText: questionText,
      upvotesCount: 1,
    );
    state = state.copyWith(qnaList: [newQuestion, ...state.qnaList]);
  }

  void upvoteQuestion(String questionId) {
    final updated = state.qnaList.map((item) {
      if (item.id == questionId) {
        final newHasUpvoted = !item.userHasUpvoted;
        return item.copyWith(
          userHasUpvoted: newHasUpvoted,
          upvotesCount: newHasUpvoted ? item.upvotesCount + 1 : item.upvotesCount - 1,
        );
      }
      return item;
    }).toList();
    state = state.copyWith(qnaList: updated);
  }
}
