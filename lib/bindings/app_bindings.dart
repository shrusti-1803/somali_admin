import 'package:get/get.dart';
import 'package:somali_web/bindings/global_controller.dart';
import 'package:somali_web/data/services/dashboard_service.dart';
import 'package:somali_web/data/services/firebase_service.dart';
import 'package:somali_web/data/services/mp_service.dart';
import 'package:somali_web/module/dashboard/controller/dashboard_controller.dart';
import 'package:somali_web/module/main_page/controller/main_controller.dart';
import 'package:somali_web/module/mp/controller/mp_controller.dart';

import '../data/services/claim_service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<FirebaseService>(FirebaseServiceImpl());
    Get.put<DashboardService>(DashboardServiceImpl());
    Get.put<MpService>(MpServiceImpl());
    Get.put<ClaimService>(ClaimServiceImpl());
    Get.put<GlobalController>(GlobalController());
    Get.put<DashboardController>(DashboardController());
    Get.put<MainController>(MainController());
    Get.put<MpController>(MpController());
  }
}
