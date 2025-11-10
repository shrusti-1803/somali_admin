import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/widgets/section_body.dart';

import '../controller/quiz_statistics_controller.dart';

class QuizStatistics extends GetView<QuizStatisticsController> {
  const QuizStatistics({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Quiz Statistics",
      hintTitle: "",
      onChange: (p0) {},
      child: SizedBox(),
    );
  }
}
