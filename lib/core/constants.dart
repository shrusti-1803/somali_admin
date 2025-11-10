import 'package:somali_web/core/enum.dart';

class AppConstants {
  static List<String> timeLimit = [
    "No Time Limit",
    "10 Min",
    "15 Min",
    "20 Min",
    "30 Min",
  ];

  static List<String> timePerQuestion = [
    "No Time Limit",
    "10 sec",
    "15 sec",
    "30 sec",
    "60 sec",
  ];

  static List<DifficultyLevel> dificultyLevelList = [
    DifficultyLevel.easy,
    DifficultyLevel.medium,
    DifficultyLevel.hard,
  ];
  static final String superAdmin = "Super Admin";
  static final String admin = "Admin";
  static final String editor = "Editor";

  static const String published = "Published";
  static const String unpublished = "Unpublished";

  static const String news = "News";
  static const String article = "Article";
  static const String update = "Update";
}
