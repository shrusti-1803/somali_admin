import 'package:get/get.dart';
import 'package:somali_web/module/login/controller/login_controller.dart';

class LoginBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => LoginController(firebaseService: Get.find(), shService: Get.find()),
    );
  }
}
