import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/module/president_candidate/controller/president_controller.dart';

import '../../../core/app_color.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_drop_down.dart';
import '../../../widgets/custom_image.dart';
import '../../../widgets/custom_text_field.dart';

class EditPresident extends GetView<PresidentController> {
  const EditPresident({super.key, this.isMobile = false});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Obx(
        () => controller.isEditDataLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Edit President",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: DecoratedBox(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey,
                              width: 1,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Icon(Icons.close, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 300,
                    width: isMobile ? AppSizes.width * 0.7 : getWidth(100),
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.kPrimaryColor.withValues(alpha: 0.2),
                        width: 3,
                      ),
                    ),
                    child: Obx(
                      () => controller.selectedImage.value != null
                          ? CustomImage(
                              path: "",
                              memoryData: controller.selectedImage.value,
                            )
                          : CustomImage(
                              path: controller.selectedPresident.value?.image,
                              memoryData: controller.selectedImage.value,
                            ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: getWidth(100),
                    child: CustomButton(
                      onTap: () {
                        controller.pickImageWeb();
                      },
                      title: "Add Image",
                      borderColor: AppColors.kPrimaryColor,
                      color: Colors.white,
                      titleColor: AppColors.kPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 40),
                  _infoItem(
                    title: "President Name",
                    child: CustomTextField(
                      controller: controller.nameController,
                      hintText: "Enter President name",
                      borderColor: Colors.grey.withValues(alpha: 0.2),
                      fillColor: Colors.white,
                      isShadow: true,
                      shadowColor: Colors.grey.withValues(alpha: 0.2),
                      hintColor: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 20),
                  Obx(
                    () => _infoItem(
                      title: "President Region",
                      child: CustomDropDown(
                        hintText: "Select Region",
                        selectedValue: controller.selectedRegion.value,
                        onChanged: (value) {
                          controller.selectedRegion.value = value;
                        },
                        item: controller.regionList.value,
                        borderColor: Colors.grey.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  _infoItem(
                    title: "President Clan",
                    child: CustomDropDown(
                      hintText: "Select Clan",
                      selectedValue: controller.selectedClan.value,
                      onChanged: (value) {
                        controller.selectedClan.value = value;
                      },
                      item: controller.clanList.value,
                      borderColor: Colors.grey.withValues(alpha: 0.2),
                    ),
                  ),
                  SizedBox(height: 20),
                  _infoItem(
                    title: "President Party",
                    child: CustomTextField(
                      controller: controller.partyController,
                      hintText: "Enter President party name",
                      borderColor: Colors.grey.withValues(alpha: 0.2),
                      fillColor: Colors.white,
                      isShadow: true,
                      shadowColor: Colors.grey.withValues(alpha: 0.2),
                      hintColor: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomButton(
                        onTap: () {
                          controller.editPresident(
                            controller.selectedPresident.value!,
                          );
                        },
                        title: "Save Data",
                        horizontalPadding: 80,
                      ),
                    ],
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
