import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/data/model/president_model.dart';

class VoteModel {
  final String userId;
  final String pollId;
  final String candidateId;
  final String clan;
  final bool isMPPoll;
  final DateTime time;
  final PresidentModel? president;
  final MpModel? mp;

  const VoteModel({
    required this.userId,
    required this.pollId,
    required this.candidateId,
    required this.clan,
    required this.isMPPoll,
    required this.time,
    this.president,
    this.mp,
  });

  VoteModel copyWith({PresidentModel? president, MpModel? mp}) {
    return VoteModel(
      userId: userId,
      pollId: pollId,
      candidateId: candidateId,
      clan: clan,
      isMPPoll: isMPPoll,
      time: time,
      president: president ?? this.president,
      mp: mp ?? this.mp,
    );
  }

  factory VoteModel.fromDocument(
    Map<String, dynamic> data, {
    PresidentModel? president,
    MpModel? mp,
  }) {
    return VoteModel(
      userId: data["user_id"] ?? "",
      pollId: data["poll_id"] ?? "",
      candidateId: data["candidate_id"] ?? "",
      clan: data["clan"] ?? "",
      isMPPoll: data["is_mp_poll"] ?? false,
      time: DateTime.tryParse(data["time"]) ?? DateTime.now(),
      president: president,
      mp: mp,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "user_id": userId,
      "poll_id": pollId,
      "candidate_id": candidateId,
      "clan": clan,
      "is_mp_poll": isMPPoll,
      "time": time.toIso8601String(),
    };
  }
}
