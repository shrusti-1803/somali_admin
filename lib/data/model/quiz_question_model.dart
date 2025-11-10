import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/core/enum.dart';

class QuizQuestionModel {
  final String id;
  final String question;
  final QuizTypes type;
  final List<String> options; // For single & multi choice
  final List<String> correctAnswers; // Can be one or many

  QuizQuestionModel({
    required this.id,
    required this.question,
    required this.type,
    required this.options,
    required this.correctAnswers,
  });

  QuizQuestionModel copyWith({
    String? id,
    String? question,
    QuizTypes? type,
    List<String>? options,
    List<String>? correctAnswers,
  }) {
    return QuizQuestionModel(
      id: id ?? this.id,
      question: question ?? this.question,
      type: type ?? this.type,
      options: options ?? this.options,
      correctAnswers: correctAnswers ?? this.correctAnswers,
    );
  }

  factory QuizQuestionModel.fromDocument({required DocumentSnapshot doc}) {
    final data = doc.data() as Map<String, dynamic>;
    return QuizQuestionModel(
      id: doc.id,
      question: data['question'] ?? '',
      type: _parseQuizType(data['type']),
      options: List<String>.from(data['options'] ?? []),
      correctAnswers: List<String>.from(data['correctAnswers'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'question': question,
      'type': type.name,
      'options': options,
      'correctAnswers': correctAnswers,
      // 'user_id': userId,
    };
  }
}

QuizTypes _parseQuizType(String? typeStr) {
  switch (typeStr) {
    case 'singleChoice':
      return QuizTypes.singleChoice;
    case 'multiChoice':
      return QuizTypes.multiChoice;
    default:
      return QuizTypes.trueFalse;
  }
}
