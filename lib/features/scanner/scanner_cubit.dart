import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutrimind_ai/core/api_key.dart';

import 'scan_result_model.dart';
import 'scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  ScannerCubit() : super(const ScannerInitial());

  final Dio _dio = Dio();
  final ImagePicker _picker = ImagePicker();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> pickAndAnalyzeImage({required bool fromCamera}) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 70,
      );

      if (pickedFile == null) return;

      emit(const ScannerAnalyzing());

      final bytes = await File(pickedFile.path).readAsBytes();
      final base64Image = base64Encode(bytes);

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
                  "text": "حلل الصورة دي وارجعلي بس JSON من غير أي نص زيادة بالشكل ده بالظبط: "
                      '{"foodName": "اسم الأكلة", "calories": رقم, "protein": رقم بالجرام, "carbs": رقم بالجرام, "fats": رقم بالجرام, "aiInsight": "نصيحة قصيرة عن الوجبة"}'
                },
                {
                  "inline_data": {
                    "mime_type": "image/jpeg",
                    "data": base64Image,
                  }
                }
              ]
            }
          ]
        },
      );

      final textResult = response.data['candidates'][0]['content']['parts'][0]
          ['text'] as String;

      final cleanJson =
          textResult.replaceAll('```json', '').replaceAll('```', '').trim();

      final parsedJson = jsonDecode(cleanJson);
      final result = ScanResultModel.fromJson(parsedJson, base64Image);

      emit(ScannerAnalyzed(result));
    } on DioException catch (e) {
      emit(ScannerFailure(
          'حصل خطأ في الاتصال: ${e.response?.data ?? e.message}'));
    } catch (e) {
      emit(const ScannerFailure('مقدرتش أحلل الصورة، حاول تاني بصورة أوضح'));
    }
  }

  Future<void> saveMeal(ScanResultModel result) async {
    emit(const ScannerSaving());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        emit(const ScannerFailure('المستخدم مش مسجل دخول'));
        return;
      }

      await _firestore.collection('users').doc(uid).collection('logs').add({
        ...result.toFirestoreMap(),
        'loggedAt': FieldValue.serverTimestamp(),
      });

      emit(const ScannerSaved());
    } catch (e) {
      emit(ScannerFailure('حصل خطأ وقت الحفظ: ${e.toString()}'));
    }
  }
}
