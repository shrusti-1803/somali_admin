import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/services/shared_preference_service.dart';
import 'package:somali_web/routes/app_routes.dart';

class MainController extends GetxController {
  final _shService = Get.find<SharedPreferenceService>();
  var selectedSideBar = 0.obs;
  var isRefreshBtnVisible = false.obs;
  var pageController = PageController(initialPage: 0);
  var selectedKey = Rxn<String>();

  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  void navigateTo(String route) {
    _navigatorKey.currentState!.pushReplacementNamed(route);
  }

  Future logout() async {
    Get.back();
    await _shService.clear();
    Get.offAllNamed(AppRoutes.loginPage);
  }

  void setKey(String key) {
    if (selectedKey.value == key) {
      selectedKey.value = null;
      return;
    }
    selectedKey.value = key;
  }
}
