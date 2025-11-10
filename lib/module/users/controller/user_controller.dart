import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/user_model.dart';
import 'package:somali_web/data/services/setting_service.dart';

class UserController extends GetxController {
  final _service = Get.find<SettingService>();

  //user data
  var isUserLoading = false.obs;
  var userList = <UserModel>[].obs;
  DocumentSnapshot? lastDoc;
  var hasMore = true.obs;
  final int limit = 20;

  @override
  void onInit() {
    getUser();
    super.onInit();
  }

  Future getUser() async {
    if (isUserLoading.value || !hasMore.value) return;

    try {
      isUserLoading.value = true;

      var result = await _service.getUsers(lastDoc: lastDoc, limit: limit);
      if (result.items.isNotEmpty) {
        userList.addAll(result.items);
        lastDoc = result.lastDoc;
      } else {
        userList.value = result.items;
      }

      isUserLoading.value = false;

      if (result.items.length < limit) {
        hasMore.value = false;
      }
    } on Exception catch (e) {
      isUserLoading.value = false;
      debugPrint("Error to get user data. Exception ${e.toString()}");
    }
  }

  Future<void> refreshData() async {
    userList.clear();
    lastDoc = null;
    hasMore.value = true;
    await getUser();
  }
}
