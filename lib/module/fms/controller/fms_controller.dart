import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/services/fms_service.dart';
import '../../../data/model/fms_model.dart';

class FmsController extends GetxController {
  final _service = Get.find<FmsService>();
  var isFmsGetLoading = false.obs;
  var fmsList = <FmsModel>[].obs;
  TextEditingController nameController = TextEditingController();

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    getFms();
    super.onInit();
  }

  Future getFms() async {
    isFmsGetLoading(true);
    try {
      fmsList.value = await _service.getFms();
      isFmsGetLoading(false);
    } on Exception catch (e) {
      isFmsGetLoading(false);
      debugPrint("Error to get fms. Exception ${e.toString()}");
    }
  }

  Future addFms() async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter fms name");
      return;
    }

    Utils.showCustomLoader();
    try {
      var data = await _service.addFms(nameController.text);
      if (data != null) {
        fmsList.add(FmsModel(id: data, name: nameController.text));
      }
      Utils.dismissLoadingDialog();
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to add fms. Exception ${e.toString()}");
    }
  }

  Future editFms(String id) async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter fms name");
      return;
    }

    Utils.showCustomLoader();
    try {
      await _service.updateFms(id, nameController.text);
      var index = fmsList.indexWhere((item) => item.id == id);
      fmsList[index] = fmsList[index].copyWith(name: nameController.text);
      Utils.dismissLoadingDialog();
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to update fms. Exception ${e.toString()}");
    }
  }

  Future deleteFms(String id) async {
    Utils.showCustomLoader();
    try {
      await _service.deleteFms(id);
      fmsList.removeWhere((item) => item.id == id);
      Utils.dismissLoadingDialog();
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to update fms. Exception ${e.toString()}");
    }
  }
}
