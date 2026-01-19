import 'package:scholar_chat/core/constants.dart';

class Message {
  final String message;
  final String id;
  Message(this.message, this.id);

  factory Message.fromJson(jsonData) {
    final data = jsonData.data() as Map<String, dynamic>?;
    return Message(
      data?[kMessage] ?? '',
      data?['id'] ?? '',
    );
  }
}
