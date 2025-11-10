import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/services/firebase_service.dart';

import '../../../data/model/region_clan_model.dart';

class AddRegionClanController extends GetxController {
  final _firebaseService = Get.find<FirebaseService>();
  var selectedPageType = 0.obs; // 0 = region, 1 = clan
  var title = "Region".obs;
  var nameController = TextEditingController();

  var dataList = <RegionClanModel>[].obs;

  var selectedIdForEdit = Rxn<String>();

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }

  void changePageType(int index) {
    if (selectedPageType.value != index) {
      selectedPageType.value = index;
      title.value = index == 0
          ? "Region"
          : index == 1
          ? "Clan"
          : "Constituency";
      nameController.clear();
      getData();
    }
  }

  Future getData() async {
    try {
      dataList.value = await _firebaseService.getRegionClan(
        selectedPageType.value,
      );
    } on Exception catch (e) {
      debugPrint("error to get data. Exception ${e.toString()}");
    }
  }

  Future saveData() async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add name");
      return;
    }

    try {
      Utils.showCustomLoader();
      var result = await _firebaseService.addRegionClan(
        type: selectedPageType.value,
        name: nameController.text,
        documentId: selectedIdForEdit.value,
      );

      if (result != null) {
        if (result != "update") {
          dataList.add(RegionClanModel(id: result, name: nameController.text));
        } else {
          updateListData(selectedIdForEdit.value!);
          selectedIdForEdit.value = null;
        }
      }
      nameController.clear();
      Utils.dismissLoadingDialog();
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }

  void updateListData(String id) {
    int index = dataList.indexWhere((item) => item.id == id);
    if (index != -1) {
      dataList[index] = RegionClanModel(id: id, name: nameController.text);
      dataList.refresh();
    }
  }

  Future deleteData(String id) async {
    try {
      Utils.showCustomLoader();
      var result = await _firebaseService.deleteRegionClan(
        selectedPageType.value,
        id,
      );
      if (result) {
        dataList.removeWhere((item) => item.id == id);
      }
      Utils.dismissLoadingDialog();
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }
}
