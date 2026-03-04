import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/io.dart';

class ChatProvider extends ChangeNotifier {
  late IOWebSocketChannel _channel;
  List<Map<String, dynamic>> messages = [];

  void connect(String userId) {
    _channel = IOWebSocketChannel.connect("ws://your-server.com/ws/$userId");

    _channel.stream.listen((data) {
      final message = jsonDecode(data);
      messages.add(message);
      notifyListeners();
    });
  }

  void sendMessage(String sender, String receiver, String text) {
    final message = {
      "sender": sender,
      "receiver": receiver,
      "message": text,
      "timestamp": DateTime.now().toIso8601String()
    };

    _channel.sink.add(jsonEncode(message));
    messages.add(message);
    notifyListeners();
  }

  void closeConnection() {
    _channel.sink.close();
  }
}
