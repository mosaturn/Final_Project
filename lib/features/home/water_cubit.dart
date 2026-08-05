import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'water_state.dart';

class WaterCubit extends Cubit<WaterState> {
  WaterCubit() : super(const WaterInitial());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addWater(int amountMl) async {
    emit(const WaterSaving());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        emit(const WaterFailure('المستخدم مش مسجل دخول'));
        return;
      }

      await _firestore
          .collection('users')
          .doc(uid)
          .collection('waterLogs')
          .add({
        'amountMl': amountMl,
        'loggedAt': FieldValue.serverTimestamp(),
      });

      emit(const WaterSaved());
    } catch (e) {
      emit(WaterFailure('حصل خطأ: ${e.toString()}'));
    }
  }
}
