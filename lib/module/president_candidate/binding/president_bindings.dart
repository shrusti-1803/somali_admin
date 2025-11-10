import 'package:get/get.dart';
import 'package:somali_web/module/president_candidate/controller/president_controller.dart';

class PresidentBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PresidentController());
  }
}
