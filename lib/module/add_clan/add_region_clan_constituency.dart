import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/module/add_clan/controller/add_region_clan_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

import '../../data/model/region_clan_model.dart';

class AddRegionClanConstituency extends GetView<AddRegionClanController> {
  const AddRegionClanConstituency({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SectionBody(
        title: "Add ${controller.title.value}",
        hintTitle: "",
        onChange: (value) {},
        isSearchAvailable: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: ShadowWidget(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Obx(
                              () => Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      controller.selectedIdForEdit.value != null
                                          ? "Edit ${controller.title.value} Information"
                                          : "${controller.title.value} Information",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  controller.selectedIdForEdit.value != null
                                      ? InkWell(
                                          onTap: () {},
                                          child: Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Icon(Icons.close),
                                          ),
                                        )
                                      : const SizedBox(),
                                ],
                              ),
                            ),
                            SizedBox(height: 6),
                            Divider(
                              height: 1,
                              color: Colors.grey.withValues(alpha: 0.2),
                            ),
                            SizedBox(height: 40),
                            Obx(
                              () => CustomTextField(
                                controller: controller.nameController,
                                hintText:
                                    "Enter ${controller.title.value.toLowerCase()} name",
                                borderColor: Colors.grey.withValues(alpha: 0.2),
                                fillColor: Colors.white,
                                isShadow: true,
                                shadowColor: Colors.grey.withValues(alpha: 0.2),
                                hintColor: Colors.grey,
                              ),
                            ),

                            SizedBox(height: 40),
                            CustomButton(
                              onTap: () {
                                controller.saveData();
                              },
                              title: "Save Data",
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 14),
                    Expanded(
                      flex: 2,
                      child: ShadowWidget(
                        child: Obx(
                          () => ListView.builder(
                            itemCount: controller.dataList.length + 1,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  SizedBox(height: index == 0 ? 0 : 10),
                                  index == 0
                                      ? Row(
                                          children: <Widget>[
                                            Expanded(child: Text("Name")),
                                            Text("Actions"),
                                            SizedBox(width: 10),
                                          ],
                                        )
                                      : Row(
                                          children: <Widget>[
                                            Expanded(
                                              child: Text(
                                                controller
                                                    .dataList[index - 1]
                                                    .name,
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () {
                                                var item = controller
                                                    .dataList[index - 1];
                                                controller
                                                        .selectedIdForEdit
                                                        .value =
                                                    item.id;
                                                controller.nameController.text =
                                                    item.name;
                                              },
                                              icon: Icon(Icons.edit),
                                            ),
                                            IconButton(
                                              onPressed: () {
                                                showDeleteDialog(
                                                  context,
                                                  controller
                                                      .selectedPageType
                                                      .value,
                                                  controller.dataList[index -
                                                      1],
                                                );
                                              },
                                              icon: Icon(
                                                Icons.delete,
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                  SizedBox(height: index == 0 ? 10 : 0),
                                  Divider(
                                    height: 1,
                                    color: Colors.grey.withValues(alpha: 0.2),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context, int type, RegionClanModel item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "Delete",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          content: Text(
            "Do you want to delete ${item.name} ${type == 0
                ? "Region"
                : type == 1
                ? "Clan"
                : "Constituency"}?",
          ),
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
                controller.deleteData(item.id);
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
