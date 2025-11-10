import 'package:get/get.dart';
import 'package:somali_web/module/comments_review/comments_review_page.dart';
import 'package:somali_web/module/dashboard/dashboard_page.dart';
import 'package:somali_web/module/login/bindings/login_bindings.dart';
import 'package:somali_web/module/login/login_page.dart';
import 'package:somali_web/module/main_page/bindings/main_bindings.dart';
import 'package:somali_web/module/main_page/main_page.dart';
import 'package:somali_web/module/mp/mp_page.dart';
import 'package:somali_web/module/mp_poll/mp_poll_page.dart';
import 'package:somali_web/module/mp_rating/mp_rating_page.dart';
import 'package:somali_web/module/president_candidate/binding/president_bindings.dart';
import 'package:somali_web/module/president_candidate/president_page.dart';
import 'package:somali_web/module/splash/splash_page.dart';
import 'package:somali_web/module/quizzes/quiz_page.dart';
import '../module/survey/survey_page.dart';
import '../module/splash/bindings/splash_bindings.dart';
import 'app_routes.dart';

class AppPages {
  static List<GetPage> routes = [
    GetPage(
      name: AppRoutes.initial,
      page: () => const SplashPage(),
      binding: SplashBindings(),
    ),
    GetPage(
      name: AppRoutes.loginPage,
      page: () => const LoginPage(),
      binding: LoginBindings(),
    ),
    GetPage(
      name: AppRoutes.mainPage,
      page: () => const MainPage(child: DashboardPage()),
      binding: MainBindings(),
    ),
    GetPage(
      name: AppRoutes.mpPage,
      page: () => const MainPage(child: MpPage()),
    ),
    GetPage(
      name: AppRoutes.presidentCandidatePage,
      page: () => const MainPage(child: PresidentPage()),
      binding: PresidentBindings(),
    ),
    GetPage(
      name: AppRoutes.mpRating,
      page: () => const MainPage(child: MpRatingPage()),
    ),
    GetPage(
      name: AppRoutes.pollPage,
      page: () => const MainPage(child: MpPollPage()),
    ),
    GetPage(
      name: AppRoutes.surveyPage,
      page: () => const MainPage(child: SurveyPage()),
    ),
    GetPage(
      name: AppRoutes.quizPage,
      page: () => const MainPage(child: QuizPage()),
    ),
    GetPage(
      name: AppRoutes.commentsReviewPage,
      page: () => const MainPage(child: CommentsReviewPage()),
    ),
  ];
}
