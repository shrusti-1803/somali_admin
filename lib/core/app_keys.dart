class AppKeys {
  static const String emailKey = "sm_email";
  static const String nameKey = "sm_name";
  static const String photoKey = "sm_photo";
  static const String tokenKey = "sm_token";
  static const String regionKey = "region_data";
  static const String clanKey = "clan_data";
  static const String constituencyKey = "constituency_data";

  static List<String> keyList = [
    emailKey,
    nameKey,
    photoKey,
    tokenKey,
    regionKey,
    clanKey,
    constituencyKey,
  ];

  ///collections
  static String get userCollection => "Users";
  static String get presidentPollCollection => "PresidentPolls";
  static String get mpPollCollection => "MpPolls";
  static String get presidentPoll1 => "poll_1";
  static String get candidateCollection => "candidates";
  static String get voteCollection => "Votes";
  static String get presidentCollection => "President";
  static String get regionCollection => "Region";
  static String get clanCollection => "Clan";
  static String get mpCollection => "MPs";
  static String get quizCollection => "DemoQuizzes";
  static String get surveyCollection => "DemoSurveys";
  static String get questionCollection => "Questions";
  static String get rateCollection => "Rates";
  static String get claimCollection => "Claims";
  static String get dailyActiveUserCollection => "DailyActiveUsers";
  static String get commentCollection => "Comments";
  static String get managementCollections => "Managements";

  ///image folder key
  static String get uploadImageKey => "uploads";
  static String get mpImageKey => "mps";
  static String get presidentImageKey => "presidents";
}
