import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/data/model/model_with_doc.dart';
import 'package:somali_web/data/model/quiz_question_model.dart';
import 'package:somali_web/data/model/survey_model.dart';
import '../../core/app_keys.dart';
import '../model/quiz_model.dart';

abstract class QuizSurveyService {
  Future<bool?> saveQuiz(QuizModel model);
  Future<Map<String, dynamic>> getQuizes({
    DocumentSnapshot? lastDoc,
  }); // lastdoc, quizList
  Future<bool> saveSurvey(SurveyModel model);
  Future<ModelWithDoc<List<SurveyModel>>?> getSurveys({
    DocumentSnapshot? lastDoc,
    required int limit,
  });
  Future<List<QuizQuestionModel>> getQuizQuestions(String id);
  Future<bool?> updateQuiz(QuizModel model);
}

class QuizSurveyServiceImpl extends QuizSurveyService {
  final _firestore = FirebaseFirestore.instance;

  @override
  Future<bool?> saveQuiz(QuizModel model) async {
    try {
      final quizDocRef = _firestore.collection(AppKeys.quizCollection).doc();
      await quizDocRef.set(model.toJson());

      // Add questions to subcollection
      final batch = _firestore.batch();

      for (final q in model.questions) {
        final questionRef = quizDocRef
            .collection(AppKeys.questionCollection)
            .doc();
        batch.set(questionRef, q.toMap());
      }

      await batch.commit();
      return true;
    } on Exception catch (e) {
      debugPrint("Error to add quizzes. Exception ${e.toString()}");
      return false;
    }
  }

  @override
  Future<Map<String, dynamic>> getQuizes({DocumentSnapshot? lastDoc}) async {
    try {
      var query = _firestore
          .collection(AppKeys.quizCollection)
          .orderBy('created_at', descending: true)
          .limit(10);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      final snapshot = await query.get();
      if (snapshot.docs.isEmpty) return {};

      lastDoc = snapshot.docs.last;

      List<QuizModel> quizzes = [];
      for (final doc in snapshot.docs) {
        try {
          final qs = await doc.reference
              .collection(AppKeys.questionCollection)
              .get();

          final questions = qs.docs.map((qDoc) {
            final qData = qDoc.data();
            debugPrint("⚡ Raw Question Data: ${qData.toString()}");

            List<String> asStringList(dynamic v) {
              if (v == null) return [];
              if (v is List) return v.map((e) => e.toString()).toList();
              if (v is String) return [v];
              return [];
            }

            final options = asStringList(qData['options']);
            final correct = asStringList(qData['correctAnswers']);
            debugPrint("✅ Parsed options: $options | correct: $correct");

            return QuizQuestionModel(
              id: qDoc.id,
              question: (qData['question'] ?? '').toString(),
              options: options,
              correctAnswers: correct,
              type: QuizTypes.singleChoice,
            );
          }).toList();

          quizzes.add(QuizModel.fromJson(doc, questions));
        } catch (e) {
          debugPrint('❌ Question parse failed for ${doc.id}: $e');
          quizzes.add(QuizModel.fromJsonWithoutQuestion(doc));
        }
      }

      return {"last_doc": lastDoc, "data": quizzes};
    } catch (e) {
      debugPrint("Error to get quizzes: $e");
      return {};
    }
  }

  /* 
  @override
  Future<Map<String, dynamic>> getQuizes({DocumentSnapshot? lastDoc}) async {
    try {
      var query = _firestore
          .collection(AppKeys.quizCollection)
          .orderBy('created_at')
          .limit(10);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      final snapshot = await query.get();
      if (snapshot.docs.isEmpty) return {};

      lastDoc = snapshot.docs.last;

      // Step 4: Merge question with user
      final result = snapshot.docs.map((doc) {
        return QuizModel.fromJsonWithoutQuestion(doc);
      }).toList();

      return {"last_doc": lastDoc, "data": result};
    } on Exception catch (e) {
      debugPrint("Error to add quizzes. Exception ${e.toString()}");
      return {};
    }
  }
 */
  @override
  Future<bool> saveSurvey(SurveyModel model) async {
    try {
      await _firestore.collection(AppKeys.surveyCollection).add(model.toMap());
      return true;
    } on Exception catch (e) {
      debugPrint("Error to add survey. Exception ${e.toString()}");
      return false;
    }
  }

  @override
  Future<List<QuizQuestionModel>> getQuizQuestions(String id) async {
    try {
      var ref = await _firestore
          .collection(AppKeys.quizCollection)
          .doc(id)
          .collection(AppKeys.questionCollection)
          .get();

      if (ref.docs.isNotEmpty) {
        return ref.docs
            .map((e) => QuizQuestionModel.fromDocument(doc: e))
            .toList();
      }
      return [];
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<ModelWithDoc<List<SurveyModel>>?> getSurveys({
    DocumentSnapshot<Object?>? lastDoc,
    required int limit,
  }) async {
    try {
      var query = _firestore
          .collection(AppKeys.surveyCollection)
          .orderBy('created_at')
          .limit(limit);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      final snapshot = await query.get();
      if (snapshot.docs.isEmpty) return null;

      lastDoc = snapshot.docs.last;

      // Step 4: Merge question with user
      final result = snapshot.docs.map((doc) {
        return SurveyModel.fromDocument(doc);
      }).toList();

      return ModelWithDoc(lastDoc: lastDoc, items: result);
    } on Exception catch (e) {
      debugPrint("Error to add quizzes. Exception ${e.toString()}");
      return null;
    }
  }

  @override
  Future<bool?> updateQuiz(QuizModel model) async {
    try {
      final quizDocRef = _firestore
          .collection(AppKeys.quizCollection)
          .doc(model.id);
      await quizDocRef.update(model.toJson());

      // Add questions to subcollection
      final batch = _firestore.batch();

      for (final q in model.questions) {
        final questionRef = quizDocRef
            .collection(AppKeys.questionCollection)
            .doc();
        batch.set(questionRef, q.toMap());
      }

      await batch.commit();
      return true;
    } on Exception catch (e) {
      debugPrint("Error to add quizzes. Exception ${e.toString()}");
      return false;
    }
  }
}
