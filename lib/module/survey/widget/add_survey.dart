import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/survey/controller/survey_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_text_field.dart';

import '../../../core/app_color.dart';

class AddSurvey extends GetView<SurveyController> {
  const AddSurvey({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  "Add Survey",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.4)),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.close_rounded),
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
          Text("Name", style: TextStyle(color: Colors.grey)),
          SizedBox(height: 4),
          CustomTextField(
            controller: controller.nameController,
            hintText: "Survey name...",
            borderColor: Colors.grey.withValues(alpha: 0.2),
          ),
          SizedBox(height: 20),
          Text("Description", style: TextStyle(color: Colors.grey)),
          SizedBox(height: 4),
          CustomTextField(
            controller: controller.descriptionController,
            hintText: "Survey description...",
            maxLines: 4,
            borderColor: Colors.grey.withValues(alpha: 0.2),
          ),
          SizedBox(height: 20),
          Text("Type", style: TextStyle(color: Colors.grey)),
          SizedBox(height: 6),
          Obx(
            () => DropdownButton2<SurveyTypeModel?>(
              isExpanded: true,
              underline: const SizedBox(),
              buttonStyleData: ButtonStyleData(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                ),
              ),
              hint: Text(
                "Select survey type",
                style: TextStyle(
                  fontSize: 14,
                  color: Theme.of(context).hintColor,
                ),
              ),
              value: controller.selectedType.value,
              onChanged: (value) {
                if (value != null) {
                  controller.changeTypes(value);
                }
              },
              items: controller.surveyTypes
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
          Obx(
            () => Column(
              children: List.generate(controller.optionList.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: option(
                    index: index,
                    model: controller.optionList[index],
                  ),
                );
              }),
            ),
          ),
          Obx(
            () =>
                controller.selectedType.value != null &&
                    (controller.selectedType.value!.type ==
                            SurveyTypes.multiSelection ||
                        controller.selectedType.value!.type ==
                            SurveyTypes.singleSelection)
                ? Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: TextButton(
                      onPressed: () {
                        controller.optionList.add(
                          OptionModel('', TextEditingController()),
                        );
                      },
                      child: Text("Add Option"),
                    ),
                  )
                : const SizedBox(),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              CustomButton(
                onTap: () {
                  controller.saveSurvey();
                },
                title: "Add Survey",
                verticalPadding: 20,
                horizontalPadding: 40,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget option({
    required int index,
    required OptionModel model,
    bool isSelected = false,
    bool isTrueFalse = false,
  }) {
    return isTrueFalse
        ? AbsorbPointer(
            child: CustomTextField(
              controller: model.controller,
              hintText: "hint",
              borderColor: Colors.blueGrey.withValues(alpha: 0.4),
            ),
          )
        : CustomTextField(
            controller: model.controller,
            hintText: "answer ${index + 1}",
            hintColor: Colors.grey.withValues(alpha: 0.3),
            borderColor: Colors.blueGrey.withValues(alpha: 0.4),
            suffixIcon: index > 3
                ? IconButton(
                    onPressed: () {
                      controller.optionList.removeAt(index);
                    },
                    icon: Icon(Icons.close),
                  )
                : const SizedBox(),
          );
  }
}
