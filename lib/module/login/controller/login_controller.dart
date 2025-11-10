import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:somali_web/bindings/global_controller.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/services/firebase_service.dart';
import 'package:somali_web/data/services/shared_preference_service.dart';
import 'package:somali_web/routes/app_routes.dart';

class LoginController extends GetxController {
  final FirebaseService _firebaseService;
  final SharedPreferenceService _shService;
  LoginController({
    required FirebaseService firebaseService,
    required SharedPreferenceService shService,
  }) : _firebaseService = firebaseService,
       _shService = shService;

  var activePage = 0.obs; // 0=login, 1= checkemail, 2= setpassword

  final TextEditingController emailController = TextEditingController(
    text: "admin@gmail.com",
  );
  //admin@gmail.com
  final TextEditingController passwordController = TextEditingController(
    text: "admin555",
  );

  //check email section
  TextEditingController checkEmailController = TextEditingController();
  TextEditingController setPasswordController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    checkEmailController.dispose();
    setPasswordController.dispose();

    super.onClose();
  }

  ///admin555

  Future login() async {
    if (emailController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter your email.");
      return;
    }

    if (passwordController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter your password.");
      return;
    }

    try {
      Utils.showCustomLoader();
      var data = await _firebaseService.login(
        emailController.text,
        passwordController.text,
      );
      Utils.dismissLoadingDialog();
      if (data != null) {
        await _shService.setUserData(data);
        Get.find<GlobalController>().user.value = data;
        Get.find<GlobalController>().userType.value = data.role;
        Get.offAllNamed(AppRoutes.mainPage);
      } else {
        Utils.showSnackBar(message: "Error to login");
      }
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("Error to login. Exception ${e.toString()}");
      Utils.showSnackBar(message: "Error to login");
    }
  }

  Future checkEmail() async {
    if (checkEmailController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter email");
      return;
    }

    Utils.showCustomLoader();
    var result = await _firebaseService.checkEmail(checkEmailController.text);
    Utils.dismissLoadingDialog();
    if (result == null) {
      Utils.showSnackBar(
        message:
            "You have not get invitation yet. Please inform admin to sent you invitation.",
      );
      return;
    } else {
      if (result == false) {
        activePage.value = 2;
      } else {
        Utils.showSnackBar(
          message: "You have already accept invitation.Please login!",
        );
        return;
      }
    }
  }

  Future setPassword() async {
    if (checkEmailController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter email");
      return;
    }

    if (setPasswordController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter password");
      return;
    }

    Utils.showCustomLoader();
    var result = await _firebaseService.setPassword(
      checkEmailController.text,
      setPasswordController.text,
    );
    Utils.dismissLoadingDialog();
    if (result == true) {
      activePage.value = 0;
    } else {
      Utils.showSnackBar(message: "Error to set password. Please try again.");
      return;
    }
  }
}
