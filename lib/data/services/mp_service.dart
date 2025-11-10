import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/services/firebase_service.dart';

import '../../core/app_keys.dart';
import '../model/comment_model.dart';
import '../model/mp_model.dart';
import '../model/mp_poll_model.dart';
import '../model/user_model.dart';
import '../model/vote_model.dart';

abstract class MpService {
  Future<List<MpModel>> getMps();
  Future<String?> addMp({required MpModel model, required Uint8List image});
  Future<bool> saveMp(List<MpModel> mpList);
  Future<List<CommentModel>> getCommnetList({
    required String mpId,
    DocumentSnapshot? lastDoc,
  });
  Future<String?> updateMp({required MpModel model, required Uint8List? image});
  Future<bool> deleteMp(String id);

  Future<List<MpPollModel>> fetchMpPolls({
    DocumentSnapshot? lastDoc,
    int limit = 5,
  });
  Future saveMpPoll({
    required String hopNo,
    required String clanName,
    required String regionName,
    required List<MpModel> items,
  });
  Future<List<VoteModel>> getVoteList(String id, List<MpModel> mps);
  Future<bool> activeInactivePoll({
    required String pollId,
    required bool isActive,
  });
}

class MpServiceImpl extends MpService {
  final _firestore = FirebaseFirestore.instance;
  final _firebaseService = Get.find<FirebaseService>();

  @override
  Future<List<MpModel>> getMps() async {
    try {
      var snapshots = await _firestore.collection(AppKeys.mpCollection).get();

      return snapshots.docs.map((doc) => MpModel.fromDocument(doc)).toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<String?> addMp({
    required MpModel model,
    required Uint8List image,
  }) async {
    try {
      var uploadedUrl = await _firebaseService.uploadImage(
        folder: AppKeys.mpImageKey,
        image: image,
      );
      if (uploadedUrl != null) {
        var newModel = model.copyWith(image: uploadedUrl);
        DocumentReference ref = await _firestore
            .collection(AppKeys.mpCollection)
            .add(newModel.toMap());

        return ref.id;
      } else {
        return null;
      }
    } on Exception catch (e) {
      debugPrint("Error to add mp. Reason ${e.toString()}");
      return null;
    }
  }

  @override
  Future<List<MpPollModel>> fetchMpPolls({
    DocumentSnapshot? lastDoc,
    int limit = 5,
  }) async {
    try {
      Query regionQuery = _firestore
          .collection(AppKeys.mpPollCollection)
          .orderBy('created_at') // Or created_at, etc.
          .limit(limit);

      if (lastDoc != null) {
        regionQuery = regionQuery.startAfterDocument(lastDoc);
      }

      final regionSnapshot = await regionQuery.get();

      if (regionSnapshot.docs.isNotEmpty) {
        lastDoc = regionSnapshot.docs.last;
      }

      List<MpPollModel> result = [];

      for (final regionDoc in regionSnapshot.docs) {
        final candidateSnapshot = await regionDoc.reference
            .collection(AppKeys.candidateCollection)
            .get();

        final candidates = candidateSnapshot.docs.map((doc) {
          return MpModel.fromDocument(doc);
        }).toList();

        result.add(MpPollModel.fromDocument(regionDoc, candidates));
      }

      return result;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future saveMpPoll({
    required String hopNo,
    required String clanName,
    required String regionName,
    required List<MpModel> items,
  }) async {
    try {
      var doc = _firestore.collection(AppKeys.mpPollCollection).doc(hopNo);
      await doc.set({
        "clan": clanName,
        "region": regionName,
        "is_active": true,
        "created_at": DateTime.now().toIso8601String(),
        "total_votes": 0,
      });

      var deleteSnap = await doc.collection(AppKeys.candidateCollection).get();

      WriteBatch batch = _firestore.batch();

      for (var doc in deleteSnap.docs) {
        batch.delete(doc.reference);
      }

      for (var item in items) {
        final doc1 = doc.collection(AppKeys.candidateCollection).doc(item.id);
        batch.set(doc1, {
          "clan": item.clan,
          "name": item.name,
          "party": item.party,
          "region": item.region,
          "image": item.image,
        });
      }

      await batch.commit();
    } on Exception catch (e) {
      debugPrint("Error to save mp poll. Exception ${e.toString()}");
    }
  }

  @override
  Future<List<VoteModel>> getVoteList(String id, List<MpModel> mps) async {
    try {
      var snapshot = await _firestore
          .collection(AppKeys.voteCollection)
          .where("poll_id", isEqualTo: id)
          .get();
      return snapshot.docs.map((value) {
        var data = value.data();

        var mp = mps.firstWhere((v) => v.id == (data["candidate_id"] ?? ""));
        return VoteModel.fromDocument(data, mp: mp);
      }).toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> saveMp(List<MpModel> mpList) async {
    try {
      WriteBatch batch = FirebaseFirestore.instance.batch();
      CollectionReference mpCollection = _firestore.collection(
        AppKeys.mpCollection,
      );

      for (var mp in mpList) {
        DocumentReference docRef = mpCollection.doc();
        batch.set(docRef, mp.toMap());
      }

      await batch.commit();
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<CommentModel>> getCommnetList({
    required String mpId,
    DocumentSnapshot? lastDoc,
  }) async {
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot;
      if (lastDoc != null) {
        snapshot = await _firestore
            .collection(AppKeys.mpCollection)
            .doc(mpId)
            .collection(AppKeys.commentCollection)
            .orderBy('created_at')
            .orderBy(lastDoc)
            .limit(10)
            .get();
      } else {
        snapshot = await _firestore
            .collection(AppKeys.mpCollection)
            .doc(mpId)
            .collection(AppKeys.commentCollection)
            .orderBy('created_at')
            .limit(10)
            .get();
      }

      if (snapshot.docs.isNotEmpty) {
        final userIds = snapshot.docs
            .map((p) => p['user_id'] as String)
            .toSet()
            .toList();

        final userDocs = await _firestore
            .collection(AppKeys.userCollection)
            .where(FieldPath.documentId, whereIn: userIds)
            .get();

        final Map<String, UserModel> userMap = {
          for (var doc in userDocs.docs) doc.id: UserModel.fromMap(doc.data()),
        };

        return snapshot.docs.map((comment) {
          final userId = comment['user_id'];
          final userData = userMap[userId];

          return CommentModel.fromDocument(doc: comment, user: userData);
        }).toList();
      }
      return [];
    } on Exception catch (e) {
      debugPrint("Error to get comment list. Exception ${e.toString()}");
      return [];
    }
  }

  @override
  Future<String?> updateMp({
    required MpModel model,
    required Uint8List? image,
  }) async {
    try {
      if (image != null) {
        var uploadedUrl = await uploadImage(
          folder: AppKeys.mpImageKey,
          image: image,
        );
        if (uploadedUrl != null) {
          var newModel = model.copyWith(image: uploadedUrl);
          await _firestore
              .collection(AppKeys.mpCollection)
              .doc(model.id)
              .update(newModel.toMap());

          return uploadedUrl;
        } else {
          return null;
        }
      } else {
        await _firestore
            .collection(AppKeys.mpCollection)
            .doc(model.id)
            .update(model.toMap());
        return null;
      }
    } on Exception catch (e) {
      debugPrint("Error to add mp. Reason ${e.toString()}");
      return null;
    }
  }

  Future<String?> uploadImage({
    required String folder,
    required Uint8List image,
  }) async {
    try {
      String filename = "image_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(
        "uploads/$folder/$filename",
      );
      await ref.putData(image);
      return await ref.getDownloadURL();
    } on Exception catch (e) {
      debugPrint("Error to upload. Exception ${e.toString()}");
      return null;
    }
  }

  @override
  Future<bool> deleteMp(String id) async {
    try {
      await _firestore.collection(AppKeys.mpCollection).doc(id).delete();
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> activeInactivePoll({
    required String pollId,
    required bool isActive,
  }) async {
    try {
      await _firestore.collection(AppKeys.mpPollCollection).doc(pollId).update({
        "is_active": isActive,
      });
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
