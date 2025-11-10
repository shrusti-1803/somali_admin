import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/survey_model.dart';
import 'package:somali_web/data/services/quiz_survey_service.dart';

class SurveyController extends GetxController {
  final _quizService = Get.find<QuizSurveyService>();

  var isSurveyListLoading = false.obs;
  var surveyList = <SurveyModel>[].obs;
  DocumentSnapshot? lastDoc;
  var hasMore = true.obs;
  final int limit = 20;

  //add survey
  final List<SurveyTypeModel> surveyTypes = <SurveyTypeModel>[
    SurveyTypeModel("Multi Selection", SurveyTypes.multiSelection),
    SurveyTypeModel("Single Selection", SurveyTypes.singleSelection),
    SurveyTypeModel("Text", SurveyTypes.text),
    SurveyTypeModel("True/False", SurveyTypes.trueFalse),
  ];
  var selectedType = Rxn<SurveyTypeModel>();
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  var optionList = <OptionModel>[].obs;

  @override
  void onInit() {
    Future.wait([getSurveys()]);
    super.onInit();
  }

  
  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    super.onClose();
  }


  

  Future getSurveys() async {
    if (isSurveyListLoading.value || !hasMore.value) return;

    try {
      isSurveyListLoading.value = true;

      var result = await _quizService.getSurveys(
        lastDoc: lastDoc,
        limit: limit,
      );
      if (result != null) {
        if (result.items.isNotEmpty) {
          surveyList.addAll(result.items);
          lastDoc = result.lastDoc;
        } else {
          surveyList.value = result.items;
        }

        isSurveyListLoading.value = false;

        if (result.items.length < limit) {
          hasMore.value = false;
        }
      } else {
        isSurveyListLoading.value = false;
      }
    } on Exception catch (e) {
      isSurveyListLoading.value = false;
      debugPrint("Error to get survey data. Exception ${e.toString()}");
    }
  }

  Future<void> refreshData() async {
    surveyList.clear();
    lastDoc = null;
    hasMore.value = true;
    await getSurveys();
  }

  void changeTypes(SurveyTypeModel type) {
    selectedType.value = type;
    if (type.type == SurveyTypes.multiSelection ||
        type.type == SurveyTypes.singleSelection) {
      var list = [
        OptionModel("a", TextEditingController()),
        OptionModel("b", TextEditingController()),
        OptionModel("c", TextEditingController()),
        OptionModel("d", TextEditingController()),
      ];
      optionList.value = list;
    } else if (type.type == SurveyTypes.trueFalse) {
      var list = [
        OptionModel("a", TextEditingController(text: "True")),
        OptionModel("b", TextEditingController(text: "False")),
      ];
      optionList.value = list;
    } else {
      optionList.clear();
    }
  }

  Future saveSurvey() async {
    if (nameController.text.isEmpty) {
      Utils.showSnackBar(message: "Please enter survey name");
      return;
    }

    if (selectedType.value == null) {
      Utils.showSnackBar(message: "Please select survey type");
      return;
    }

    if (selectedType.value!.type == SurveyTypes.multiSelection ||
        selectedType.value!.type == SurveyTypes.singleSelection) {
      var item = optionList.firstWhereOrNull(
        (item) => item.controller.text.isEmpty,
      );
      if (item != null) {
        Utils.showSnackBar(message: "Please enter answers");
        return;
      }
    }

    try {
      Utils.showCustomLoader();
      await _quizService.saveSurvey(
        SurveyModel(
          id: "",
          question: nameController.text,
          options: optionList.map((item) => item.controller.text).toList(),
          questionType: selectedType.value!.type.name,
          createdAt: Timestamp.now(),
        ),
      );
      Utils.dismissLoadingDialog();
      Utils.showSuccessSnackBar(message: "Survey added successfully.");
    } on Exception catch (e) {
      debugPrint("Error to add survey. Exception ${e.toString()}");
      Utils.dismissLoadingDialog();
    }
  }

  String convertType(String type) {
    if (type == SurveyTypes.multiSelection.name) {
      return "Multi-Selection";
    }
    if (type == SurveyTypes.singleSelection.name) {
      return "Single-Selection";
    }
    if (type == SurveyTypes.trueFalse.name) {
      return "True/False";
    }
    return "Text";
  }
}

class SurveyTypeModel {
  final String name;
  final SurveyTypes type;

  SurveyTypeModel(this.name, this.type);
}

class OptionModel {
  final String option;
  final TextEditingController controller;

  OptionModel(this.option, this.controller);
}
