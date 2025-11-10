import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:intl/intl.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';
import 'package:somali_web/module/quizzes/pages/add_quiz.dart';
import 'package:somali_web/module/quizzes/pages/quiz_list.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/shadow_widget.dart';
import '../../core/app_color.dart';
import '../../core/app_images.dart';
import '../../core/app_sizes.dart';
import '../../core/utils.dart';
import '../../widgets/custom_image.dart';
import '../../widgets/section_body.dart';

class QuizPage extends GetView<QuizController> {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.activePage.value == 1 || controller.activePage.value == 2
          ? AddQuiz(controller: controller)
          : SectionBody(
              title: "All Quizzes",
              hintTitle: "Search here",
              onChange: (value) {},
              actionChild: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Material(
                      color: AppColors.kSecondaryColor.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(20),
                      child: InkWell(
                        onTap: () {
                          controller.activePage.value = 1;
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(Icons.add, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                "Add Quiz",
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
                    SizedBox(width: 10),

                    Material(
                      color: Colors.deepPurple.withValues(alpha:  0.4),
                      borderRadius: BorderRadius.circular(20),
                      child: InkWell(
                        onTap: () async {
                          await controller.generateAIQuiz();
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.auto_awesome, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                "AI Auto Quiz",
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
                    SizedBox(width: 10),

                    IconButton(
                      onPressed: () {
                        controller.getQuizes();
                      },
                      icon: Icon(Icons.refresh, color: Colors.white),
                    ),
                  ],
                ),
              ),
              child: ResponsiveLayout(
                mobileBody: _mobileBody(),
                tabletBody: const SizedBox(),
                desktopBody: QuizList(controller: controller),
              ),
            ),
    );
  }

  Widget _mobileBody() {
    return Obx(
      () => controller.isQuizLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(14.0),
              child: ListView.builder(
                itemCount: controller.quizList.length,
                itemBuilder: (context, index) {
                  var item = controller.quizList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: ShadowWidget(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.only(
                              topLeft: Radius.circular(14),
                              topRight: Radius.circular(14),
                            ),
                            child: CustomImage(
                              path: AppImages.surveyBg,
                              height: getHeight(120),
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            item.name,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(item.description, maxLines: 2),
                          SizedBox(height: 20),
                          Row(
                            children: <Widget>[
                              Icon(
                                Icons.watch_later_outlined,
                                color: Colors.grey,
                                size: 18,
                              ),
                              SizedBox(width: 4),
                              Text(
                                DateFormat("MMM dd, yyyy").format(
                                  Utils.convertDateFromTimestamp(
                                    item.createdAt,
                                  ),
                                ),
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color: Colors.blueGrey,
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  controller.setEditData(item);
                                },
                                icon: Icon(
                                  Icons.edit,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.remove_red_eye,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
