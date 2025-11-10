import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/management_model.dart';
import 'package:somali_web/data/services/setting_service.dart';

class ManagementController extends GetxController {
  final _service = Get.find<SettingService>();
  var isDataLoading = false.obs;
  var users = <ManagementModel>[].obs;

  //add management
  var isAddLoading = false.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  var roles = [
    AppConstants.superAdmin,
    AppConstants.admin,
    AppConstants.editor,
  ];
  var selectedRole = Rxn<String>();

  @override
  void onInit() {
    getUser();
    super.onInit();
  }

   @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }

  Future getUser() async {
    try {
      isDataLoading(true);
      users.value = await _service.getManagements();
      isDataLoading(false);
    } on Exception catch (e) {
      isDataLoading(false);
      debugPrint("Error to get managements. Exception ${e.toString()}");
    }
  }

  Future addManagement() async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add name");
      return;
    }

    if (emailController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add email");
      return;
    }

    if (selectedRole.value == null) {
      Utils.showSnackBar(message: "Please select role");
      return;
    }

    try {
      Utils.showCustomLoader();
      ManagementModel model = ManagementModel(
        id: emailController.text.removeAllWhitespace,
        name: nameController.text,
        email: emailController.text,
        role: selectedRole.value!,
        isVerified: false,
      );
      var result = await _service.addManagement(model);
      if (result) {
        Get.back();
        users.add(model);
      }
      Utils.dismissLoadingDialog();
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to add managements. Exception ${e.toString()}");
      Utils.showSnackBar(message: "Error to add managements. Please try again");
    }
  }
}
