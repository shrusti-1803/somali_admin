import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/user_model.dart';

import 'mp_model.dart';

class RatingModel {
  final String userId;
  final String mpId;
  final Timestamp time;
  final int rate;
  final MpModel? mpModel;
  final UserModel? userModel;

  RatingModel({
    required this.userId,
    required this.mpId,
    required this.time,
    required this.rate,
    required this.mpModel,
    required this.userModel,
  });

  RatingModel copyWith({
    String? userId,
    String? mpId,
    Timestamp? time,
    int? rate,
    MpModel? mpModel,
    UserModel? userModel,
  }) {
    return RatingModel(
      userId: userId ?? this.userId,
      mpId: mpId ?? this.mpId,
      time: time ?? this.time,
      rate: rate ?? this.rate,
      mpModel: mpModel ?? this.mpModel,
      userModel: userModel ?? this.userModel,
    );
  }

  factory RatingModel.fromJson(
    Map<String, dynamic> json,
    MpModel? mpModel,
    UserModel? userModel,
  ) {
    return RatingModel(
      mpId: json['mp_id'] as String,
      time: json['time'] as Timestamp,
      rate: json['rate'] as int,
      mpModel: mpModel,
      userId: json['user_id'] as String,
      userModel: userModel,
    );
  }
}
