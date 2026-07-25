import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../core/config/env_config.dart';

enum WsConnectionState { connecting, connected, disconnected }

class SessionWebSocketDatasource {
  WebSocketChannel? _channel;
  final _eventController = StreamController<Map<String, dynamic>>.broadcast();
  WsConnectionState _connectionState = WsConnectionState.disconnected;

  Stream<Map<String, dynamic>> get eventStream => _eventController.stream;
  WsConnectionState get connectionState => _connectionState;

  void connect({required String sessionPin, required String token}) {
    final wsUrl = Uri.parse('${EnvConfig.instance.wsBaseUrl}/sessions/connect?pin=$sessionPin&token=$token');
    _connectionState = WsConnectionState.connecting;

    try {
      _channel = WebSocketChannel.connect(wsUrl);
      _connectionState = WsConnectionState.connected;

      _channel!.stream.listen(
        (message) {
          final decoded = jsonDecode(message as String) as Map<String, dynamic>;
          _eventController.add(decoded);
        },
        onError: (_) => _handleDisconnect(),
        onDone: () => _handleDisconnect(),
      );
    } catch (_) {
      _handleDisconnect();
    }
  }

  void sendSlideChange({required String slideId, required int slideIndex}) {
    if (_connectionState == WsConnectionState.connected) {
      _channel?.sink.add(jsonEncode({
        'type': 'SLIDE_CHANGE',
        'slide_id': slideId,
        'slide_index': slideIndex,
      }));
    }
  }

  void sendEmojiReaction({required String reactionType}) {
    if (_connectionState == WsConnectionState.connected) {
      _channel?.sink.add(jsonEncode({
        'type': 'EMOJI_REACTION',
        'reaction_type': reactionType,
      }));
    }
  }

  void _handleDisconnect() {
    _connectionState = WsConnectionState.disconnected;
  }

  void disconnect() {
    _channel?.sink.close();
    _handleDisconnect();
  }
}
