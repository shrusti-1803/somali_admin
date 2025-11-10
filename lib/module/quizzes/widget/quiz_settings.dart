import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';

import '../../../core/constants.dart';

class QuizSettings extends StatelessWidget {
  const QuizSettings({super.key, required this.controller});
  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          "Quiz Settings",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        SizedBox(height: 20),
        Text(
          "Time Limit",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blueGrey.withValues(alpha: 0.4)),
          ),
          child: Obx(
            () => DropdownButton<String>(
              value: controller.selectedTimeLimit.value,
              icon: const SizedBox(),
              borderRadius: BorderRadius.circular(10),
              underline: const SizedBox(),
              isExpanded: true,
              padding: EdgeInsets.symmetric(horizontal: 14),
              hint: Text("Select item"),
              items: AppConstants.timeLimit.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                controller.selectedTimeLimit.value = newValue;
              },
            ),
          ),
        ),
        SizedBox(height: 20),
        Text(
          "Time Per Question",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blueGrey.withValues(alpha: 0.4)),
          ),
          child: Obx(
            () => DropdownButton<String>(
              value: controller.selectedTimePerQuestionLimit.value,
              icon: const SizedBox(),
              borderRadius: BorderRadius.circular(10),
              underline: const SizedBox(),
              isExpanded: true,
              padding: EdgeInsets.symmetric(horizontal: 14),
              hint: Text("Select item"),
              items: AppConstants.timePerQuestion.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                controller.selectedTimePerQuestionLimit.value = newValue;
              },
            ),
          ),
        ),
        SizedBox(height: 20),
        Obx(
          () => Text(
            "Passing Score : ${controller.rangeValue.value}%",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        Obx(
          () => RangeSlider(
            values: RangeValues(0, controller.rangeValue.value.toDouble()),
            min: 0,
            max: 100,
            divisions: 20,
            labels: RangeLabels("", controller.rangeValue.value.toString()),
            onChanged: (RangeValues values) {
              controller.rangeValue.value = values.end.toInt();
            },
          ),
        ),

        SizedBox(height: 20),
      ],
    );
  }
}
