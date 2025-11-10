import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/rendering.dart';
import 'package:get/utils.dart';
import 'package:somali_web/data/model/management_model.dart';
import 'package:somali_web/data/model/model_with_doc.dart';
import 'package:somali_web/data/model/user_model.dart';

import '../../core/app_keys.dart';

abstract class SettingService {
  Future<ModelWithDoc<List<UserModel>>> getUsers({
    DocumentSnapshot? lastDoc,
    int? limit,
  });
  Future<List<ManagementModel>> getManagements();
  Future<bool> addManagement(ManagementModel model);
}

class SettingServiceImpl extends SettingService {
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<ModelWithDoc<List<UserModel>>> getUsers({
    DocumentSnapshot<Object?>? lastDoc,
    int? limit,
  }) async {
    try {
      Query regionQuery = _firestore
          .collection(AppKeys.userCollection)
          .limit(limit ?? 10);

      if (lastDoc != null) {
        regionQuery = regionQuery.startAfterDocument(lastDoc);
      }

      final regionSnapshot = await regionQuery.get();

      if (regionSnapshot.docs.isNotEmpty) {
        lastDoc = regionSnapshot.docs.last;
      }

      var users = regionSnapshot.docs
          .map((e) => UserModel.fromMap(e.data() as Map<String, dynamic>))
          .toList();

      return ModelWithDoc<List<UserModel>>(lastDoc: lastDoc, items: users);
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<ManagementModel>> getManagements() async {
    try {
      var docs = await _firestore
          .collection(AppKeys.managementCollections)
          .get();
      return docs.docs.map((e) => ManagementModel.fromJson(e.data())).toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> addManagement(ManagementModel model) async {
    try {
      await _firestore
          .collection(AppKeys.managementCollections)
          .doc(model.email.removeAllWhitespace)
          .set(model.toJson());
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
