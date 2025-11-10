import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/data/services/mp_service.dart';

import '../../../data/model/comment_model.dart';
import '../../../data/model/region_clan_model.dart';
import '../../../data/services/firebase_service.dart';
import '../../../data/services/shared_preference_service.dart';

class MpController extends GetxController {
  final _firebaseService = Get.find<FirebaseService>();
  final _mpService = Get.find<MpService>();
  final _localDb = Get.find<SharedPreferenceService>();
  var isMpDataLoading = false.obs;
  var mpList = <MpModel>[].obs;

  var isCommnetLoading = false.obs;
  var commentList = <CommentModel>[].obs;

  ///edit mp details
  var isEditActive = false.obs;
  var isEditDataLoading = false.obs;
  var selectedMp = Rxn<MpModel>();
  var selectedImage = Rxn<Uint8List>();
  TextEditingController nameController = TextEditingController();
  var isDataLoading = false.obs;
  var selectedRegion = Rxn<RegionClanModel>();
  var regionList = <RegionClanModel>[].obs;
  var selectedClan = Rxn<RegionClanModel>();
  var clanList = <RegionClanModel>[].obs;
  TextEditingController bioController = TextEditingController();
  TextEditingController seatNoController = TextEditingController(text: "HOP#");
  TextEditingController subClanController = TextEditingController();
  TextEditingController partyController = TextEditingController();

  @override
  void onInit() {
    getMpData();
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    bioController.dispose();
    seatNoController.dispose();
    subClanController.dispose();
    partyController.dispose();
    if (Get.isRegistered<MpController>()) {
      Get.delete<MpController>();
    }
    super.onClose();
  }

  Future getMpData() async {
    try {
      isMpDataLoading.value = true;
      final mps = await _mpService.getMps();
      mpList.assignAll(mps);
    } catch (e, s) {
      debugPrint("🔥 Error loading MPs: $e");
      debugPrint(s.toString());
    } finally {
      isMpDataLoading.value = false;
    }
  }

  Future saveMpData(List<MpModel> mps) async {
    try {
      Utils.showCustomLoader();
      var result = await _mpService.saveMp(mps);
      Utils.dismissLoadingDialog();
      if (result) {
        getMpData();
      }
    } on Exception catch (e) {
      debugPrint("Error to save MP data. Exception ${e.toString()}");
      Utils.dismissLoadingDialog();
    }
  }

  Future getCommentList(String mpId) async {
    isCommnetLoading.value = true;
    commentList.value = await _mpService.getCommnetList(mpId: mpId);
    isCommnetLoading.value = false;
  }

  Future setEditData(MpModel mp) async {
    isEditDataLoading(true);
    try {
      selectedMp.value = mp;
      nameController.text = mp.name;
      await Future.wait([getRegion(), getClan()]);
      if (clanList.isNotEmpty && mp.clan.isNotEmpty) {
        selectedClan.value = clanList
            .where(
              (d) => d.name.toLowerCase().removeAllWhitespace.contains(
                mp.clan.toLowerCase().removeAllWhitespace,
              ),
            )
            .first;
      }

      if (regionList.isNotEmpty && mp.region.isNotEmpty) {
        selectedRegion.value = regionList
            .where(
              (d) => d.name.toLowerCase().removeAllWhitespace.contains(
                mp.region.toLowerCase().removeAllWhitespace,
              ),
            )
            .first;
      }

      bioController.text = mp.bio;
      seatNoController.text = mp.seatNo;
      subClanController.text = mp.subClan;
      partyController.text = mp.party;
      isEditDataLoading(false);
    } on Exception catch (e) {
      isEditDataLoading(false);
      debugPrint("Error to add data. Exception ${e.toString()}");
    }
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

  Future editMp() async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add mp name");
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

    if (bioController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add mp bio");
      return;
    }

    if (seatNoController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add mp seat no");
      return;
    }

    if (subClanController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add mp sub clan");
      return;
    }
    if (partyController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add mp party name");
      return;
    }

    try {
      var model = MpModel(
        id: selectedMp.value?.id ?? "",
        name: nameController.text,
        image: selectedMp.value?.image ?? "",
        clan: selectedClan.value!.name,
        bio: bioController.text,
        region: selectedRegion.value!.name,
        seatNo: seatNoController.text,
        party: partyController.text,
        subClan: subClanController.text,
      );
      Utils.showCustomLoader();
      var uploadedUrl = await _mpService.updateMp(
        model: model,
        image: selectedImage.value,
      );

      if (uploadedUrl != null) {
        var newModel = model.copyWith(image: uploadedUrl);
        var index = mpList.indexWhere((item) => item.id == newModel.id);
        mpList[index] = newModel;
      } else {
        var index = mpList.indexWhere((item) => item.id == model.id);
        mpList[index] = model;
      }

      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "Mp updated successfully",
        title: "Success",
        showButton: false,
        bgColor: Colors.black38,
      );
    } on Exception catch (e) {
      debugPrint("Error to update mp. Exception ${e.toString()}");
      Utils.dismissLoadingDialog();
    }
  }

  Future deleteMp(String id) async {
    Get.back();
    Utils.showCustomLoader();
    try {
      var result = await _mpService.deleteMp(id);
      Utils.dismissLoadingDialog();
      if (result) {
        mpList.removeWhere((item) => item.id == id);
        Utils.showSnackBar(
          message: "Deleted successfully",
          title: "Success",
          showButton: false,
          bgColor: Colors.black38,
        );
      }
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to delete mp. Exception ${e.toString()}");
    }
  }
}
