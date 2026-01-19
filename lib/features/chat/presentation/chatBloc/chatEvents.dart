abstract class Chatevents {}

class SendMessageEvent extends Chatevents {
  final String data;
  final String email;
  SendMessageEvent({required this.data, required this.email});
}

class GetMessagesEvent extends Chatevents {}
