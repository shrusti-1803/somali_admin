import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/mp_model.dart';

class MpPollModel {
  final String id;
  final bool isActive;
  final String hopNo;
  final String region;
  final String clan;
  final int totalVotes;
  final String createdAt;
  final List<MpModel> candidates;

  const MpPollModel({
    required this.id,
    required this.isActive,
    required this.hopNo,
    required this.region,
    required this.clan,
    required this.totalVotes,
    required this.createdAt,
    required this.candidates,
  });

  MpPollModel copyWith({
    String? id,
    bool? isActive,
    int? totalVotes,
    String? hopNo,
    String? region,
    String? clan,
    String? createdAt,
    List<MpModel>? candidates,
  }) {
    return MpPollModel(
      id: id ?? this.id,
      isActive: isActive ?? this.isActive,
      hopNo: hopNo ?? this.hopNo,
      region: region ?? this.region,
      clan: clan ?? this.clan,
      totalVotes: totalVotes ?? this.totalVotes,
      createdAt: createdAt ?? this.createdAt,
      candidates: candidates ?? this.candidates,
    );
  }

  factory MpPollModel.fromDocument(
    DocumentSnapshot doc,
    List<MpModel> candidates,
  ) {
    final data = doc.data() as Map<String, dynamic>;
    return MpPollModel(
      id: doc.id,
      isActive: data['is_active'] ?? false,
      hopNo: doc.id,
      region: data['region'] ?? "",
      clan: data['clan'] ?? "",
      totalVotes: data['total_votes'] ?? 0,
      createdAt: data["created_at"] ?? "",
      candidates: candidates,
    );
  }
}
