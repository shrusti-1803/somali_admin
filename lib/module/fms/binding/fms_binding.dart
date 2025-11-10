import 'package:get/get.dart';
import 'package:somali_web/data/services/fms_service.dart';
import 'package:somali_web/module/fms/controller/fms_controller.dart';

class FmsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FmsService>(() => FmsServiceImpl());
    Get.lazyPut(() => FmsController());
  }
}
