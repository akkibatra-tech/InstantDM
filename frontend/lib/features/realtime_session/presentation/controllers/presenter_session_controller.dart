import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/session_entity.dart';
import '../../data/datasources/session_websocket_datasource.dart';

final sessionWsDatasourceProvider = Provider<SessionWebSocketDatasource>((ref) {
  return SessionWebSocketDatasource();
});

final presenterSessionControllerProvider =
    StateNotifierProvider<PresenterSessionController, SessionEntity>((ref) {
  final wsDatasource = ref.watch(sessionWsDatasourceProvider);
  return PresenterSessionController(wsDatasource);
});

class PresenterSessionController extends StateNotifier<SessionEntity> {
  final SessionWebSocketDatasource _wsDatasource;

  PresenterSessionController(this._wsDatasource)
      : super(const SessionEntity(
          id: 'sess_100',
          presentationId: 'pres_1',
          sessionPin: '884920',
          activeSlideId: 'slide_1',
          activeSlideIndex: 0,
          status: SessionStatus.live,
          audienceCount: 24,
        ));

  void nextSlide() {
    final nextIndex = state.activeSlideIndex + 1;
    state = state.copyWith(activeSlideIndex: nextIndex);
    _wsDatasource.sendSlideChange(
      slideId: 'slide_${nextIndex + 1}',
      slideIndex: nextIndex,
    );
  }

  void previousSlide() {
    if (state.activeSlideIndex > 0) {
      final prevIndex = state.activeSlideIndex - 1;
      state = state.copyWith(activeSlideIndex: prevIndex);
      _wsDatasource.sendSlideChange(
        slideId: 'slide_${prevIndex + 1}',
        slideIndex: prevIndex,
      );
    }
  }

  void pauseSession() {
    state = state.copyWith(status: SessionStatus.paused);
  }

  void resumeSession() {
    state = state.copyWith(status: SessionStatus.live);
  }

  void endSession() {
    state = state.copyWith(status: SessionStatus.ended);
    _wsDatasource.disconnect();
  }
}
