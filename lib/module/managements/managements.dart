import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/management_model.dart';
import 'package:somali_web/module/managements/controller/management_controller.dart';
import 'package:somali_web/widgets/custom_text_field.dart';

import '../../core/app_color.dart';
import '../../widgets/section_body.dart';

class ManagementsPage extends GetView<ManagementController> {
  const ManagementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "All Managements",
      hintTitle: "",
      onChange: (p0) {},
      actionChild: Utils.isSuperAdmin()
          ? Material(
              color: AppColors.kSecondaryColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                onTap: () {
                  showDialog();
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
                        "Add Management",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : const SizedBox(),
      child: Obx(
        () => controller.isDataLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  _buildHeaderRow(),
                  Expanded(
                    child: ListView.builder(
                      itemCount: controller.users.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return _buildDataRow(controller.users[index]);
                      },
                    ),
                  ),
                ],
              ),
      ),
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
              flex: 2,
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Email",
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

  Widget _buildDataRow(ManagementModel model) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              model.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(model.email)),
          SizedBox(width: 6),
          Expanded(flex: 1, child: Text(model.role)),
          SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Utils.isSuperAdmin()
                    ? IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit, color: Colors.blueGrey),
                      )
                    : const SizedBox(),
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

  void showDialog() {
    Utils.showCustomDialog(
      alignment: Alignment.center,
      child: SizedBox(
        width: AppSizes.width * 0.3,
        child: Material(
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  "Add Managements",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  fillColor: Colors.white,
                  controller: controller.nameController,
                  prefixIcon: Icon(Icons.person),
                  hintText: "Name",
                ),
                SizedBox(height: 20),
                CustomTextField(
                  fillColor: Colors.white,
                  controller: controller.emailController,
                  prefixIcon: Icon(Icons.email),
                  hintText: "Email",
                ),
                SizedBox(height: 20),
                Obx(
                  () => DropdownButton2<String?>(
                    isExpanded: true,
                    underline: const SizedBox(),
                    buttonStyleData: ButtonStyleData(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.kPrimaryColor),
                      ),
                    ),
                    hint: Text(
                      "Select Role",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    value: controller.selectedRole.value,
                    onChanged: (v) {
                      controller.selectedRole.value = v;
                    },

                    items: controller.roles
                        .map(
                          (item) => DropdownMenuItem(
                            value: item,
                            child: Text(
                              item,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    TextButton(
                      onPressed: () {
                        controller.addManagement();
                      },
                      child: Text(
                        "Save",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.kPrimaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
