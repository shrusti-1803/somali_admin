import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:somali_web/data/model/mp_poll_model.dart';
import '../../core/app_keys.dart';
import '../model/mp_model.dart';
import '../model/president_model.dart';
import '../model/rating_chart_model.dart';

abstract class DashboardService {
  Future<int> countTotalMp();
  Future<List<MpModel>> getMps({int limit = 10});
  Future<List<PresidentModel>> getPresidents({int limit = 10});
  Future<List<RatingChartModel>> getWeeklyRatings();
  Future<List<RatingChartModel>> getWeeklyActiveUser();
  Future<List<MpPollModel>> getTop5Polls();
  Future<List<MpModel>> getTopMps();
}

class DashboardServiceImpl extends DashboardService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<int> countTotalMp() async {
    try {
      var snapshots = await _firestore
          .collection(AppKeys.mpCollection)
          .count()
          .get();
      return snapshots.count ?? 0;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<MpModel>> getMps({int limit = 10}) async {
    try {
      var snapshots = await _firestore
          .collection(AppKeys.mpCollection)
          .limit(10)
          .get();
      return snapshots.docs.map((doc) => MpModel.fromDocument(doc)).toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<PresidentModel>> getPresidents({int limit = 10}) async {
    try {
      var snapshots = await _firestore
          .collection(AppKeys.presidentCollection)
          .get();
      return snapshots.docs
          .map((doc) => PresidentModel.fromDocument(doc))
          .toList();
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<RatingChartModel>> getWeeklyRatings() async {
    try {
      DateTime now = DateTime.now();
      int daysSinceSunday = now.weekday % 7;
      DateTime startOfWeek = DateTime(
        now.year,
        now.month,
        now.day,
      ).subtract(Duration(days: daysSinceSunday));

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection(AppKeys.rateCollection)
          .where(
            'time',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfWeek),
          )
          .where('time', isLessThanOrEqualTo: Timestamp.fromDate(now))
          .orderBy('time', descending: false)
          .get();

      List<Map<String, dynamic>> ratings = snapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();

      // Step 1: Initialize map with last 7 days as 0
      Map<String, int> grouped = {};
      for (int i = 0; i < 7; i++) {
        DateTime day = startOfWeek.add(Duration(days: i));
        String dayKey = DateFormat('EEE').format(day);
        grouped[dayKey] = 0;
      }

      // Group ratings by day and sum the rates
      for (var rating in ratings) {
        DateTime date = (rating['time'] as Timestamp).toDate();
        String dayKey = DateFormat('EEE').format(date);
        if (grouped.containsKey(dayKey)) {
          grouped[dayKey] = grouped[dayKey]! + (rating['rate'] as int);
        }
      }

      List<RatingChartModel> chartData = grouped.entries.map((entry) {
        final chart = RatingChartModel(title: entry.key, data: entry.value);
        return chart;
      }).toList();

      return chartData;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<RatingChartModel>> getWeeklyActiveUser() async {
    try {
      DateTime now = DateTime.now();
      int daysSinceSunday = now.weekday % 7;
      DateTime startOfWeek = DateTime(
        now.year,
        now.month,
        now.day,
      ).subtract(Duration(days: daysSinceSunday));
      List<RatingChartModel> chartData = [];
      for (int i = 0; i < 7; i++) {
        DateTime day = startOfWeek.add(Duration(days: i));
        var date = DateFormat('dd-MM-yyyy').format(day);
        var data = await _firestore
            .collection(AppKeys.dailyActiveUserCollection)
            .doc(date)
            .get();
        if (data.exists) {
          chartData.add(
            RatingChartModel(
              title: DateFormat('EEE').format(day),
              data: data["count"] ?? 0,
            ),
          );
        } else {
          chartData.add(
            RatingChartModel(title: DateFormat('EEE').format(day), data: 0),
          );
        }
      }

      return chartData;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<MpPollModel>> getTop5Polls() async {
    try {
      final collection = _firestore.collection(AppKeys.mpPollCollection);

      final querySnapshot = await collection
          .orderBy('total_votes', descending: true)
          .limit(5)
          .get();

      final topPolls = querySnapshot.docs
          .map((doc) => MpPollModel.fromDocument(doc, []))
          .toList();

      return topPolls;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<MpModel>> getTopMps() async {
    try {
      final collection = _firestore.collection(AppKeys.mpCollection);

      final querySnapshot = await collection
          .orderBy('total_like', descending: true)
          .limit(5)
          .get();

      final topMps = querySnapshot.docs
          .map((doc) => MpModel.fromDocument(doc))
          .toList();

      return topMps;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
