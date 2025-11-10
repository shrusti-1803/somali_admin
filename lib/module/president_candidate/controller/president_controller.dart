import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/president_model.dart';
import 'package:somali_web/data/services/firebase_service.dart';
import 'package:somali_web/data/services/president_service.dart';

import '../../../data/model/region_clan_model.dart';
import '../../../data/services/shared_preference_service.dart';

class PresidentController extends GetxController {
  final _firebaseService = Get.find<FirebaseService>();
  final _service = Get.find<PresidentService>();
  var isPresidentDataLoading = false.obs;
  var presidentList = <PresidentModel>[].obs;
  final _localDb = Get.find<SharedPreferenceService>();

  ///edit president
  var isEditDataLoading = true.obs;
  var selectedPresident = Rxn<PresidentModel>();
  var selectedImage = Rxn<Uint8List>();
  TextEditingController nameController = TextEditingController();
  var isDataLoading = false.obs;
  var selectedRegion = Rxn<RegionClanModel>();
  var regionList = <RegionClanModel>[].obs;
  var selectedClan = Rxn<RegionClanModel>();
  var clanList = <RegionClanModel>[].obs;
  TextEditingController partyController = TextEditingController();

  @override
  void onInit() {
    getPresidents();
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    partyController.dispose();
    super.onClose();
  }

  Future getPresidents() async {
    try {
      isPresidentDataLoading.value = true;
      presidentList.value = await _service.getPresidents();
      isPresidentDataLoading.value = false;
    } on Exception catch (e) {
      isPresidentDataLoading.value = false;
      debugPrint("Error to get president data. Reason ${e.toString()}");
    }
  }

  Future deletePresident(String id) async {
    Utils.showCustomLoader();
    var result = await _service.deletePresident(id);
    if (result) {
      presidentList.removeWhere((item) => item.id == id);
    }

    Utils.dismissLoadingDialog();
  }

  Future setEditData(PresidentModel model) async {
    try {
      isEditDataLoading(true);
      selectedPresident.value = model;
      nameController.text = model.name;
      await Future.wait([getRegion(), getClan()]);
      if (clanList.isNotEmpty && model.clan.isNotEmpty) {
        selectedClan.value = clanList
            .where(
              (d) => d.name.toLowerCase().removeAllWhitespace.contains(
                model.clan.toLowerCase().removeAllWhitespace,
              ),
            )
            .first;
      }

      if (regionList.isNotEmpty && model.region.isNotEmpty) {
        selectedRegion.value = regionList
            .where(
              (d) => d.name.toLowerCase().removeAllWhitespace.contains(
                model.region.toLowerCase().removeAllWhitespace,
              ),
            )
            .first;
      }
      partyController.text = model.party;
      isEditDataLoading(false);
    } on Exception catch (e) {
      isEditDataLoading(false);
      debugPrint("Error to initialize edit data. Exception ${e.toString()}");
    }
  }

  void pickImageWeb() async {
    var pickResult = await Utils.pickImageWeb();
    if (pickResult != null) {
      selectedImage.value = pickResult;
    }
  }

  Future<List<RegionClanModel>> getBothData(int type) async {
    return await _firebaseService.getRegionClan(type);
  }

  Future getRegion({bool isFromDB = false}) async {
    if (isFromDB) {
      regionList.value = await getBothData(0);
      _localDb.saveDataList(0, regionList.value);
    } else {
      var list = await _localDb.getDataList(0);
      if (list.isEmpty) {
        regionList.value = await getBothData(0);
        _localDb.saveDataList(0, regionList.value);
      } else {
        regionList.value = list;
      }
    }
  }

  Future getClan({bool isFromDB = false}) async {
    if (isFromDB) {
      clanList.value = await getBothData(1);
      _localDb.saveDataList(1, clanList.value);
    } else {
      var list = await _localDb.getDataList(1);
      if (list.isEmpty) {
        clanList.value = await getBothData(1);
        _localDb.saveDataList(1, clanList.value);
      } else {
        clanList.value = list;
      }
    }
  }

  Future editPresident(PresidentModel president) async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add president name");
      return;
    }

    if (selectedRegion.value == null) {
      Utils.showSnackBar(message: "Please select region");
      return;
    }

    if (selectedClan.value == null) {
      Utils.showSnackBar(message: "Please select clan");
      return;
    }

    if (partyController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add president party");
      return;
    }

    try {
      Utils.showCustomLoader();
      var newModel = president.copyWith(
        name: nameController.text,
        region: selectedRegion.value?.name,
        clan: selectedClan.value?.name,
        party: partyController.text,
      );
      var uploadedUrl = await _service.updatePresident(
        model: newModel,
        image: selectedImage.value,
      );
      if (uploadedUrl != null) {
        var imageModel = newModel.copyWith(image: uploadedUrl);
        var index = presidentList.indexWhere((item) => item.id == newModel.id);
        presidentList[index] = imageModel;
      } else {
        var index = presidentList.indexWhere((item) => item.id == president.id);
        presidentList[index] = newModel;
      }

      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "Mp updated successfully",
        title: "Success",
        showButton: false,
        bgColor: Colors.black38,
      );
    } on Exception catch (e) {
      debugPrint("Error to update president. Exception ${e.toString()}");
      Utils.dismissLoadingDialog();
    }
  }
}
