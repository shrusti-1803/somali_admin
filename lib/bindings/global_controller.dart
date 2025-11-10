import 'package:get/get.dart';
import 'package:somali_web/data/model/management_model.dart';

class GlobalController extends GetxController {
  var user = Rxn<ManagementModel>();
  var userType = Rxn<String>();
}
