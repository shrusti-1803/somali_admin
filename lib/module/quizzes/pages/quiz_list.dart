import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:somali_web/core/app_images.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/module/quizzes/controller/quiz_controller.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

class QuizList extends StatelessWidget {
  const QuizList({super.key, required this.controller});
  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isQuizLoading.value
          ? Center(child: CircularProgressIndicator())
          :
          
           Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GridView.builder(
                itemCount: controller.quizList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  var item = controller.quizList[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ShadowWidget(
                      padding: 0,
                      radius: 14,
                      child: Column(
                        children: <Widget>[
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.only(
                              topLeft: Radius.circular(14),
                              topRight: Radius.circular(14),
                            ),
                            child: CustomImage(
                              path: AppImages.surveyBg,
                              height: getHeight(160),
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    item.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(item.description, maxLines: 2),
                                  Spacer(),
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
