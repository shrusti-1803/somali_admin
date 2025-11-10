import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class CommentsController extends GetxController {
  var isLoading = false.obs;
  var flaggedComments = [].obs;
  Future fetchFlaggedComments() async {
    isLoading.value = true;
    try {
      final snap = await FirebaseFirestore.instance
          .collectionGroup("Comments")
          .where("status", whereIn: ["flagged", "pending", "rejected"])
          .orderBy("created_at", descending: true)
          .get();

      flaggedComments.value = snap.docs.map((doc) {
        final data = doc.data();
        data["ref"] = doc.reference;
        return data;
      }).toList();
    } catch (e) {
      log("❌ Error fetching comments: $e");
      flaggedComments.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future approveComment(DocumentReference ref) async {
    await ref.update({
      "status": "approved",
      "visibleToPublic": true,
      "moderatedBy": "admin",
      "moderatedAt": FieldValue.serverTimestamp(),
    });
    await fetchFlaggedComments();
  }

  Future rejectComment(DocumentReference ref) async {
    await ref.update({
      "status": "rejected",
      "visibleToPublic": false,
      "moderatedBy": "admin",
      "moderatedAt": FieldValue.serverTimestamp(),
    });
    await fetchFlaggedComments();
  }
}
