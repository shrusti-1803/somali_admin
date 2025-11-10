import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/data/model/mp_poll_model.dart';
import 'package:somali_web/data/services/mp_service.dart';
import '../../../core/utils.dart';
import '../../../data/model/vote_model.dart';
import '../../../data/services/firebase_service.dart';
import '../../../data/model/region_clan_model.dart';
import '../../../data/services/shared_preference_service.dart';

class MpPollController extends GetxController {
  var activePage = 0.obs; //0=pollpage, 1 = addpage, 2= detailspage, 3= editpage
  final _firebaseService = Get.find<FirebaseService>();
  final _localDb = Get.find<SharedPreferenceService>();
  final _service = Get.find<MpService>();
  var isMpPollLoading = false.obs;
  var mpPollData = <MpPollModel>[].obs;

  ///add poll
  var isEditActive = false.obs;
  var mpList = <MpModel>[].obs;
  var selectedMpList = <MpModel>[].obs;
  var regionList = <RegionClanModel>[].obs;
  var selectedRegion = Rxn<RegionClanModel>();
  var clanList = <RegionClanModel>[].obs;
  var selectedClan = Rxn<RegionClanModel>();

  TextEditingController hopNoController = TextEditingController(text: "HOP#");
  TextEditingController searchController = TextEditingController();

  ///details page
  var selectedPollData = Rxn<MpPollModel>();
  var isVoteListLoading = false.obs;
  var voteList = <VoteModel>[].obs;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  @override
  void onClose() {
    hopNoController.dispose();
    searchController.dispose();
    super.onClose();
  }

  Future getData() async {
    Future.wait([getMpPolls(), getMps(), getRegion(), getClan()]);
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

  Future getMpPolls() async {
    isMpPollLoading.value = true;
    try {
      mpPollData.value = await _service.fetchMpPolls();
      print(mpPollData.length);
    } on Exception catch (_) {}
    isMpPollLoading.value = false;
  }

  Future getMps() async {
    try {
      mpList.value = await _service.getMps();
    } on Exception catch (_) {}
  }

  Future addPoll() async {
    if (hopNoController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter hop no");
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

    if (selectedMpList.length < 2) {
      Utils.showSnackBar(message: "Please select more then 1 mp");
      return;
    }

    try {
      Utils.showCustomLoader();
      await _service.saveMpPoll(
        hopNo: hopNoController.text,
        clanName: selectedClan.value?.name ?? "",
        regionName: selectedRegion.value?.name ?? "",
        items: selectedMpList.value,
      );
      hopNoController.clear();
      selectedClan.value = null;
      selectedRegion.value = null;
      selectedMpList.clear();
      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "Poll addedd successfully!",
        title: "Success",
      );
      activePage.value = 0;
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }

  Future getVoteList() async {
    try {
      isVoteListLoading(true);
      voteList.value = await _service.getVoteList(
        selectedPollData.value?.id ?? "",
        mpList.value,
      );

      isVoteListLoading(false);
    } on Exception catch (e) {
      debugPrint("Error to get vote list. Exception ${e.toString()}");
    }
  }

  void setEditData(MpPollModel poll) {
    isEditActive.value = true;
    selectedMpList.value = poll.candidates;
    hopNoController.text = poll.hopNo;
  }

  Future activeInactivePoll(String id, bool isActive) async {
    try {
      Utils.showCustomLoader();
      var result = await _service.activeInactivePoll(
        pollId: id,
        isActive: isActive,
      );
      Utils.dismissLoadingDialog();
      if (result) {
        var index = mpPollData.indexWhere((item) => item.id == id);
        var newMpData = mpPollData[index].copyWith(isActive: isActive);
        mpPollData[index] = newMpData;
        Utils.showSuccessSnackBar(
          message: "Poll activity updated successfully.",
        );
      }
    } on Exception catch (e) {
      debugPrint("Error to update poll activity. Exception ${e.toString()}");
      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "Error to update poll activity. Please try again",
      );
    }
  }
}
