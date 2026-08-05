import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutrimind_ai/features/auth/login_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      emit(const AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_mapFirebaseError(e.code)));
    } catch (_) {
      emit(const AuthFailure('حصل خطأ غير متوقع، حاول تاني'));
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      await _firestore.collection('users').doc(credential.user!.uid).set({
        'name': name.trim(),
        'email': email.trim(),
        'createdAt': FieldValue.serverTimestamp(),
        'dailyCalorieGoal': 2000,
      });

      emit(const AuthSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_mapFirebaseError(e.code)));
    } catch (_) {
      emit(const AuthFailure('حصل خطأ غير متوقع، حاول تاني'));
    }
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'مفيش حساب بالإيميل ده';
      case 'wrong-password':
        return 'الباسورد غلط';
      case 'invalid-email':
        return 'صيغة الإيميل غلط';
      case 'invalid-credential':
        return 'الإيميل أو الباسورد غلط';
      case 'email-already-in-use':
        return 'الإيميل ده مستخدم بالفعل';
      case 'weak-password':
        return 'الباسورد ضعيف، اختار باسورد أقوى';
      case 'too-many-requests':
        return 'محاولات كتير، حاول بعد شوية';
      case 'network-request-failed':
        return 'تأكد إنك متصل بالإنترنت';
      default:
        return 'حصل خطأ ($code)';
    }
  }
}
