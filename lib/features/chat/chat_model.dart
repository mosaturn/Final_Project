class ChatMessageModel {
  final String text;
  final bool isUser; // true = رسالة المستخدم, false = رد الـ AI
  final DateTime time;

  ChatMessageModel({
    required this.text,
    required this.isUser,
    required this.time,
  });
}
