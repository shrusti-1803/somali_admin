import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/vote_model.dart';
import 'package:somali_web/data/services/firebase_service.dart';

import '../../core/app_keys.dart';
import '../model/president_model.dart';
import '../model/president_poll_model.dart';

abstract class PresidentService {
  Future<String?> addPresident({
    required PresidentModel model,
    required Uint8List image,
  });
  Future<List<PresidentModel>> getPresidents();
  Future savePresidentPoll({
    required String name,
    required List<PresidentModel> items,
  });
  Future<bool> updatePresidentPoll({
    required String pollId,
    required bool isActive,
  });
  Future<bool> deletePresident(String id);
  Future<String?> updatePresident({
    required PresidentModel model,
    required Uint8List? image,
  });
  Future<PresidentPollModel?> fetchPresidentPollData();
  Future<List<VoteModel>> getVoteList(
    String id,
    List<PresidentModel> presidents,
  );
  Future<bool> deletePoll(String id);
}

class PresidentServiceImpl extends PresidentService {
  final _firebaseService = Get.find<FirebaseService>();
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<String?> addPresident({
    required PresidentModel model,
    required Uint8List image,
  }) async {
    try {
      var uploadedUrl = await _firebaseService.uploadImage(
        folder: AppKeys.presidentImageKey,
        image: image,
      );
      if (uploadedUrl != null) {
        var newModel = model.copyWith(image: uploadedUrl);
        DocumentReference ref = await _firestore
            .collection(AppKeys.presidentCollection)
            .add(newModel.toMap());

        return ref.id;
      } else {
        return null;
      }
    } on Exception catch (e) {
      debugPrint("Error to add president. Reason ${e.toString()}");
      return null;
    }
  }

  @override
  Future<bool> deletePresident(String id) async {
    try {
      await _firestore.collection(AppKeys.presidentCollection).doc(id).delete();
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  @override
  Future<List<PresidentModel>> getPresidents() async {
    try {
      var snapshots = await _firestore
          .collection(AppKeys.presidentCollection)
          .get();

      return snapshots.docs
          .map((doc) => PresidentModel.fromDocument(doc))
          .toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future savePresidentPoll({
    required String name,
    required List<PresidentModel> items,
  }) async {
    try {
      var doc = _firestore
          .collection(AppKeys.presidentPollCollection)
          .doc(AppKeys.presidentPoll1);
      await doc.set({"title": name, "is_active": true, "total_votes": 0});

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
      debugPrint("Error to add president poll. Exception ${e.toString()}");
    }
  }

  @override
  Future<PresidentPollModel?> fetchPresidentPollData() async {
    try {
      var pollCollection = _firestore
          .collection(AppKeys.presidentPollCollection)
          .doc(AppKeys.presidentPoll1);

      var pollDoc = await pollCollection.get();

      if (pollDoc.exists) {
        var pollModel = PresidentPollModel.fromDocument(pollDoc, []);
        if (pollModel.isActive) {
          final candidateSnapshot = await pollCollection
              .collection(AppKeys.candidateCollection)
              .get();

          var candidates = candidateSnapshot.docs
              .map((doc) => PresidentModel.fromDocument(doc))
              .toList();

          return pollModel.copyWith(candidates: candidates);
        }
      } else {
        return null;
      }

      return null;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<String?> updatePresident({
    required PresidentModel model,
    required Uint8List? image,
  }) async {
    try {
      if (image != null) {
        var uploadedUrl = await _firebaseService.uploadImage(
          folder: AppKeys.presidentImageKey,
          image: image,
        );
        if (uploadedUrl != null) {
          var newModel = model.copyWith(image: uploadedUrl);
          await _firestore
              .collection(AppKeys.presidentCollection)
              .doc(model.id)
              .update(newModel.toMap());

          return uploadedUrl;
        } else {
          return null;
        }
      } else {
        await _firestore
            .collection(AppKeys.presidentCollection)
            .doc(model.id)
            .update(model.toMap());
        return null;
      }
    } on Exception catch (e) {
      debugPrint("Error to update president. Reason ${e.toString()}");
      return null;
    }
  }

  @override
  Future<List<VoteModel>> getVoteList(
    String id,
    List<PresidentModel> presidents,
  ) async {
    try {
      var snapshot = await _firestore
          .collection(AppKeys.voteCollection)
          .where("poll_id", isEqualTo: id)
          .get();
      return snapshot.docs.map((value) {
        var data = value.data();
        var president = presidents.firstWhere(
          (v) => v.id == (data["candidate_id"] ?? ""),
        );
        return VoteModel.fromDocument(data, president: president);
      }).toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> updatePresidentPoll({
    required String pollId,
    required bool isActive,
  }) async {
    try {
      await _firestore
          .collection(AppKeys.presidentPollCollection)
          .doc(pollId)
          .update({"is_active": isActive});
      return true;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> deletePoll(String id) async {
    try {
      await _firestore
          .collection(AppKeys.presidentPollCollection)
          .doc(id)
          .delete();
      return true;
    } on Exception catch (e) {
      debugPrint("Error to delete president poll.Exception ${e.toString()}");
      return false;
    }
  }
}
