import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/module/add_president/controller/add_president_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_drop_down.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

class AddPresident extends GetView<AddPresidentController> {
  const AddPresident({super.key});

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
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _imageSection()),
          SliverPadding(padding: EdgeInsets.only(top: 20)),
          SliverToBoxAdapter(child: _otherInfoSection()),
        ],
      ),
    );
  }

  Widget _desktopBody() {
    return SectionBody(
      title: "Add President",
      hintTitle: "",
      onChange: (value) {},
      isSearchAvailable: false,
      actionChild: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextButton(
          onPressed: () {},
          child: Text(
            "Get Region & Clan",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Obx(
          () => controller.isDataLoading.value
              ? Center(child: CircularProgressIndicator())
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(flex: 2, child: _imageSection()),
                          SizedBox(width: 14),
                          Expanded(flex: 3, child: _otherInfoSection()),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  ShadowWidget _otherInfoSection() {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "General Information",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 6),
          Divider(height: 1, color: Colors.grey.withValues(alpha: 0.4)),
          SizedBox(height: 20),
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
          CustomButton(
            onTap: () {
              controller.savePresident();
            },
            title: "Save Data",
          ),
        ],
      ),
    );
  }

  ShadowWidget _imageSection() {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "President Image",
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
          Obx(
            () => controller.selectedImage.value != null
                ? Row(
                    children: <Widget>[
                      SizedBox(width: 10),
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            controller.pickImageWeb();
                          },
                          title: "Replace",
                          horizontalPadding: 10,
                          titleColor: Colors.deepPurpleAccent,
                          color: Colors.white,
                          borderColor: AppColors.kPrimaryColor.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            controller.selectedImage.value = null;
                          },
                          title: "Remove",
                          titleColor: Colors.red,
                          horizontalPadding: 10,
                          color: Colors.white,
                          borderColor: AppColors.kPrimaryColor.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  )
                : const SizedBox(),
          ),
        ],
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
