import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/president_model.dart';
import 'package:somali_web/module/president_candidate/components/edit_president.dart';
import 'package:somali_web/module/president_candidate/controller/president_controller.dart';
import 'package:somali_web/widgets/responsive_layout.dart';

import '../../core/app_color.dart';
import '../../core/app_sizes.dart';
import '../../core/utils.dart';
import '../../widgets/custom_image.dart';
import '../../widgets/section_body.dart';
import '../../widgets/shadow_widget.dart';

class PresidentPage extends GetView<PresidentController> {
  const PresidentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: const SizedBox(),
      desktopBody: _desktopBody(),
    );
  }

  Widget _mobileBody() {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Obx(
        () => controller.isPresidentDataLoading.value
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: controller.presidentList.length,
                itemBuilder: (context, index) {
                  var model = controller.presidentList[index];
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: ShadowWidget(
                      child: Row(
                        children: <Widget>[
                          CustomImage(
                            path: model.image,
                            height: getWidth(100),
                            width: getWidth(100),
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: Text(
                                        model.name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    PopupMenuButton<String>(
                                      initialValue: null,
                                      onSelected: (item) {
                                        if (item == "edit") {
                                          showEditPresidentDialog(
                                            model,
                                            isMobile: true,
                                          );
                                          controller.setEditData(model);
                                        } else if (item == "delete") {
                                          showDeleteDialog(context, model);
                                        }
                                      },
                                      itemBuilder: (BuildContext context) =>
                                          <PopupMenuEntry<String>>[
                                            PopupMenuItem<String>(
                                              value: "edit",
                                              child: Text('Edit'),
                                            ),

                                            const PopupMenuItem<String>(
                                              value: "delete",
                                              child: Text('Delete'),
                                            ),
                                          ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Text("Region : ${model.region}"),
                                SizedBox(height: 6),
                                Text("Clan : ${model.clan}"),
                                SizedBox(height: 6),
                                Text("Party : ${model.party}"),
                              ],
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

  Widget _desktopBody() {
    return SectionBody(
      title: "Presidents",
      hintTitle: "Search here",
      onChange: (value) {},
      actionChild: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Material(
              color: AppColors.kSecondaryColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                onTap: () {},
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
                        "Add President",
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
          ),
          SizedBox(width: 10),
          IconButton(
            onPressed: () {
              controller.getPresidents();
            },
            icon: Icon(Icons.refresh, color: Colors.white),
          ),
        ],
      ),
      child: Obx(
        () => controller.isPresidentDataLoading.value
            ? Center(child: CircularProgressIndicator())
            : controller.presidentList.isNotEmpty
            ? _presidentList()
            : const SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Center(child: Text("No President Available")),
              ),
      ),
    );
  }

  Widget _presidentList() {
    return Column(
      children: [
        _buildHeaderRow(),
        Expanded(
          child: ListView.builder(
            itemCount: controller.presidentList.length,
            itemBuilder: (context, index) {
              var item = controller.presidentList[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: _buildDataRow(item, context),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Container(
        color: Colors.grey[200],

        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: const [
            Expanded(
              flex: 1,
              child: Text(
                "Image",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Region",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Clan",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Party",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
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

  Widget _buildDataRow(PresidentModel item, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: CustomImage(path: item.image, width: 40, height: 40),
            ),
          ),
          Expanded(flex: 3, child: Text(item.name)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(item.region)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(item.clan)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(item.party)),
          SizedBox(width: 6),

          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    showEditPresidentDialog(item);
                    controller.setEditData(item);
                  },
                  icon: Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () {
                    showDeleteDialog(context, item);
                  },
                  icon: Icon(Icons.delete),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void showEditPresidentDialog(
    PresidentModel president, {
    bool isMobile = false,
  }) {
    Utils.showCustomDialog(
      alignment: Alignment.centerRight,
      offset: const Offset(1, 0),
      child: Material(
        color: Colors.white,
        child: SizedBox(
          height: AppSizes.height,
          width: isMobile ? AppSizes.width * 0.9 : AppSizes.width * 0.4,
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: EditPresident(isMobile: isMobile),
          ),
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context, PresidentModel item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "Delete",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          content: Text("Do you want to delete ${item.name} President?"),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                "No",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Get.back();
                controller.deletePresident(item.id);
              },
              child: Text(
                "Yes",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
