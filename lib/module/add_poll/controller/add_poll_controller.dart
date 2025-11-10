import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/president_model.dart';
import 'package:somali_web/data/services/president_service.dart';

class AddPollController extends GetxController {
  final _service = Get.find<PresidentService>();
  var presidentList = <PresidentModel>[].obs;
  var selectedMpList = <PresidentModel>[].obs;

  TextEditingController pollNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    getPresidents();
    super.onInit();
  }

  @override
  void onClose() {
    pollNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  Future getPresidents() async {
    try {
      presidentList.value = await _service.getPresidents();
    } on Exception catch (_) {}
  }

  Future addPoll() async {
    if (pollNameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter poll name");
      return;
    }

    if (selectedMpList.length < 2) {
      Utils.showSnackBar(message: "Please select more then 1 president");
      return;
    }

    try {
      Utils.showCustomLoader();
      await _service.savePresidentPoll(
        name: pollNameController.text,
        items: selectedMpList.value,
      );
      Utils.dismissLoadingDialog();
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }
}
