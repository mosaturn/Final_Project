import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'home_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeInitial());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  StreamSubscription? _logsSubscription;
  StreamSubscription? _waterSubscription;
  Map<String, dynamic> _userData = {};
  int _totalCalories = 0;
  int _totalWaterMl = 0;

  void loadHomeData() async {
    emit(const HomeLoading());

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      emit(const HomeFailure('المستخدم مش مسجل دخول'));
      return;
    }

    try {
      final userDoc = await _firestore.collection('users').doc(uid).get();
      _userData = userDoc.data() ?? {};

      final startOfDay = DateTime.now().copyWith(
        hour: 0,
        minute: 0,
        second: 0,
        millisecond: 0,
      );

      _logsSubscription?.cancel();
      _logsSubscription = _firestore
          .collection('users')
          .doc(uid)
          .collection('logs')
          .where('loggedAt', isGreaterThanOrEqualTo: startOfDay)
          .snapshots()
          .listen((snapshot) {
        _totalCalories = 0;
        for (final doc in snapshot.docs) {
          _totalCalories += (doc.data()['calories'] as num? ?? 0).toInt();
        }
        _emitCurrentState();
      }, onError: (e) {
        emit(HomeFailure('حصل خطأ: ${e.toString()}'));
      });

      _waterSubscription?.cancel();
      _waterSubscription = _firestore
          .collection('users')
          .doc(uid)
          .collection('waterLogs')
          .where('loggedAt', isGreaterThanOrEqualTo: startOfDay)
          .snapshots()
          .listen((snapshot) {
        _totalWaterMl = 0;
        for (final doc in snapshot.docs) {
          _totalWaterMl += (doc.data()['amountMl'] as num? ?? 0).toInt();
        }
        _emitCurrentState();
      }, onError: (e) {
        emit(HomeFailure('حصل خطأ: ${e.toString()}'));
      });
    } catch (e) {
      emit(HomeFailure('حصل خطأ: ${e.toString()}'));
    }
  }

  void _emitCurrentState() {
    emit(HomeSuccess(HomeModel(
      userName: _userData['name'] ?? 'User',
      dailyGoal: (_userData['dailyCalorieGoal'] as num? ?? 2000).toInt(),
      caloriesConsumed: _totalCalories,
      streakDays: (_userData['streakDays'] as num? ?? 0).toInt(),
      waterConsumedMl: _totalWaterMl,
      waterGoalMl: 2000,
    )));
  }

  @override
  Future<void> close() {
    _logsSubscription?.cancel();
    _waterSubscription?.cancel();
    return super.close();
  }
}
