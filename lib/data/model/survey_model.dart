import 'package:cloud_firestore/cloud_firestore.dart';

class SurveyModel {
  final String id;
  final String question;
  final List<String> options;
  final String questionType;
  final Timestamp createdAt;
  final int totalAns;
  final bool isActive;

  const SurveyModel({
    required this.id,
    required this.question,
    required this.options,
    required this.questionType,
    required this.createdAt,
    this.totalAns = 0,
    this.isActive = true,
  });

  SurveyModel copyWith({
    String? id,
    String? question,
    String? questionType,
    Timestamp? createdAt,
    List<String>? options,
    bool? isActive,
  }) {
    return SurveyModel(
      id: id ?? this.id,
      question: question ?? this.question,
      questionType: questionType ?? this.questionType,
      createdAt: createdAt ?? this.createdAt,
      options: options ?? this.options,
      isActive: isActive ?? this.isActive,
    );
  }

  factory SurveyModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SurveyModel(
      id: doc.id,
      question: data["question"] ?? "",
      questionType: data["question_type"] ?? "",
      createdAt: data["created_at"] ?? "",
      options: List<String>.from(data['options'] ?? []),
      totalAns: data["total_ans"] ?? 0,
      isActive: data["is_active"] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "question": question,
      "question_type": questionType,
      "created_at": FieldValue.serverTimestamp(),
      "options": options,
      "is_active": true,
    };
  }
}
