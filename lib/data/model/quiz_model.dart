import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/quiz_question_model.dart';

class QuizModel {
  final String id;
  final String name;
  final String description;
  final String difficultyLevel;
  final List<QuizQuestionModel> questions;
  final String timeLimit;
  final String questionPerLimit;
  final int passingScore;
  final Timestamp createdAt;

  const QuizModel({
    required this.id,
    required this.name,
    required this.description,
    required this.difficultyLevel,
    required this.questions,
    required this.timeLimit,
    required this.questionPerLimit,
    required this.passingScore,
    required this.createdAt,
  });
  factory QuizModel.fromJson(
    DocumentSnapshot json,
    List<QuizQuestionModel> question,
  ) {
    final data = json.data() as Map<String, dynamic>;

    return QuizModel(
      id: json.id,
      name: data['name'] ?? "",
      description: data['description'] ?? "",
      difficultyLevel: data['difficulty_level'] ?? "",
      questions: question,
      timeLimit: data['time_limit']?.toString() ?? "",
      questionPerLimit: data['question_per_limit']?.toString() ?? "",
      passingScore: (data['passing_score'] is int)
          ? data['passing_score']
          : int.tryParse(data['passing_score']?.toString() ?? "0") ?? 0,
      createdAt: (data['created_at'] is Timestamp)
          ? data['created_at']
          : Timestamp.now(),
    );
  }
  factory QuizModel.fromJsonWithoutQuestion(DocumentSnapshot json) {
    final data = json.data() as Map<String, dynamic>;

    return QuizModel(
      id: json.id,
      name: data['name'] ?? "",
      description: data['description'] ?? "",
      difficultyLevel: data['difficulty_level'] ?? "",
      questions: [],
      timeLimit: data['time_limit']?.toString() ?? "",
      questionPerLimit: data['question_per_limit']?.toString() ?? "",
      passingScore: (data['passing_score'] is int)
          ? data['passing_score']
          : int.tryParse(data['passing_score']?.toString() ?? "0") ?? 0,
      createdAt: (data['created_at'] is Timestamp)
          ? data['created_at']
          : Timestamp.now(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'difficulty_level': difficultyLevel,
      'time_limit': timeLimit,
      'question_per_limit': questionPerLimit,
      'passing_score': passingScore,
      'created_at': createdAt, // keep consistency
    };
  }
}


/* import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/quiz_question_model.dart';

class QuizModel {
  final String id;
  final String name;
  final String description;
  final String difficultyLevel;
  final List<QuizQuestionModel> questions;
  final String timeLimit;
  final String questionPerLimit;
  final int passingScore;
  final Timestamp createdAt;

  const QuizModel({
    required this.id,
    required this.name,
    required this.description,
    required this.difficultyLevel,
    required this.questions,
    required this.timeLimit,
    required this.questionPerLimit,
    required this.passingScore,
    required this.createdAt,
  });

  factory QuizModel.fromJson(
    DocumentSnapshot json,
    List<QuizQuestionModel> question,
  ) {
    final data = json.data() as Map<String, dynamic>;

    return QuizModel(
      id: json.id,
      name: data['name'] ?? "",
      description: data['description'] ?? "",
      difficultyLevel: data['difficulty_level'] ?? "",
      questions: question,
      timeLimit: data['time_limit'] ?? "",
      questionPerLimit: data['question_per_limit'] ?? "",
      passingScore: data['passing_score'] ?? "",
      createdAt: data["created_at"] ?? "",
    );
  }

  factory QuizModel.fromJsonWithoutQuestion(DocumentSnapshot json) {
    final data = json.data() as Map<String, dynamic>;

    return QuizModel(
      id: json.id,
      name: data['name'] ?? "",
      description: data['description'] ?? "",
      difficultyLevel: data['difficulty_level'] ?? "",
      questions: [],
      timeLimit: data['time_limit'] ?? "",
      questionPerLimit: data['question_per_limit'] ?? "",
      passingScore: data['passing_score'] ?? "",
      createdAt: data["created_at"] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'difficulty_level': difficultyLevel,
      'time_limit': timeLimit,
      'question_per_limit': questionPerLimit,
      'passing_score': passingScore,
      "created_at": FieldValue.serverTimestamp(),
    };
  }
}
 */