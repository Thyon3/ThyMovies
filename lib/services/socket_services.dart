import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket _socket;

  void connect(String userId) {
    _socket = IO.io(
      'http://10.0.2.2:3000',
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setQuery({'userId': userId})
          .build(),
    );

    _socket.connect();

    _socket.onConnect((_) {
      print('✅ Socket connected for user $userId');
    });

    _socket.onDisconnect((_) {
      print('❌ Socket disconnected');
    });
  }

  void emitLike(String bookId) {
    _socket.emit('like', {'bookId': bookId});
  }

  void onLikesUpdated(void Function(Map<String, dynamic>) callback) {
    _socket.on('likesUpdated', (data) {
      callback(data);
    });
  }

  void disconnect() {
    _socket.disconnect();
  }
}
