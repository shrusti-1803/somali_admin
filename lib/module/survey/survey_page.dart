import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/data/model/survey_model.dart';
import 'package:somali_web/module/survey/controller/survey_controller.dart';
import 'package:somali_web/module/survey/widget/add_survey.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/header_widget.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

import '../../core/app_color.dart';
import '../../core/utils.dart';
import '../../data/model/mp_model.dart';
import '../../widgets/section_body.dart';

class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  var controller = Get.find<SurveyController>();

  final ScrollController scController = ScrollController();

  @override
  void initState() {
    scController.addListener(() {
      if (scController.position.pixels >=
              scController.position.maxScrollExtent - 200 &&
          !controller.isSurveyListLoading.value &&
          controller.hasMore.value) {
        controller.getSurveys();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: const SizedBox(),
      desktopBody: _desktopBody(),
    );
  }

  Widget _mobileBody() {
    return Column(
      children: <Widget>[
        SizedBox(height: 20),
        HeaderWidget(title: "All Surveys", hintTitle: "", onChange: (value) {}),
        SizedBox(height: 20),
        Expanded(
          child: Obx(
            () => controller.isSurveyListLoading.value
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: controller.surveyList.length,
                    itemBuilder: (context, index) {
                      var item = controller.surveyList[index];
                      return Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: ShadowWidget(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      item.question,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  item.isActive
                                      ? Text(
                                          "Active",
                                          style: TextStyle(
                                            color: AppColors.kPrimaryColor,
                                          ),
                                        )
                                      : Text(
                                          "In-active",
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Text("Total Ans : ${item.totalAns.toString()}"),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Type : ${controller.convertType(item.questionType)}",
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.remove_red_eye,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.delete_outline_rounded,
                                      color: Colors.blueGrey,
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
        ),
      ],
    );
  }

  Widget _desktopBody() {
    return SectionBody(
      title: "All Surveys",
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
                  showAddDialog();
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
                        "Add Survey",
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
              onPressed: () {},
              icon: Icon(Icons.refresh, color: Colors.white),
            ),
          ],
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Obx(
          () => controller.isSurveyListLoading.value
              ? Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    _buildHeaderRow(),
                    SizedBox(height: 14),
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.surveyList.length,
                        itemBuilder: (context, index) {
                          var item = controller.surveyList[index];
                          return _buildDataRow(item);
                        },
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Container(
        color: Colors.grey[200],
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: const [
            Expanded(
              flex: 3,
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: Text(
                "Type",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: Text(
                "Activity",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: Text(
                "Total Ans",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: Text(
                "Action",
                textAlign: TextAlign.end,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(SurveyModel model) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              model.question,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 6),
          Expanded(
            flex: 1,
            child: Text(controller.convertType(model.questionType)),
          ),
          SizedBox(width: 6),
          Expanded(
            flex: 1,
            child: model.isActive
                ? Text(
                    "Active",
                    style: TextStyle(color: AppColors.kPrimaryColor),
                  )
                : Text("In-active", style: TextStyle(color: Colors.grey)),
          ),
          SizedBox(width: 6),
          Expanded(flex: 1, child: Text(model.totalAns.toString())),
          SizedBox(width: 6),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.remove_red_eye, color: Colors.blueGrey),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.delete, color: Colors.blueGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void showAddDialog() {
    Utils.showCustomDialog(
      alignment: Alignment.centerRight,
      offset: Offset(1, 0),
      child: SizedBox(
        width: AppSizes.width * 0.36,
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          child: AddSurvey(),
        ),
      ),
    );
  }
}
