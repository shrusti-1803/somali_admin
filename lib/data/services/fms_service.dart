import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/fms_model.dart';

import '../../core/app_keys.dart';

abstract class FmsService {
  Future<List<FmsModel>> getFms();
  Future<String?> addFms(String name);
  Future<bool> updateFms(String id, String name);
  Future<bool> deleteFms(String id);
}

class FmsServiceImpl extends FmsService {
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<List<FmsModel>> getFms() async {
    try {
      final candidateSnapshot = await _firestore
          .collection(AppKeys.clanCollection)
          .get();

      return candidateSnapshot.docs.map((doc) {
        return FmsModel.fromDocument(doc: doc);
      }).toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<String?> addFms(String name) async {
    try {
      var data = await _firestore.collection(AppKeys.clanCollection).add({
        "name": name,
      });
      return data.id;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> updateFms(String id, String name) async {
    try {
      await _firestore.collection(AppKeys.clanCollection).doc(id).update({
        "name": name,
      });
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> deleteFms(String id) async {
    try {
      await _firestore.collection(AppKeys.clanCollection).doc(id).delete();
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
