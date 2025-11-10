import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/services/firebase_service.dart';
import 'package:somali_web/data/model/rating_model.dart';
import 'package:somali_web/data/services/rating_service.dart';

class RatingController extends GetxController {
  final _firebaseService = Get.find<FirebaseService>();
  final _service = Get.find<RatingService>();
  var isRatingLoading = false.obs;
  var ratingList = <RatingModel>[].obs;

  @override
  void onInit() {
    getRatingList();
    super.onInit();
  }

  Future getRatingList() async {
    isRatingLoading.value = true;
    ratingList.value = await _firebaseService.getRatings();
    isRatingLoading.value = false;
  }

  Future deleteRating(String id) async {
    try {
      Utils.showCustomLoader();
      await _service.deleteRating(id);
      ratingList.removeWhere((item) => "${item.mpId}_${item.userId}" == id);
      Utils.dismissLoadingDialog();
      Utils.showSuccessSnackBar(message: "Rating deleted successfully");
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to delete rating. Exception ${e.toString()}");
    }
  }
}
