import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/fms_model.dart';
import 'package:somali_web/module/fms/controller/fms_controller.dart';
import 'package:somali_web/widgets/responsive_layout.dart';

import '../../core/app_color.dart';
import '../../core/app_sizes.dart';
import '../../widgets/section_body.dart';
import 'widget/add_fms.dart';

class FmsPage extends GetView<FmsController> {
  const FmsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Federal Member State",
      hintTitle: "",
      onChange: (p0) {},
      actionChild: Material(
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () {
            showAddDialog();
          },
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Icon(Icons.add, color: Colors.blueGrey),
                SizedBox(width: 10),
                Text(
                  "Add FMS",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      child: Obx(
        () => controller.isFmsGetLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  _buildHeaderRow(),
                  Expanded(
                    child: ListView.builder(
                      itemCount: controller.fmsList.length,
                      itemBuilder: (context, index) {
                        var item = controller.fmsList[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 20,
                          ),
                          child: _buildDataRow(item),
                        );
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
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Text(
              "Action",
              textAlign: TextAlign.end,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(FmsModel item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(item.name ?? "", textAlign: TextAlign.start),
          ),
          SizedBox(width: 6),
          IconButton(
            onPressed: () {
              controller.nameController.text = item.name ?? "";
              showAddDialog(id: item.id);
            },
            icon: Icon(Icons.edit),
          ),
          IconButton(
            onPressed: () {
              showDeleteDialog(item.id ?? "");
            },
            icon: Icon(Icons.delete),
          ),
        ],
      ),
    );
  }

  void showDeleteDialog(String id) {
    Utils.showCustomDialog(
      alignment: Alignment.center,
      child: SizedBox(
        width: 340,
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Delete", style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 20),
                Text(
                  "Are you sure you want to delete this Federal Member State?",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        controller.deleteFms(id);
                      },
                      child: Text(
                        "Delete",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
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

  void showAddDialog({String? id}) {
    Utils.showCustomDialog(
      alignment: Alignment.centerRight,
      offset: const Offset(1, 0),
      child: Material(
        color: Colors.white,
        child: ResponsiveLayout(
          mobileBody: SizedBox(
            height: AppSizes.height,
            width: AppSizes.width * 0.9,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: AddFms(controller: controller, id: id),
            ),
          ),
          tabletBody: const SizedBox(),
          desktopBody: SizedBox(
            height: AppSizes.height,
            width: AppSizes.width * 0.3,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: AddFms(controller: controller, id: id),
            ),
          ),
        ),
      ),
    );
  }
}
