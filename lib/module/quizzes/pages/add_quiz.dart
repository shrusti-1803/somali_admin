import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';
import 'package:somali_web/module/quizzes/widget/question.dart';
import 'package:somali_web/module/quizzes/widget/quiz_details.dart';
import 'package:somali_web/module/quizzes/widget/quiz_settings.dart';
import 'package:somali_web/widgets/section_body.dart';

class AddQuiz extends StatelessWidget {
  const AddQuiz({super.key, required this.controller});
  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      leading: Padding(
        padding: const EdgeInsets.only(right: 14),
        child: IconButton(
          onPressed: () {
            controller.activePage.value = 0;
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
      ),
      title: controller.activePage.value == 1 ? "Add Quiz" : "Edit Quiz",
      hintTitle: "",
      onChange: (p0) {},
    child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: controller.isEditLoading.value
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    SizedBox(height: 20),
                    SizedBox(
                      child: Material(
                        color: AppColors.kPrimaryColor.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Obx(
                            () => Row(
                              children: [
                                _tabItem(
                                  title: "Quiz Details",
                                  index: 0,
                                  isSelected: controller.selectedTab.value == 0,
                                ),
                                _tabItem(
                                  title: "Questions",
                                  index: 1,
                                  isSelected: controller.selectedTab.value == 1,
                                ),
                                _tabItem(
                                  title: "Settings",
                                  index: 2,
                                  isSelected: controller.selectedTab.value == 2,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Obx(
                      () => Container(
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.blueGrey.withValues(
                              alpha: controller.selectedTab.value == 1
                                  ? 0.1
                                  : 0.4,
                            ),
                          ),
                        ),
                        child: controller.selectedTab.value == 0
                            ? QuizDetails(controller: controller)
                            : controller.selectedTab.value == 1
                            ? Questions(controller: controller)
                            : QuizSettings(controller: controller),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.kPrimaryColor),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Icon(
                                  Icons.remove_red_eye,
                                  color: AppColors.kPrimaryColor,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Preview",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.kPrimaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Material(
                          color: AppColors.kPrimaryColor,
                          borderRadius: BorderRadius.circular(8),
                          child: InkWell(
                            onTap: () {
                              if (controller.activePage.value == 1) {
                                controller.saveQuiz();
                              } else {
                                controller.updateQuiz(
                                  controller.selectedQuiz.value?.id ?? "",
                                );
                              }
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Icon(Icons.upload, color: Colors.white),
                                  SizedBox(width: 10),
                                  Text(
                                    controller.activePage.value == 1
                                        ? "Publish Quiz"
                                        : "Update Quiz",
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
                  ],
                ),
              ),
      ),
    );
  }

  Expanded _tabItem({
    required String title,
    required int index,
    bool isSelected = false,
  }) {
    return Expanded(
      child: Material(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () {
            controller.selectedTab.value = index;
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
