import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';

import '../../../data/model/claim_model.dart';
import '../../../data/services/claim_service.dart';

class ClaimController extends GetxController {
  final _service = Get.find<ClaimService>();
  var isLoading = false.obs;
  var claims = <ClaimModel>[].obs;
  var selectedStatus = Rxn<String>();
  @override
  void onInit() {
    getClaims();
    super.onInit();
  }

  Future getClaims() async {
    isLoading.value = true;
    try {
      final result = await _service.getClaims();
      claims.assignAll(result);
    } catch (e) {
      debugPrint("Error fetching claims: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future updateStatus(String id) async {
    if (selectedStatus.value == null) {
      Utils.showSnackBar(message: "Please select your status");
      return;
    }
    Utils.showCustomLoader();
    try {
      await _service.updateStatus(selectedStatus.value!.toLowerCase(), id);
      Utils.dismissLoadingDialog();
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to update status. Exception ${e.toString()}");
    }
  }
}
