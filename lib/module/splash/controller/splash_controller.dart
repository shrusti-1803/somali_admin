import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/services/firebase_service.dart';
import 'package:somali_web/routes/app_routes.dart';

import '../../../bindings/global_controller.dart';
import '../../../data/services/shared_preference_service.dart';

class SplashController extends GetxController {
  final FirebaseService _firebaseService;
  final SharedPreferenceService _shService;
  SplashController({
    required FirebaseService firebaseService,
    required SharedPreferenceService shService,
  }) : _firebaseService = firebaseService,
       _shService = shService;

  Future checkLogin() async {
    try {
      var token = await _shService.getUserToken();
      if (token != "") {
        var credentail = await _firebaseService.signInWithToken(token);
        if (credentail != null) {
          await _shService.setUserData(credentail);
          Get.find<GlobalController>().user.value = credentail;
          Get.find<GlobalController>().userType.value = credentail.role;
          Get.offAllNamed(AppRoutes.mainPage);
        } else {
          Get.offAllNamed(AppRoutes.loginPage);
        }
      } else {
        Get.offAllNamed(AppRoutes.loginPage);
      }
    } on Exception catch (e) {
      debugPrint("Error to login. Exception ${e.toString()}");
      Get.offAllNamed(AppRoutes.loginPage);
    }
  }
}
