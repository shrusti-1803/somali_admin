import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_keys.dart';
import 'package:somali_web/data/services/firebase_service.dart';

abstract class RatingService {
  Future<bool> deleteRating(String id);
}

class RatingServiceImpl extends RatingService {
  final _firebaseService = Get.find<FirebaseService>();
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<bool> deleteRating(String id) async {
    try {
      await _firestore.collection(AppKeys.rateCollection).doc(id).delete();
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
