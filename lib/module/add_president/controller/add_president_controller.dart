import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/services/firebase_service.dart';
import 'package:somali_web/data/model/president_model.dart';
import 'package:somali_web/data/model/region_clan_model.dart';
import 'package:somali_web/data/services/president_service.dart';
import 'package:somali_web/data/services/shared_preference_service.dart';

class AddPresidentController extends GetxController {
  final _service = Get.find<PresidentService>();
  final _firebaseService = Get.find<FirebaseService>();
  final _localDb = Get.find<SharedPreferenceService>();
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
    getData();
    super.onInit();
  }

  
  @override
  void onClose() {
    partyController.dispose();
    nameController.dispose();
    super.onClose();
  }


  Future getData() async {
    isDataLoading.value = true;
    Future.wait([getClan(), getRegion()]);
    isDataLoading.value = false;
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

  Future<List<RegionClanModel>> getBothData(int type) async {
    return await _firebaseService.getRegionClan(type);
  }

  void pickImageWeb() async {
    var pickResult = await Utils.pickImageWeb();
    if (pickResult != null) {
      selectedImage.value = pickResult;
    }
  }

  Future savePresident() async {
    if (selectedImage.value == null) {
      Utils.showSnackBar(message: "Please select image");
      return;
    }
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
      var model = PresidentModel(
        id: "",
        name: nameController.text,
        image: "",
        clan: selectedClan.value!.name,
        region: selectedRegion.value!.name,
        party: partyController.text,
        votes: 0,
      );
      Utils.showCustomLoader();
      await _service.addPresident(model: model, image: selectedImage.value!);

      Utils.dismissLoadingDialog();
      selectedImage.value = null;
      nameController.clear();
      selectedClan.value = null;
      selectedRegion.value = null;
      partyController.clear();
      Utils.showSnackBar(
        message: "President added successfully",
        title: "Success",
        showButton: false,
        bgColor: Colors.deepPurple,
      );
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }
}
