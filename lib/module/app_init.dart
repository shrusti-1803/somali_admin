import 'package:get/get.dart';
import 'package:somali_web/data/services/time_ago_service.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../data/services/shared_preference_service.dart';

class AppInit {
  SharedPreferenceService? _preferenceService;

  Future init() async {
    _preferenceService = await SharedPreferenceService.getInstance();
    timeago.setLocaleMessages('en_short', ShortMessages());

    if (_preferenceService != null) {
      Get.put<SharedPreferenceService>(_preferenceService!);
    }
  }
}
