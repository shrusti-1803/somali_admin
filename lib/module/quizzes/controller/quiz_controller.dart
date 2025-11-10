import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:somali_web/core/app_keys.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/quiz_model.dart';
import 'package:somali_web/data/model/quiz_question_model.dart';
import 'package:somali_web/data/services/quiz_survey_service.dart';
import 'package:somali_web/services/gemini_service.dart';

import '../../../core/constants.dart';

class QuizController extends GetxController {
  final _quizService = Get.find<QuizSurveyService>();
  var activePage = 0.obs; // 0=mainpage, 1=addpage, 2=editpage, 3=detailspage
  var selectedTab = 0.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  var selectedDifficulty = DifficultyLevel.easy.obs;
  var quizTypeList = <QuizTypeModel>[
    QuizTypeModel("Single Choice", QuizTypes.singleChoice),
    QuizTypeModel("Multiple Choice", QuizTypes.multiChoice),
    QuizTypeModel("True/False", QuizTypes.trueFalse),
  ];
  var selectedQuizType = Rxn<QuizTypeModel>();
  var quizQuestionList = <QuizQuestionModel>[].obs;
  var activeExpensionTile = Rxn<int>();
  var selectedAnswerList = <CorrectAns>[].obs;
  TextEditingController questionTextController = TextEditingController();
  TextEditingController optionATextController = TextEditingController();
  TextEditingController optionBTextController = TextEditingController();
  TextEditingController optionCTextController = TextEditingController();
  TextEditingController optionDTextController = TextEditingController();

  ///settings
  var selectedTimeLimit = Rxn<String>();
  var selectedTimePerQuestionLimit = Rxn<String>();
  var rangeValue = 70.obs;

  ///survey list
  var isQuizLoading = false.obs;
  var quizList = <QuizModel>[].obs;

  ///edit quiz
  var selectedQuiz = Rxn<QuizModel>();

  @override
  void onInit() {
    setFirstQuestion();
    getQuizes();
    super.onInit();
  }

  @override
  void onClose() {
    questionTextController.dispose();
    optionATextController.dispose();
    optionBTextController.dispose();
    optionCTextController.dispose();
    optionDTextController.dispose();
    nameController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  Future getQuizes() async {
    isQuizLoading.value = true;
    var result = await _quizService.getQuizes();
    isQuizLoading.value = false;
    if (result.isNotEmpty) {
      quizList.value = result["data"] as List<QuizModel>;
    }
  }

  void setFirstQuestion() {
    quizQuestionList.add(
      QuizQuestionModel(
        id: "",
        question: "",
        type: QuizTypes.singleChoice,
        options: [],
        correctAnswers: [],
      ),
    );
  }

  void saveQuestionAnswers(
    int? previousActiveIndex,
    int index, {
    bool isFromSave = false,
  }) {
    if (previousActiveIndex != null) {
      quizQuestionList[previousActiveIndex] = QuizQuestionModel(
        id: "",
        question: questionTextController.text,
        type: selectedQuizType.value?.type ?? QuizTypes.singleChoice,
        options: selectedQuizType.value?.type == QuizTypes.trueFalse
            ? ["True", "False"]
            : [
                optionATextController.text,
                optionBTextController.text,
                optionCTextController.text,
                optionDTextController.text,
              ],
        correctAnswers: selectedAnswerList.map((data) => data.name).toList(),
      );
    }

    var item = quizQuestionList[index];

    questionTextController.text = item.question;
    selectedQuizType.value = quizTypeModelFromModel(item.type);
    if (selectedQuizType.value!.type != QuizTypes.trueFalse) {
      optionATextController.text = item.options.isNotEmpty
          ? item.options[0]
          : "";
      optionBTextController.text = item.options.length > 1
          ? item.options[1]
          : "";
      optionCTextController.text = item.options.length > 2
          ? item.options[2]
          : "";
      optionDTextController.text = item.options.length > 3
          ? item.options[3]
          : "";
    }

    selectedAnswerList.value = stringToAnsModel(item.correctAnswers);

    if (isFromSave) {
      Utils.showSnackBar(
        message: "Question items are saved",
        title: "Success",
        bgColor: Colors.black38,
        showButton: false,
      );
    }
  }

  QuizTypeModel quizTypeModelFromModel(QuizTypes type) {
    for (var item in quizTypeList) {
      if (item.type == type) {
        return item;
      }
    }

    return quizTypeList.first;
  }

  List<CorrectAns> stringToAnsModel(List<String> item) {
    List<CorrectAns> ans = [];
    for (var data in item) {
      final cleaned = data.trim().toUpperCase().replaceAll(
        RegExp(r'[^A-D]'),
        '',
      );
      if (cleaned == 'A') {
        ans.add(CorrectAns.A);
      } else if (cleaned == 'B') {
        ans.add(CorrectAns.B);
      } else if (cleaned == 'C') {
        ans.add(CorrectAns.C);
      } else if (cleaned == 'D') {
        ans.add(CorrectAns.D);
      }
    }
    return ans;
  }

  Future saveQuiz() async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add your quiz name");
      return;
    }

    if (quizQuestionList.length < 2) {
      Utils.showSnackBar(message: "Please add more then 2 item");
      return;
    }

    for (var item in quizQuestionList) {
      if (item.options.isEmpty) {
        Utils.showSnackBar(message: "Please add options");
        return;
      }
    }

    Utils.showCustomLoader();
    try {
      QuizModel model = QuizModel(
        id: "",
        name: nameController.text,
        description: descriptionController.text,
        difficultyLevel: selectedDifficulty.value.name,
        questions: quizQuestionList.value,
        timeLimit: selectedTimeLimit.value ?? "",
        questionPerLimit: selectedTimePerQuestionLimit.value ?? "",
        passingScore: rangeValue.value,
        createdAt: Timestamp.now(),
      );

      var result = await _quizService.saveQuiz(model);
      if (result == true) {
        Utils.dismissLoadingDialog();
        Utils.showSnackBar(
          message: "Quiz added successfully",
          title: "Success",
          bgColor: Colors.black54,
        );
      } else {
        Utils.showSnackBar(message: "Failed to add quiz");
      }
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint(e.toString());
    }
  }

  var isEditLoading = false.obs;
  Future setEditData(QuizModel item) async {
    activePage.value = 2;
    isEditLoading.value = true;
    selectedQuiz.value = item;
    try {
      quizQuestionList.value = await _quizService.getQuizQuestions(item.id);
    } on Exception catch (e) {
      debugPrint("Error to get questions. Exception ${e.toString()}");
    }
    isEditLoading.value = false;
    nameController.text = item.name;
    descriptionController.text = item.description;
    selectedDifficulty.value = AppConstants.dificultyLevelList.firstWhere(
      (v) => v.name.toLowerCase() == item.difficultyLevel.toLowerCase(),
      orElse: () {
        return AppConstants.dificultyLevelList.first;
      },
    );
    if (item.timeLimit.isNotEmpty) {
      selectedTimeLimit.value = item.timeLimit;
    }
  }

  Future updateQuiz(String id) async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please add your quiz name");
      return;
    }

    if (quizQuestionList.length < 2) {
      Utils.showSnackBar(message: "Please add more then 2 item");
      return;
    }

    for (var item in quizQuestionList) {
      if (item.options.isEmpty) {
        Utils.showSnackBar(message: "Please add options");
        return;
      }
    }

    Utils.showCustomLoader();
    try {
      QuizModel model = QuizModel(
        id: id,
        name: nameController.text,
        description: descriptionController.text,
        difficultyLevel: selectedDifficulty.value.name,
        questions: quizQuestionList.value,
        timeLimit: selectedTimeLimit.value ?? "",
        questionPerLimit: selectedTimePerQuestionLimit.value ?? "",
        passingScore: rangeValue.value,
        createdAt: selectedQuiz.value?.createdAt ?? Timestamp.now(),
      );

      var result = await _quizService.updateQuiz(model);
      if (result == true) {
        Utils.dismissLoadingDialog();
        Utils.showSnackBar(
          message: "Quiz updated successfully",
          title: "Success",
          bgColor: Colors.black54,
        );
      } else {
        Utils.showSnackBar(message: "Failed to update quiz");
      }
    } on Exception catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint(e.toString());
    }
  }
  /* 

Future<void> generateAIQuiz() async {
  Utils.showCustomLoader();

  try {
    final mpSnap = await FirebaseFirestore.instance.collection("MPs").get();
    final mpData = mpSnap.docs.map((d) => d.data()).toList();

    final HttpsCallable callable =
        FirebaseFunctions.instance.httpsCallable('generateAIQuiz');

    final result = await callable.call(<String, dynamic>{
      "prompt":
          "You are an AI quiz generator. Based on the following MPs data, "
          "generate 5 multiple-choice questions with exactly 4 options each. "
          "Return ONLY valid JSON (no prose, no markdown) with this schema:\n"
          "[{\"question\":\"\",\"options\":[\"\",\"\",\"\",\"\"],\"correctAnswer\":\"A|B|C|D\"}]\n\n"
          "MP Data (sample): ${mpData.take(10).toList()}"
    });

    final quizJsonString = result.data['text'] as String;
    if (quizJsonString.isEmpty) throw Exception("Empty Gemini response");

    final List<dynamic> quizData = Utils.safeJsonDecode(quizJsonString);
    if (quizData.isEmpty) throw Exception("Empty quiz data parsed");

    // continue with Firestore save like you already have…
    // ...
  } catch (e) {
    Utils.dismissLoadingDialog();
    debugPrint("AI Quiz generation failed: $e");
    Utils.showSnackBar(
      message: "Failed to generate quiz",
      title: "Error",
      bgColor: Colors.red,
    );
  }
}
 */

  Future<void> generateAIQuiz() async {
    Utils.showCustomLoader();

    try {
      // 1) Source data
      final mpSnap = await FirebaseFirestore.instance.collection("MPs").get();
      final mpData = mpSnap.docs.map((d) => d.data()).toList();

      final gemini = GeminiService();
      final prompt =
          """
You are an AI quiz generator.  
Return ONLY a valid JSON array (no extra text, no markdown).  
Schema:
[
  {"question":"...", "options":["...","...","...","..."], "correctAnswer":"A|B|C|D"}
]

Rules:
- Always provide exactly 4 options.
- correctAnswer must ONLY be "A", "B", "C", or "D".  
- Never return full text answers (like "Ali Haji Dahir Saleban Adam").  
- Do not include ```json fences or explanations.  

Generate 5 multiple-choice questions based on the following MPs data:
${mpData.take(10).toList()}
""";

      /*  final prompt =
          "You are an AI quiz generator. Based on the following MPs data, "
          "generate 5 multiple-choice questions with exactly 4 options each. "
          "Return ONLY valid JSON (no prose, no markdown) with this schema:\n"
          "[{\"question\":\"\",\"options\":[\"\",\"\",\"\",\"\"],\"correctAnswer\":\"A|B|C|D\"}]\n\n"
          "MP Data (sample): ${mpData.take(10).toList()}"; */

      // 2) Call Gemini via HTTP
      final quizJsonString = await gemini.generateText(prompt);
      String cleaned = quizJsonString!
          .replaceAll(RegExp(r'```json', caseSensitive: false), '')
          .replaceAll('```', '')
          .trim();

      if (quizJsonString == null || quizJsonString.isEmpty) {
        throw Exception("Empty response from Gemini");
      }

      dynamic quizData;
      try {
        // quizData = jsonDecode(quizJsonString);
        quizData = jsonDecode(cleaned);
      } catch (e) {
        throw Exception("Invalid JSON from Gemini: $quizJsonString");
      }

      if (quizData is! List || quizData.isEmpty) {
        throw Exception("Parsed quiz data is invalid");
      }

      // 4) Create quiz doc
      final quizRef = FirebaseFirestore.instance
          .collection(AppKeys.quizCollection)
          .doc();
      await quizRef.set({
        "name": "AI Generated Quiz",
        "description": "Automatically generated quiz based on MPs data",
        "difficulty_level": "medium",
        "is_active": true,
        "created_at": Timestamp.now(),
        "passing_score": 70,
      });

      String _cleanLabelPrefixes(String s) =>
          s.replaceAll(RegExp(r'^[A-Da-d][\.\)]\s*'), '').trim();

      for (final q in quizData) {
        debugPrint("RAW options: ${q['options']}");
        debugPrint("RAW correct: ${q['correctAnswer']}");

        final List<String> cleanedOptions = (q["options"] as List)
            .map((o) => _cleanLabelPrefixes(o.toString()))
            .toList();

        String raw = (q["correctAnswer"] ?? "").toString().trim();
        String? letter;

        // Case 1: already A–D
        if (RegExp(r'^[A-D]$', caseSensitive: false).hasMatch(raw)) {
          letter = raw.toUpperCase();
        } else {
          // Case 2: raw is full text (match against options)
          final idx = cleanedOptions.indexWhere(
            (opt) => opt.toLowerCase() == raw.toLowerCase(),
          );
          if (idx >= 0) {
            letter = ['A', 'B', 'C', 'D'][idx];
          }
        }

        // fallback default
        letter ??= 'A';

        debugPrint("CLEAN options: $cleanedOptions");
        debugPrint("Resolved correct letter: $letter");

        await quizRef.collection("Questions").add({
          "question": q["question"],
          "options": cleanedOptions,
          "correctAnswers": [letter], // always a list
          "type": "singleChoice",
        });
      }

      Utils.dismissLoadingDialog();
      Utils.showSnackBar(
        message: "AI Quiz generated successfully!",
        title: "Success",
        bgColor: Colors.green,
      );
      await getQuizes();
    } catch (e) {
      Utils.dismissLoadingDialog();
      debugPrint("AI Quiz generation failed: $e");
      Utils.showSnackBar(
        message: "Failed to generate quiz",
        title: "Error",
        bgColor: Colors.red,
      );
    }
  }
}

class QuizTypeModel {
  final String name;
  final QuizTypes type;

  QuizTypeModel(this.name, this.type);
}
