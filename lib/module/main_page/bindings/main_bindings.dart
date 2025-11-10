import 'package:get/get.dart';
import 'package:somali_web/data/services/fms_service.dart';
import 'package:somali_web/data/services/president_service.dart';
import 'package:somali_web/data/services/quiz_survey_service.dart';
import 'package:somali_web/data/services/rating_service.dart';
import 'package:somali_web/data/services/setting_service.dart';
import 'package:somali_web/module/add_clan/controller/add_region_clan_controller.dart';
import 'package:somali_web/module/add_mp/controller/add_mp_controller.dart';
import 'package:somali_web/module/add_poll/controller/add_poll_controller.dart';
import 'package:somali_web/module/add_president/controller/add_president_controller.dart';
import 'package:somali_web/module/claim/controller/claim_controller.dart';
import 'package:somali_web/module/comments_review/controller/comments_controller.dart';
import 'package:somali_web/module/dashboard/controller/dashboard_controller.dart';
import 'package:somali_web/module/fms/controller/fms_controller.dart';
import 'package:somali_web/module/main_page/controller/main_controller.dart';
import 'package:somali_web/module/managements/controller/management_controller.dart';
import 'package:somali_web/module/mp/controller/mp_controller.dart';
import 'package:somali_web/module/mp_poll/controller/mp_poll_controller.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';
import 'package:somali_web/module/president_candidate/controller/president_controller.dart';
import 'package:somali_web/module/president_poll/controller/president_poll_controller.dart';
import 'package:somali_web/module/quizzes/controller/quiz_statistics_controller.dart';
import 'package:somali_web/module/survey/controller/survey_controller.dart';
import 'package:somali_web/module/rating/controller/rating_controller.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';
import 'package:somali_web/module/users/controller/user_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuizSurveyService>(() => QuizSurveyServiceImpl());
    Get.lazyPut<PresidentService>(() => PresidentServiceImpl());
    Get.lazyPut<RatingService>(() => RatingServiceImpl());
    Get.lazyPut(() => MainController());
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => PresidentController());
    Get.lazyPut(() => MpController());
    Get.lazyPut(() => AddMpController());
    Get.lazyPut(() => AddPresidentController());
    Get.lazyPut(() => AddRegionClanController());
    Get.lazyPut(() => AddPollController());
    Get.lazyPut(() => PresidentPollController());
    Get.lazyPut(() => MpPollController());
    Get.lazyPut(() => QuizController());
    Get.lazyPut(() => NewsArticlesController());
    Get.lazyPut(() => QuizStatisticsController());
    Get.lazyPut(() => SurveyController());
    Get.lazyPut(() => RatingController());
    Get.lazyPut(() => ClaimController());
    Get.lazyPut<FmsService>(() => FmsServiceImpl());
    Get.lazyPut(() => FmsController());
    Get.lazyPut<SettingService>(() => SettingServiceImpl());
    Get.lazyPut(() => UserController());
    Get.lazyPut(() => ManagementController());
    Get.lazyPut(() => CommentsController());
  }
}
