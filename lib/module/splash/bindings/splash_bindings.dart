import 'package:get/get.dart';
import 'package:somali_web/module/splash/controller/splash_controller.dart';

class SplashBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () =>
          SplashController(firebaseService: Get.find(), shService: Get.find()),
    );
  }
}
