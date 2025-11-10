import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';

import '../../../core/enum.dart';
import '../../../core/utils.dart';
import '../../../widgets/custom_text_field.dart';

class QuizDetails extends StatelessWidget {
  const QuizDetails({super.key, required this.controller});
  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          "Quiz Information",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        SizedBox(height: 20),
        Text(
          "Quiz Name",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 4),
        CustomTextField(
          controller: controller.nameController,
          hintText: "Untitled Quiz",
          borderColor: Colors.blueGrey.withValues(alpha: 0.4),
        ),
        SizedBox(height: 20),
        Text(
          "Description",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 4),
        CustomTextField(
          controller: controller.descriptionController,
          hintText: "Quiz Description",
          borderColor: Colors.blueGrey.withValues(alpha: 0.4),
          maxLines: 6,
        ),
        SizedBox(height: 20),
        Text(
          "Difficulty Level",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 4),
        Obx(
          () => DropdownButton2<DifficultyLevel?>(
            isExpanded: true,
            underline: const SizedBox(),
            buttonStyleData: ButtonStyleData(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.blueGrey.withValues(alpha: 0.4),
                ),
              ),
            ),
            hint: Text(
              "Select level",
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).hintColor,
              ),
            ),
            value: controller.selectedDifficulty.value,
            onChanged: (value) {
              if (value == null) return;
              controller.selectedDifficulty.value = value;
            },

            items: AppConstants.dificultyLevelList
                .map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      Utils.toPascalCase(item.name),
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
      ],
    );
  }
}
