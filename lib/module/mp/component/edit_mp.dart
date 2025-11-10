import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/module/mp/controller/mp_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_drop_down.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

class EditMp extends GetView<MpController> {
  const EditMp({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      leading: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: IconButton(
          onPressed: () {
            controller.isEditActive(false);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      title: "Edit MP",
      hintTitle: "",
      onChange: (value) {},
      isSearchAvailable: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      flex: 2,
                      child: ShadowWidget(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              "MP Image",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              height: 300,
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: AppColors.kPrimaryColor.withValues(
                                    alpha: 0.2,
                                  ),
                                  width: 3,
                                ),
                              ),

                              child: Obx(
                                () => controller.selectedImage.value != null
                                    ? CustomImage(
                                        path: "",
                                        memoryData:
                                            controller.selectedImage.value,
                                      )
                                    : controller.selectedMp.value?.image != null
                                    ? CustomImage(
                                        path:
                                            controller.selectedMp.value?.image,
                                      )
                                    : Center(
                                        child: TextButton(
                                          onPressed: () {
                                            controller.pickImageWeb();
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: <Widget>[
                                              Icon(Icons.add),
                                              SizedBox(width: 14),
                                              Text("Add Photo"),
                                            ],
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: <Widget>[
                                SizedBox(width: 10),
                                Expanded(
                                  child: CustomButton(
                                    onTap: () {
                                      controller.pickImageWeb();
                                    },
                                    title: "Pick Image",
                                    horizontalPadding: 10,
                                    titleColor: Colors.deepPurpleAccent,
                                    color: Colors.white,
                                    borderColor: AppColors.kPrimaryColor
                                        .withValues(alpha: 0.6),
                                  ),
                                ),
                                SizedBox(width: 20),
                                Obx(
                                  () => controller.selectedImage.value != null
                                      ? Expanded(
                                          child: CustomButton(
                                            onTap: () {
                                              controller.selectedImage.value =
                                                  null;
                                            },
                                            title: "Remove",
                                            titleColor: Colors.red,
                                            horizontalPadding: 10,
                                            color: Colors.white,
                                            borderColor: AppColors.kPrimaryColor
                                                .withValues(alpha: 0.6),
                                          ),
                                        )
                                      : const SizedBox(),
                                ),
                                SizedBox(width: 10),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      flex: 3,
                      child: ShadowWidget(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              "General Information",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 6),
                            Divider(
                              height: 1,
                              color: Colors.grey.withValues(alpha: 0.4),
                            ),
                            SizedBox(height: 20),
                            _infoItem(
                              title: "MP Name",
                              child: CustomTextField(
                                controller: controller.nameController,
                                hintText: "Enter mp name",
                                borderColor: Colors.grey.withValues(alpha: 0.2),
                                fillColor: Colors.white,
                                isShadow: true,
                                shadowColor: Colors.grey.withValues(alpha: 0.2),
                                hintColor: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Obx(
                                        () => _infoItem(
                                          title: "MP Region",
                                          child: CustomDropDown(
                                            hintText: "Select Region",
                                            selectedValue:
                                                controller.selectedRegion.value,
                                            onChanged: (value) {
                                              controller.selectedRegion.value =
                                                  value;
                                            },
                                            item: controller.regionList.value,
                                            borderColor: Colors.grey.withValues(
                                              alpha: 0.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Obx(
                                        () => _infoItem(
                                          title: "MP Clan",
                                          child: CustomDropDown(
                                            hintText: "Select Clan",
                                            selectedValue:
                                                controller.selectedClan.value,
                                            onChanged: (value) {
                                              controller.selectedClan.value =
                                                  value;
                                            },
                                            item: controller.clanList.value,
                                            borderColor: Colors.grey.withValues(
                                              alpha: 0.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            _infoItem(
                              title: "MP Bio",
                              child: CustomTextField(
                                maxLines: 4,
                                controller: controller.bioController,
                                hintText: "Enter mp bio...",
                                borderColor: Colors.grey.withValues(alpha: 0.2),
                                fillColor: Colors.white,
                                isShadow: true,
                                shadowColor: Colors.grey.withValues(alpha: 0.2),
                                hintColor: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: _infoItem(
                                    title: "MP Seat No",
                                    child: CustomTextField(
                                      controller: controller.seatNoController,
                                      hintText: "Enter mp seat no",
                                      borderColor: Colors.grey.withValues(
                                        alpha: 0.2,
                                      ),
                                      fillColor: Colors.white,
                                      isShadow: true,
                                      shadowColor: Colors.grey.withValues(
                                        alpha: 0.2,
                                      ),
                                      hintColor: Colors.grey,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _infoItem(
                                    title: "MP Sub-Clan",
                                    child: CustomTextField(
                                      controller: controller.subClanController,
                                      hintText: "Enter mp sub clan",
                                      borderColor: Colors.grey.withValues(
                                        alpha: 0.2,
                                      ),
                                      fillColor: Colors.white,
                                      isShadow: true,
                                      shadowColor: Colors.grey.withValues(
                                        alpha: 0.2,
                                      ),
                                      hintColor: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 20),
                            _infoItem(
                              title: "MP Party Name",
                              child: CustomTextField(
                                controller: controller.partyController,
                                hintText: "Enter mp party name",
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
                                controller.editMp();
                              },
                              title: "Save Data",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: Colors.black.withValues(alpha: 0.6),
          ),
        ),
        SizedBox(height: 4),
        child,
      ],
    );
  }
}
