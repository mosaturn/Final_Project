import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'profile_model.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(const ProfileLoading());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> loadProfile() async {
    emit(const ProfileLoading());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        emit(const ProfileFailure('المستخدم مش مسجل دخول'));
        return;
      }

      final doc = await _firestore.collection('users').doc(uid).get();
      final data = doc.data() ?? {};

      emit(ProfileLoaded(ProfileModel(
        name: data['name'] ?? 'User',
        email: data['email'] ?? '',
        dailyCalorieGoal: (data['dailyCalorieGoal'] as num? ?? 2000).toInt(),
      )));
    } catch (e) {
      emit(ProfileFailure('حصل خطأ: ${e.toString()}'));
    }
  }

  Future<void> updateDailyGoal(int newGoal) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return;

      await _firestore.collection('users').doc(uid).update({
        'dailyCalorieGoal': newGoal,
      });

      loadProfile();
    } catch (e) {
      emit(ProfileFailure('حصل خطأ: ${e.toString()}'));
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    emit(const ProfileLoggedOut());
  }
}
