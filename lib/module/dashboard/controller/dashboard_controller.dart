import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/mp_poll_model.dart';
import 'package:somali_web/data/services/dashboard_service.dart';
import '../../../data/model/mp_model.dart';
import '../../../data/model/president_model.dart';
import '../../../data/model/rating_chart_model.dart';
import '../widgets/rating_chart.dart';

class DashboardController extends GetxController {
  final _service = Get.find<DashboardService>();
  var selectedSideBar = 0.obs;
  var isDataLoading = false.obs;
  var totalMpCount = 0.obs;
  var mpList = <MpModel>[].obs;
  var presidentList = <PresidentModel>[].obs;
  var weeklyRatings = <RatingChartModel>[].obs;
  int heighestTotal = 0;
  var chartData = <ChartModel>[].obs;
  var isChartDataLoading = false.obs;
  //weekly active user chart data
  int heighestUserTotal = 0;
  var chartUserData = <ChartModel>[].obs;
  var isChartUserDataLoading = false.obs;

  ///top polls
  var isTopPollLoading = false.obs;
  var topPollList = <MpPollModel>[].obs;

  ///top liked mps
  var isTopMpLoading = false.obs;
  var topMpList = <MpModel>[].obs;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  Future getData() async {
    isDataLoading.value = true;
    Future.wait([
      countMp(),
      getMpData(),
      getPresidents(),
      getWeeklyRatings(),
      getWeeklyUser(),
      getTopPolls(),
      getTopMps(),
    ]);

    isDataLoading.value = false;
  }

  Future countMp() async {
    try {
      totalMpCount.value = await _service.countTotalMp();
    } on Exception catch (e) {
      debugPrint("Error to count total mp. Reason ${e.toString()}");
    }
  }

  Future getMpData() async {
    try {
      mpList.value = await _service.getMps();
    } on Exception catch (e) {
      debugPrint("Error to get mp data. Reason ${e.toString()}");
    }
  }

  Future getPresidents() async {
    try {
      presidentList.value = await _service.getPresidents();
    } on Exception catch (e) {
      debugPrint("Error to get president data. Reason ${e.toString()}");
    }
  }

  Future getWeeklyRatings() async {
    try {
      isChartDataLoading.value = true;
      weeklyRatings.value = await _service.getWeeklyRatings();

      for (var rating in weeklyRatings) {
        if (rating.data > heighestTotal) {
          heighestTotal = rating.data;
        }
      }
      chartData.value = weeklyRatings.map((rating) {
        return ChartModel(x: rating.title, y: rating.data.toDouble());
      }).toList();
      isChartDataLoading.value = false;
    } on Exception catch (e) {
      isChartDataLoading.value = false;
      debugPrint("Error to get weekly ratings. Reason ${e.toString()}");
      return [];
    }
  }

  Future getWeeklyUser() async {
    try {
      isChartUserDataLoading.value = true;
      var activeUser = await _service.getWeeklyActiveUser();
      for (var user in activeUser) {
        if (user.data > heighestUserTotal) {
          heighestUserTotal = user.data;
        }
      }
      chartUserData.value = activeUser.map((rating) {
        return ChartModel(x: rating.title, y: rating.data.toDouble());
      }).toList();
      isChartUserDataLoading.value = false;
    } on Exception catch (e) {
      isChartUserDataLoading.value = false;
      debugPrint("Error to get weekly user data. Reason ${e.toString()}");
      return [];
    }
  }

  Future getTopPolls() async {
    isTopPollLoading(true);
    try {
      topPollList.value = await _service.getTop5Polls();
      isTopPollLoading(false);
    } on Exception catch (e) {
      isTopPollLoading(false);
      debugPrint("Error to get poll list. Exception ${e.toString()}");
    }
  }

  Future getTopMps() async {
    isTopMpLoading(true);
    try {
      topMpList.value = await _service.getTopMps();
      isTopMpLoading(false);
    } on Exception catch (e) {
      isTopMpLoading(false);
      debugPrint("Error to get poll list. Exception ${e.toString()}");
    }
  }
}
