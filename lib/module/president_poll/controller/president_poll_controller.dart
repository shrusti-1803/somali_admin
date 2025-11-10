import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/vote_model.dart';
import 'package:somali_web/data/services/president_service.dart';
import '../../../core/utils.dart';
import '../../../data/model/president_model.dart';
import '../../../data/model/president_poll_model.dart';

class PresidentPollController extends GetxController {
  var activePage =
      0.obs; //0=poll page, 1= add page, 2 = details page, 3==edit page

  var isPresidentPollLoading = false.obs;
  var presidentPollData = Rxn<PresidentPollModel>();

  ///add poll
  final _service = Get.find<PresidentService>();
  var presidentList = <PresidentModel>[].obs;
  var selectedMpList = <PresidentModel>[].obs;
  TextEditingController pollNameController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  var isEditActive = false.obs;

  ///details page
  var selectedPollData = Rxn<PresidentPollModel>();
  var isVoteListLoading = false.obs;
  var voteList = <VoteModel>[].obs;

  @override
  void onInit() {
    getPresidentPoll();
    getPresidents();
    super.onInit();
  }

  @override
  void onClose() {
    pollNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  Future getPresidentPoll() async {
    isPresidentPollLoading.value = true;
    try {
      presidentPollData.value = await _service.fetchPresidentPollData();
    } on Exception catch (_) {}
    isPresidentPollLoading.value = false;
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
      pollNameController.clear();
      selectedMpList.clear();
      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "Poll addedd successfully!",
        title: "Success",
        bgColor: Colors.brown.withValues(alpha: 0.6),
      );
      activePage.value = 0;
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }

  Future updatePoll() async {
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
      pollNameController.clear();
      selectedMpList.clear();
      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "Poll addedd successfully!",
        title: "Success",
        bgColor: Colors.brown.withValues(alpha: 0.6),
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
        presidentList.value,
      );

      isVoteListLoading(false);
    } on Exception catch (e) {
      debugPrint("Error to get vote list. Exception ${e.toString()}");
    }
  }

  void setEditData(List<PresidentModel> presidents, String title) {
    isEditActive.value = true;
    selectedMpList.value = presidents;
    pollNameController.text = title;
  }

  Future deletePoll(String id) async {}

  Future activeInactivePoll(String id, bool isActive) async {
    try {
      Utils.showCustomLoader();
      var result = await _service.updatePresidentPoll(
        pollId: id,
        isActive: isActive,
      );
      Utils.dismissLoadingDialog();
      if (result) {
        if (presidentPollData.value != null) {
          presidentPollData.value = presidentPollData.value!.copyWith(
            isActive: isActive,
          );
        }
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
