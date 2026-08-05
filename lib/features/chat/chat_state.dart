import 'package:equatable/equatable.dart';
import 'package:nutrimind_ai/features/chat/chat_model.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatLoaded extends ChatState {
  final List<ChatMessageModel> messages;
  final bool isTyping;

  const ChatLoaded({
    required this.messages,
    this.isTyping = false,
  });

  @override
  List<Object?> get props => [messages, isTyping];
}

class ChatFailure extends ChatState {
  final String message;
  const ChatFailure(this.message);

  @override
  List<Object?> get props => [message];
}
