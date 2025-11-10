import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/data/services/mp_service.dart';

import '../../../data/services/firebase_service.dart';
import '../../../data/model/region_clan_model.dart';
import '../../../data/services/shared_preference_service.dart';

class AddMpController extends GetxController {
  final _service = Get.find<MpService>();
  final _firebaseService = Get.find<FirebaseService>();
  final _localDb = Get.find<SharedPreferenceService>();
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

  var phoneNumbers = <String>[].obs;
  var emails = <String>[].obs;
  var socialLinks = <String>[].obs;

  var phoneController = TextEditingController();
  var detectedCountryCode = 'US'.obs;
  var countryDialCode = '+1'.obs;
  var phoneIsValid = false.obs;

  var selectedGender = ''.obs;
  List<String> genderOptions = ['Male', 'Female', 'Other'];

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  var votingLocations = <RegionClanModel>[].obs;
  var selectedVotingLocation = Rxn<RegionClanModel>();

  Future<void> fetchVotingLocations() async {
    try {
      final snapshot = await firestore
          .collection("voting_locations")
          .orderBy("createdAt", descending: true)
          .get();

      votingLocations.assignAll(
        snapshot.docs.map((doc) {
          return RegionClanModel(id: doc.id, name: doc["name"] ?? "");
        }).toList(),
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch voting locations: $e");
    }
  }

  bool validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return false;
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return false;
    }

    return true; // ✅ Valid email
  }

  bool validateLink(String text) {
    if (text.trim().isEmpty) return false;

    // Ensure the string starts with http or https
    final withProtocol = text.startsWith(RegExp(r'https?://'))
        ? text.trim()
        : 'https://${text.trim()}';

    final uri = Uri.tryParse(withProtocol);
    if (uri == null || uri.host.isEmpty) return false;

    // ✅ Host must contain at least one dot (.)
    // and a valid TLD with 2-24 characters (like .com, .io, .co.uk)
    final domainPattern = RegExp(r'^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,24}$');
    if (!domainPattern.hasMatch(uri.host)) return false;

    // ✅ Optional extra layer: check that host isn’t numeric (like “12345”)
    if (RegExp(r'^[0-9]+$').hasMatch(uri.host)) return false;

    return true;
  }

  @override
  void onInit() {
    getData();
    fetchVotingLocations(); // 🔹 Fetch Voting Locations when screen loads
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    bioController.dispose();
    seatNoController.dispose();
    subClanController.dispose();
    partyController.dispose();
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

  Future saveMp() async {
    if (selectedImage.value == null) {
      Utils.showSnackBar(message: "Please select mp image");
      return;
    }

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
        id: "",
        name: nameController.text,
        image: "",
        clan: selectedClan.value!.name,
        bio: bioController.text,
        region: selectedRegion.value!.name,
        seatNo: seatNoController.text,
        party: partyController.text,
        subClan: subClanController.text,
        phoneNumbers: phoneNumbers,
        emails: emails,
        socialLinks: socialLinks,
        gender: selectedGender.value,
        // 🔹 New field
        votingLocation: selectedVotingLocation.value?.name ?? "",

      );

      Utils.showCustomLoader();
      await _service.addMp(model: model, image: selectedImage.value!);

      Utils.dismissLoadingDialog();
      selectedImage.value = null;
      nameController.clear();
      selectedClan.value = null;
      selectedRegion.value = null;
      seatNoController.text = "HOP#";
      subClanController.clear();
      partyController.clear();
      bioController.clear();
      Utils.showSnackBar(
        message: "MP added successfully",
        title: "Success",
        showButton: false,
        bgColor: Colors.deepPurple,
      );

      phoneNumbers.clear();
      emails.clear();
      socialLinks.clear();
    } on Exception catch (_) {
      Utils.dismissLoadingDialog();
    }
  }

  void addPhone(String value) {
    if (value.trim().isNotEmpty) phoneNumbers.add(value.trim());
  }

  void removePhone(int index) => phoneNumbers.removeAt(index);

  void addEmail(String value) {
    if (value.trim().isNotEmpty) emails.add(value.trim());
  }

  void removeEmail(int index) => emails.removeAt(index);

  void addSocial(String value) {
    if (value.trim().isNotEmpty) socialLinks.add(value.trim());
  }

  void removeSocial(int index) => socialLinks.removeAt(index);
}
