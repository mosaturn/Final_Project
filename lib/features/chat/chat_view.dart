import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/widgets/chat_massage.dart';
import '../../core/theme/app_theme.dart';
import '../../core/language/app_strings.dart';

import '../../core/widgets/typing_bubble.dart';
import 'chat_cubit.dart';
import 'chat_state.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatCubit(),
      child: const _ChatViewBody(),
    );
  }
}

class _ChatViewBody extends StatefulWidget {
  const _ChatViewBody();

  @override
  State<_ChatViewBody> createState() => _ChatViewBodyState();
}

class _ChatViewBodyState extends State<_ChatViewBody> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  void _send(BuildContext context) {
    final text = _textController.text;
    if (text.trim().isEmpty) return;
    context.read<ChatCubit>().sendMessage(text);
    _textController.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.tr('ask_ai'))),
      body: SafeArea(
        child: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            if (state is ChatFailure) {
              return Center(child: Text(state.message));
            }

            final chatState = state as ChatLoaded;

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: chatState.messages.length +
                        (chatState.isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == chatState.messages.length) {
                        return const TypingBubble();
                      }
                      return ChatMessageBubble(
                          message: chatState.messages[index]);
                    },
                  ),
                ),
                _buildInputBar(context),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: AppStrings.tr('type_message'),
                border: InputBorder.none,
              ),
              onSubmitted: (_) => _send(context),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: AppColors.primaryGreen),
            onPressed: () => _send(context),
          ),
        ],
      ),
    );
  }
}
