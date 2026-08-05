import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/api_key.dart';
import 'package:nutrimind_ai/core/language/app_strings.dart';
import 'package:nutrimind_ai/features/chat/chat_model.dart';

import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit()
      : super(ChatLoaded(messages: [
          ChatMessageModel(
            text: AppStrings.tr('ai_greeting'),
            isUser: false,
            time: DateTime.now(),
          ),
        ]));

  final Dio _dio = Dio();

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final currentMessages = (state as ChatLoaded).messages;

    final updatedMessages = [
      ...currentMessages,
      ChatMessageModel(text: text, isUser: true, time: DateTime.now()),
    ];
    emit(ChatLoaded(messages: updatedMessages, isTyping: true));

    try {
      final response = await _dio.post(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-latest:generateContent',
        options: Options(
          headers: {
            'x-goog-api-key': ApiKey.geminiApiKer,
            'Content-Type': 'application/json',
          },
        ),
        data: {
          "contents": [
            {
              "parts": [
                {
                  "text":
                      "إنت مساعد غذائي ذكي اسمه NutriMind AI. رد بالعربي المصري بشكل ودود ومختصر (سطرين تلاتة كحد أقصى) على السؤال ده: $text"
                }
              ]
            }
          ]
        },
      );

      final aiReply = response.data['candidates'][0]['content']['parts'][0]
          ['text'] as String;

      _emitAiReply(updatedMessages, aiReply.trim());
    } on DioException catch (_) {
      _emitAiReply(updatedMessages, AppStrings.tr('chat_error'));
    } catch (_) {
      _emitAiReply(updatedMessages, AppStrings.tr('chat_error'));
    }
  }

  /// دالة صغيرة بنستخدمها بدل ما نكرر نفس الـ emit مرتين
  void _emitAiReply(List<ChatMessageModel> previousMessages, String text) {
    emit(ChatLoaded(
      messages: [
        ...previousMessages,
        ChatMessageModel(text: text, isUser: false, time: DateTime.now()),
      ],
      isTyping: false,
    ));
  }
}
