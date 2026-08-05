import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutrimind_ai/features/history/history_model.dart';

import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(const HistoryLoading());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  StreamSubscription? _subscription;

  void loadHistory() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      emit(const HistoryFailure('المستخدم مش مسجل دخول'));
      return;
    }

    _subscription?.cancel();
    _subscription = _firestore
        .collection('users')
        .doc(uid)
        .collection('logs')
        .orderBy('loggedAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      final logs = snapshot.docs
          .map((doc) => HistoryLogModel.fromFirestore(doc.id, doc.data()))
          .toList();
      emit(HistoryLoaded(logs));
    }, onError: (e) {
      emit(HistoryFailure('حصل خطأ: ${e.toString()}'));
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
