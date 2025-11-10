import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/module/add_mp/controller/add_mp_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_drop_down.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

class AddMpPage extends StatelessWidget {
  AddMpPage({super.key});

  final AddMpController controller = Get.put(
    AddMpController(),
    tag: 'add_mp',
    permanent: false,
  );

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
          SliverToBoxAdapter(child: _mpImageSection()),
          SliverPadding(padding: EdgeInsets.only(top: 20)),
          SliverToBoxAdapter(child: _generalInfoSection()),
        ],
      ),
    );
  }

  Widget _desktopBody() {
    return SectionBody(
      title: "Add MP",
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
                    Expanded(flex: 2, child: _mpImageSection()),
                    SizedBox(width: 14),
                    Expanded(flex: 3, child: _generalInfoSection()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mpImageSection() {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text("MP Image", style: TextStyle(fontWeight: FontWeight.w600)),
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

  Widget _generalInfoSection() {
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Obx(
                      () => _infoItem(
                        title: "MP Region",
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
                  ],
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _infoItem(
                  title: "Voting Location",
                  child: Obx(
                    () => CustomDropDown(
                      hintText: "Select Voting Location",
                      selectedValue: controller.selectedVotingLocation.value,
                      onChanged: (value) {
                        controller.selectedVotingLocation.value = value;
                      },
                      item: controller.votingLocations.value,
                      borderColor: Colors.grey.withValues(alpha: 0.2),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Obx(
                      () => _infoItem(
                        title: "MP Clan",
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
                    borderColor: Colors.grey.withValues(alpha: 0.2),
                    fillColor: Colors.white,
                    isShadow: true,
                    shadowColor: Colors.grey.withValues(alpha: 0.2),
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
                    borderColor: Colors.grey.withValues(alpha: 0.2),
                    fillColor: Colors.white,
                    isShadow: true,
                    shadowColor: Colors.grey.withValues(alpha: 0.2),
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
          SizedBox(height: 20),
          _infoItem(
            title: "Gender",
            child: Obx(
              () => DropdownButtonFormField<String>(
                initialValue: controller.selectedGender.value.isNotEmpty
                    ? controller.selectedGender.value
                    : null,
                hint: const Text("Select Gender"),
                items: controller.genderOptions
                    .map(
                      (gender) =>
                          DropdownMenuItem(value: gender, child: Text(gender)),
                    )
                    .toList(),
                onChanged: (value) {
                  controller.selectedGender.value = value ?? '';
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.indicatorColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.indicatorColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.indicatorColor),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),
          _infoItem(
            title: "Phone Numbers",
            child: _phoneInputSection(controller),
          ),

          SizedBox(height: 20),
          _infoItem(
            title: "Emails",
            child: _multiInputSection(
              controller: controller,
              label: "Enter email address",
              list: controller.emails,
              onAdd: controller.addEmail,
              onRemove: controller.removeEmail,
              type: "email",
            ),
          ),

          SizedBox(height: 20),
          _infoItem(
            title: "Social Media Links",
            child: _multiInputSection(
              controller: controller,
              label: "Enter social media URL",
              list: controller.socialLinks,
              onAdd: controller.addSocial,
              onRemove: controller.removeSocial,
              type: "link",
            ),
          ),

          SizedBox(height: 40),
          CustomButton(
            onTap: () {
              controller.saveMp();
            },
            title: "Save Data",
          ),
        ],
      ),
    );
  }

  Widget _phoneInputSection(AddMpController controller) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntlPhoneField(
            key: ValueKey(controller.detectedCountryCode.value),
            controller: controller.phoneController,
            initialCountryCode: controller.detectedCountryCode.value,
            initialValue: controller.countryDialCode.value,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'[0-9]'),
              ), // ✅ only digits
              LengthLimitingTextInputFormatter(
                15,
              ), // ✅ optional: limit to 15 digits
            ],
            decoration: InputDecoration(
              hintText: "Enter phone number",
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.indicatorColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.indicatorColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.indicatorColor),
              ),
            ),
            onChanged: (phone) async {
              try {
                final parsed = PhoneNumber.fromCompleteNumber(
                  completeNumber: phone.completeNumber,
                );
                final isValid = parsed.isValidNumber();
                controller.phoneIsValid.value = isValid;
              } catch (_) {
                controller.phoneIsValid.value = false;
              }
            },
            onCountryChanged: (country) {
              controller.countryDialCode.value = country.dialCode;
              controller.detectedCountryCode.value = country.code;
            },
          ),
          SizedBox(height: 10),
          Row(
            children: [
              CustomButton(
                title: "Add",
                horizontalPadding: 12,
                onTap: () async {
                  final number = controller.phoneController.text.trim();
                  final dial = controller.countryDialCode.value;
                  final completeNumber = '$dial$number';

                  // ✅ Parse and validate using phone_numbers_parser
                  try {
                    final parsed = PhoneNumber.fromCompleteNumber(
                      completeNumber: completeNumber,
                    );

                    final isValid = parsed.isValidNumber();
                    if (isValid) {
                      // ✅ Format nicely as "+254 9875033675"
                      final formatted =
                          "+${parsed.countryCode} ${parsed.number}";
                      controller.addPhone(formatted);
                      controller.phoneController.clear();
                      controller.phoneIsValid.value = false;
                    } else {
                      Utils.showSnackBar(
                        message: "Invalid phone number for selected country",
                      );
                    }
                  } catch (e) {
                    Utils.showSnackBar(message: "Invalid phone number format");
                  }
                },
              ),
            ],
          ),
          SizedBox(height: 10),
          Obx(
            () => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(
                controller.phoneNumbers.length,
                (index) => Chip(
                  label: Text(controller.phoneNumbers[index]),
                  deleteIcon: const Icon(Icons.close, size: 18),
                  onDeleted: () => controller.removePhone(index),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _multiInputSection({
    required AddMpController controller,
    required String label,
    required RxList<String> list,
    required Function(String) onAdd,
    required Function(int) onRemove,
    required String type, // "email" or "link"
  }) {
    TextEditingController tempController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: tempController,
                hintText: label,
                borderColor: Colors.grey.withValues(alpha: 0.2),
                fillColor: Colors.white,
                isShadow: true,
                shadowColor: Colors.grey.withValues(alpha: 0.2),
                hintColor: Colors.grey,
              ),
            ),
            SizedBox(width: 10),
            CustomButton(
              title: "Add",
              horizontalPadding: 10,
              onTap: () {
                String value = tempController.text.trim();
                if (value.isEmpty) return;

                bool valid = true;
                if (type == "email" && !controller.validateEmail(value)) {
                  valid = false;
                  Utils.showSnackBar(message: "Invalid email address");
                } else if (type == "link" && !controller.validateLink(value)) {
                  valid = false;
                  Utils.showSnackBar(message: "Invalid link");
                }

                if (valid) {
                  onAdd(value);
                  tempController.clear();
                }
              },
            ),
          ],
        ),
        SizedBox(height: 10),
        Obx(
          () => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(
              list.length,
              (index) => Chip(
                label: Text(list[index]),
                deleteIcon: Icon(Icons.close, size: 18),
                onDeleted: () => onRemove(index),
              ),
            ),
          ),
        ),
      ],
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
