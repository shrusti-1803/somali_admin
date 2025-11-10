import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:get/utils.dart';
import 'package:somali_web/core/app_keys.dart';
import 'package:somali_web/data/model/management_model.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/data/model/rating_model.dart';
import 'package:somali_web/data/model/user_model.dart';
import '../model/region_clan_model.dart';

abstract class FirebaseService {
  Future<ManagementModel?> login(String email, String password);
  Future<bool?> checkEmail(String email);
  Future<bool> setPassword(String email, String password);
  Future<ManagementModel?> signInWithToken(String token);
  Future<String?> addRegionClan({
    required int type,
    required String name,
    String? documentId,
  });

  Future<List<RegionClanModel>> getRegionClan(int type);
  Future<bool> deleteRegionClan(int type, String id);

  Future<List<RatingModel>> getRatings({DocumentSnapshot? lastDoc});
  Future<String?> uploadImage({
    required String folder,
    required Uint8List image,
  });
}

class FirebaseServiceImpl extends FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get current user
  User? get currentUser => _auth.currentUser;

  /// Stream to listen for auth changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  @override
  Future<ManagementModel?> login(String email, String password) async {
    try {
      var user = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      var result = await _firestore
          .collection(AppKeys.managementCollections)
          .doc(email)
          .get();
      var model = ManagementModel.fromJson(
        result.data() as Map<String, dynamic>,
      ).copyWith(token: user.user?.refreshToken);
      return model;
    } on FirebaseAuthException catch (e) {
      debugPrint("Login Error: ${e.message}");
      return null;
    }
  }

  @override
  Future<bool?> checkEmail(String email) async {
    try {
      var result = await _firestore
          .collection(AppKeys.managementCollections)
          .doc(email.removeAllWhitespace)
          .get();
      var data = result.data() as Map<String, dynamic>;
      return data["is_verified"];
    } on FirebaseAuthException catch (e) {
      debugPrint("Email not found: ${e.message}");
      return null;
    }
  }

  @override
  Future<bool> setPassword(String email, String password) async {
    try {
      var credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        await _firestore
            .collection(AppKeys.managementCollections)
            .doc(email)
            .update({"is_verified": true});
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      debugPrint("Set password error. Reason : ${e.message}");
      return false;
    }
  }

  @override
  Future<ManagementModel?> signInWithToken(String token) async {
    try {
      var user = await _auth.signInWithCustomToken(token);
      var result = await _firestore
          .collection(AppKeys.managementCollections)
          .doc(user.user?.email ?? "")
          .get();
      var model = ManagementModel.fromJson(
        result.data() as Map<String, dynamic>,
      ).copyWith(token: user.user?.refreshToken);
      return model;
    } on FirebaseAuthException catch (e) {
      debugPrint("Login Error: ${e.message}");
      return null;
    }
  }

  @override
  Future<String?> addRegionClan({
    required int type,
    required String name,
    String? documentId,
  }) async {
    try {
      var collection = type == 0
          ? AppKeys.regionCollection
          : AppKeys.clanCollection;
      if (documentId != null) {
        await _firestore.collection(collection).doc(documentId).update({
          "name": name,
        });

        return "update";
      } else {
        DocumentReference docRef = await _firestore.collection(collection).add({
          "name": name,
        });
        return docRef.id;
      }
    } on Exception catch (e) {
      debugPrint("Error to add data. Exception ${e.toString()}");
      return null;
    }
  }

  @override
  Future<List<RegionClanModel>> getRegionClan(int type) async {
    try {
      var collection = type == 0
          ? AppKeys.regionCollection
          : AppKeys.clanCollection;
      var snapshots = await _firestore.collection(collection).get();

      return snapshots.docs
          .map((doc) => RegionClanModel.fromDocument(doc))
          .toList();
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<bool> deleteRegionClan(int type, String id) async {
    try {
      var collection = type == 0
          ? AppKeys.regionCollection
          : AppKeys.clanCollection;
      await _firestore.collection(collection).doc(id).delete();
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  @override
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
  Future<List<RatingModel>> getRatings({DocumentSnapshot? lastDoc}) async {
    try {
      var queery = _firestore
          .collection(AppKeys.rateCollection)
          .orderBy("time")
          .limit(10);

      if (lastDoc != null) {
        queery = queery.startAfterDocument(lastDoc);
      }

      var snapshot = await queery.get();

      final rateList = snapshot.docs
          .map((doc) => RatingModel.fromJson(doc.data(), null, null))
          .toList();

      final mpIds = rateList.map((v) => v.mpId).toSet().toList();
      final List<MpModel> mps = [];
      for (int i = 0; i < mpIds.length; i += 10) {
        final batch = mpIds.sublist(i, (i + 10).clamp(0, mpIds.length));
        final mpSnap = await _firestore
            .collection(AppKeys.mpCollection)
            .where(FieldPath.documentId, whereIn: batch)
            .get();

        mps.addAll(mpSnap.docs.map((doc) => MpModel.fromDocument(doc)));
      }
      final mpMap = {for (var u in mps) u.id: u};

      final userIds = rateList.map((v) => v.userId).toSet().toList();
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

      return rateList.map((p) {
        return RatingModel(
          userId: p.userId,
          mpId: p.mpId,
          rate: p.rate,
          time: p.time,
          mpModel: mpMap[p.mpId],
          userModel: userMap[p.userId],
        );
      }).toList();
    } on Exception catch (e) {
      debugPrint("Error to get mp rate history. Exception${e.toString()}");
      return [];
    }
  }
}
