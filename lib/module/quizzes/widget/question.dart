import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import '../../../core/app_color.dart';
import '../../../data/model/quiz_question_model.dart';
import '../../../widgets/custom_text_field.dart';

class Questions extends StatelessWidget {
  const Questions({super.key, required this.controller});
  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                "Quiz Information",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              Material(
                color: AppColors.kPrimaryColor,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: () {
                    controller.quizQuestionList.add(
                      QuizQuestionModel(
                        id: "",
                        question: "",
                        type: QuizTypes.singleChoice,
                        options: [],
                        correctAnswers: [],
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.add_circle_outline_rounded,
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Add Question",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Obx(
            () => Column(
              children: List.generate(controller.quizQuestionList.length, (
                index,
              ) {
                return Column(
                  children: [
                    SizedBox(height: index == 0 ? 0 : 10),
                    Divider(
                      color: Colors.grey.withValues(alpha: 0.2),
                      height: index == 0 ? 0 : 1,
                    ),
                    SizedBox(height: index == 0 ? 0 : 10),
                    ExpansionTile(
                      key: ValueKey(
                        controller.activeExpensionTile.value == index,
                      ),
                      onExpansionChanged: (value) {
                        controller.saveQuestionAnswers(
                          controller.activeExpensionTile.value,
                          index,
                        );
                        if (value) {
                          controller.activeExpensionTile.value = index;
                        } else {
                          controller.activeExpensionTile.value = null;
                        }
                      },
                      initiallyExpanded:
                          controller.activeExpensionTile.value == index,
                      title: Text(
                        "Question ${index + 1}",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      shape: Border(),
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      childrenPadding: EdgeInsets.symmetric(horizontal: 10),
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Question Text",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        CustomTextField(
                          controller: controller.questionTextController,
                          hintText: "",
                          borderColor: Colors.blueGrey.withValues(alpha: 0.4),
                          maxLines: 2,
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Answer Type",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Obx(
                          () => DropdownButton2<QuizTypeModel?>(
                            isExpanded: true,
                            underline: const SizedBox(),
                            buttonStyleData: ButtonStyleData(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 0,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.blueGrey.withValues(alpha: 0.4),
                                ),
                              ),
                            ),
                            hint: Text(
                              "Select type",
                              style: TextStyle(
                                fontSize: 14,
                                color: Theme.of(context).hintColor,
                              ),
                            ),
                            value: controller.selectedQuizType.value,
                            onChanged: (value) {
                              if (value == null) return;
                              controller.selectedQuizType.value = value;
                              controller.selectedAnswerList.clear();
                            },

                            items: controller.quizTypeList
                                .map(
                                  (item) => DropdownMenuItem(
                                    value: item,
                                    child: Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Options",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 10),
                        Obx(
                          () =>
                              controller.selectedQuizType.value?.type ==
                                  QuizTypes.trueFalse
                              ? Column(
                                  children: [
                                    _options(
                                      textController: TextEditingController(
                                        text: "True",
                                      ),
                                      ans: CorrectAns.A,
                                      isSelected: controller.selectedAnswerList
                                          .contains(CorrectAns.A),
                                      hint: "Option 1",
                                      isTrueFalse: true,
                                    ),
                                    SizedBox(height: 20),
                                    _options(
                                      textController: TextEditingController(
                                        text: "False",
                                      ),
                                      ans: CorrectAns.B,
                                      isSelected: controller.selectedAnswerList
                                          .contains(CorrectAns.B),
                                      hint: "Option 2",
                                      isTrueFalse: true,
                                    ),
                                  ],
                                )
                              : Column(
                                  children: <Widget>[
                                    _options(
                                      textController:
                                          controller.optionATextController,
                                      ans: CorrectAns.A,
                                      isSelected: controller.selectedAnswerList
                                          .contains(CorrectAns.A),
                                      hint: "Option 1",
                                    ),
                                    SizedBox(height: 20),
                                    _options(
                                      textController:
                                          controller.optionBTextController,
                                      ans: CorrectAns.B,
                                      isSelected: controller.selectedAnswerList
                                          .contains(CorrectAns.B),
                                      hint: "Option 2",
                                    ),
                                    SizedBox(height: 20),
                                    _options(
                                      textController:
                                          controller.optionCTextController,
                                      ans: CorrectAns.C,
                                      isSelected: controller.selectedAnswerList
                                          .contains(CorrectAns.C),
                                      hint: "Option 3",
                                    ),
                                    SizedBox(height: 20),
                                    _options(
                                      textController:
                                          controller.optionDTextController,
                                      ans: CorrectAns.D,
                                      isSelected: controller.selectedAnswerList
                                          .contains(CorrectAns.D),
                                      hint: "Option 4",
                                    ),
                                  ],
                                ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: CustomButton(
                                onTap: () {
                                  controller.saveQuestionAnswers(
                                    controller.activeExpensionTile.value,
                                    index,
                                  );
                                },
                                title: "Save",
                                horizontalPadding: 20,
                                verticalPadding: 8,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _options({
    required TextEditingController textController,
    required CorrectAns ans,
    required String hint,
    bool isSelected = false,
    bool isTrueFalse = false,
  }) {
    return Row(
      children: <Widget>[
        InkWell(
          onTap: () {
            var type = controller.selectedQuizType.value?.type;

            if (type == QuizTypes.singleChoice || type == QuizTypes.trueFalse) {
              controller.selectedAnswerList.clear();
              controller.selectedAnswerList.add(ans);
            } else if (type == QuizTypes.multiChoice) {
              if (controller.selectedAnswerList.contains(ans)) {
                controller.selectedAnswerList.remove(ans);
              } else {
                controller.selectedAnswerList.add(ans);
              }
            }
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.kPrimaryColor : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blueGrey, width: 2),
            ),
            child: isSelected
                ? Icon(Icons.check, color: Colors.white)
                : const SizedBox(),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: isTrueFalse
              ? AbsorbPointer(
                  child: CustomTextField(
                    controller: textController,
                    hintText: hint,
                    borderColor: Colors.blueGrey.withValues(alpha: 0.4),
                  ),
                )
              : CustomTextField(
                  controller: textController,
                  hintText: hint,
                  borderColor: Colors.blueGrey.withValues(alpha: 0.4),
                ),
        ),
      ],
    );
  }
}
