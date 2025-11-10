import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:somali_web/core/app_keys.dart';

import '../model/claim_model.dart';
import '../model/mp_model.dart';
import '../model/user_model.dart';

abstract class ClaimService {
  Future<List<ClaimModel>> getClaims({int limit = 20});
  Future<bool> updateStatus(String status, String id);
}

class ClaimServiceImpl implements ClaimService {
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<List<ClaimModel>> getClaims({
    int limit = 20,
    DocumentSnapshot? lastDoc,
  }) async {
    try {
      var queery = _firestore
          .collection(AppKeys.claimCollection)
          .orderBy("claimed_at", descending: true)
          .limit(limit);

      if (lastDoc != null) {
        queery = queery.startAfterDocument(lastDoc);
      }

      var snapshot = await queery.get();

      final claimList = snapshot.docs
          .map((doc) => ClaimModel.fromDocument(doc: doc, mp: null, user: null))
          .toList();

      final mpIds = claimList.map((v) => v.mpId).toSet().toList();
      final List<MpModel> mps = [];
      for (int i = 0; i < mpIds.length; i += limit) {
        final batch = mpIds.sublist(i, (i + limit).clamp(0, mpIds.length));
        final mpSnap = await _firestore
            .collection(AppKeys.mpCollection)
            .where(FieldPath.documentId, whereIn: batch)
            .get();

        mps.addAll(mpSnap.docs.map((doc) => MpModel.fromDocument(doc)));
      }
      final mpMap = {for (var u in mps) u.id: u};

      final userIds = claimList.map((v) => v.userId).toSet().toList();
      final List<UserModel> users = [];
      for (int i = 0; i < userIds.length; i += 10) {
        final batch = userIds.sublist(i, (i + 10).clamp(0, userIds.length));
        final userSnap = await _firestore
            .collection(AppKeys.userCollection)
            .where(FieldPath.documentId, whereIn: batch)
            .get();

        users.addAll(userSnap.docs.map((doc) => UserModel.fromMap(doc.data())));
      }
      final userMap = {for (var u in users) u.userId: u};

      return claimList.map((p) {
        return p.copyWith(mp: mpMap[p.mpId], claimedBy: userMap[p.userId]);
      }).toList();
    } on Exception catch (e) {
      debugPrint("Error to get mp rate history. Exception${e.toString()}");
      return [];
    }
  }

  @override
  Future<bool> updateStatus(String status, String id) async {
    try {
      await _firestore.collection(AppKeys.claimCollection).doc(id).update({
        "status": status.toString(),
      });
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
