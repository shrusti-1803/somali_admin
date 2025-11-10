import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/president_model.dart';

class PresidentPollModel {
  final String id;
  final bool isActive;
  final String title;
  final int totalVotes;
  final List<PresidentModel> candidates;

  const PresidentPollModel({
    required this.id,
    required this.isActive,
    required this.title,
    required this.totalVotes,
    required this.candidates,
  });

  PresidentPollModel copyWith({
    String? id,
    bool? isActive,
    String? title,
    int? totalVotes,
    List<PresidentModel>? candidates,
  }) {
    return PresidentPollModel(
      id: id ?? this.id,
      isActive: isActive ?? this.isActive,
      title: title ?? this.title,
      totalVotes: totalVotes ?? this.totalVotes,
      candidates: candidates ?? this.candidates,
    );
  }

  factory PresidentPollModel.fromDocument(
    DocumentSnapshot doc,
    List<PresidentModel> candidates,
  ) {
    final data = doc.data() as Map<String, dynamic>;
    return PresidentPollModel(
      id: doc.id,
      isActive: data['is_active'] ?? false,
      title: data['title'] ?? "",
      totalVotes: data['total_votes'] ?? 0,
      candidates: candidates,
    );
  }
}
