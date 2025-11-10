import 'dart:typed_data';

import 'package:excel/excel.dart' as ex;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/module/main_page/controller/main_controller.dart';
import 'package:somali_web/module/mp/component/edit_mp.dart';
import 'package:somali_web/module/mp/component/mp_details.dart';
import 'package:somali_web/module/mp/controller/mp_controller.dart';
import 'package:somali_web/routes/app_routes.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

import '../../core/app_color.dart';
import '../../core/app_sizes.dart';
import '../../widgets/section_body.dart';

class MpPage extends GetView<MpController> {
  const MpPage({super.key});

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
        () => controller.isEditActive.value
            ? EditMp()
            : controller.isMpDataLoading.value
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: controller.mpList.length,
                itemBuilder: (context, index) {
                  var model = controller.mpList[index];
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
                                          controller.setEditData(model);
                                          controller.isEditActive.value = true;
                                        } else if (item == "details") {
                                          showDetailsDialog(
                                            model,
                                            isMobile: true,
                                          );
                                          controller.getCommentList(model.id);
                                        } else if (item == "delete") {
                                          showDeleteDialog(model.id);
                                        }
                                      },
                                      itemBuilder: (BuildContext context) =>
                                          <PopupMenuEntry<String>>[
                                            PopupMenuItem<String>(
                                              value: "edit",
                                              child: Text('Edit'),
                                            ),
                                            const PopupMenuItem<String>(
                                              value: "details",
                                              child: Text('View Details'),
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
                                Text("Seat No : ${model.seatNo}"),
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
    return Obx(
      () => controller.isEditActive.value
          ? EditMp()
          : SectionBody(
              title: "Member of Parliaments",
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
                        onTap: () async {
                          var result = await Utils.pickFile();
                          if (result != null && result.files.isNotEmpty) {
                            try {
                              Uint8List? fileBytes =
                                  result.files.first.bytes; // This works on Web
                              if (fileBytes != null) {
                                var excel = ex.Excel.decodeBytes(fileBytes);
                                // Process the Excel file
                                List<MpModel> mpList = [];
                                for (var sheetName in excel.tables.keys) {
                                  var rows = excel.tables[sheetName]!.rows;
                                  for (var row in rows) {
                                    if (row.first?.value != null &&
                                        row.first?.value
                                                .toString()
                                                .trim()
                                                .toLowerCase() !=
                                            "name") {
                                      String name = row.length > 0
                                          ? row[0]?.value?.toString().trim() ??
                                                ""
                                          : "";
                                      String clan = row.length > 1
                                          ? row[1]?.value?.toString().trim() ??
                                                ""
                                          : "";
                                      String party = row.length > 2
                                          ? row[2]?.value?.toString().trim() ??
                                                ""
                                          : "";
                                      String region = row.length > 3
                                          ? row[3]?.value?.toString().trim() ??
                                                ""
                                          : "";
                                      String seatNo = row.length > 4
                                          ? row[4]?.value?.toString().trim() ??
                                                ""
                                          : "";
                                      String subClan = row.length > 5
                                          ? row[5]?.value?.toString().trim() ??
                                                ""
                                          : "";
                                      String gender = row.length > 6
                                          ? row[6]?.value?.toString().trim() ??
                                                ""
                                          : "";

                                      // ✅ Convert comma-separated strings to lists
                                      List<String> phoneNumbers = [];
                                      if (row.length > 7 &&
                                          row[7]?.value != null) {
                                        phoneNumbers = row[7]!.value
                                            .toString()
                                            .split(',')
                                            .map((e) => e.trim())
                                            .where((e) => e.isNotEmpty)
                                            .toList();
                                      }

                                      List<String> emails = [];
                                      if (row.length > 8 &&
                                          row[8]?.value != null) {
                                        emails = row[8]!.value
                                            .toString()
                                            .split(',')
                                            .map((e) => e.trim())
                                            .where((e) => e.isNotEmpty)
                                            .toList();
                                      }

                                      List<String> socialLinks = [];
                                      if (row.length > 9 &&
                                          row[9]?.value != null) {
                                        socialLinks = row[9]!.value
                                            .toString()
                                            .split(',')
                                            .map((e) => e.trim())
                                            .where((e) => e.isNotEmpty)
                                            .toList();
                                      }

                                      // ✅ Create MP model with new fields
                                      MpModel mp = MpModel(
                                        id: '',
                                        name: name,
                                        image: '',
                                        clan: clan,
                                        region: region,
                                        party: party,
                                        bio: '',
                                        seatNo: seatNo,
                                        subClan: subClan,
                                        gender: gender,
                                        phoneNumbers: phoneNumbers,
                                        emails: emails,
                                        socialLinks: socialLinks,
                                      );

                                      mpList.add(mp);
                                    }
                                  }

                                  /*    for (var row in rows) {
                                    if (row.first?.value != null &&
                                        row.first?.value.toString() != "Name") {
                                      String name =
                                          row.first?.value.toString() ?? "";
                                      String clan = row.length > 1
                                          ? row[1]?.value.toString() ?? ""
                                          : '';
                                      String party = row.length > 2
                                          ? row[2]?.value.toString() ?? ""
                                          : '';
                                      String region = row.length > 3
                                          ? row[3]?.value.toString() ?? ""
                                          : '';
                                      String seatNo = row.length > 4
                                          ? row[4]?.value.toString() ?? ""
                                          : '';
                                      String subClan = row.length > 5
                                          ? row[5]?.value.toString() ?? ""
                                          : '';

                                      // Create an MpModel instance or do whatever you need with the data
                                      MpModel mp = MpModel(
                                        id: '',
                                        name: name,
                                        image: '',
                                        clan: clan,
                                        region: region,
                                        party: party,
                                        bio: '', // Handle bio if available
                                        seatNo: seatNo,
                                        subClan: subClan,
                                      );
                                      mpList.add(mp);
                                    }
                                  } */
                                }
                                await controller.saveMpData(mpList);
                              }
                            } on Exception catch (e) {
                              debugPrint("Error reading file: ${e.toString()}");
                            }
                          } else {
                            Utils.showSnackBar(message: "Please select a file");
                          }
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
                              Icon(Icons.file_copy, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                "Batch Upload",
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
                    Material(
                      color: AppColors.kSecondaryColor.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(20),
                      child: InkWell(
                        onTap: () {
                          var mainC = Get.find<MainController>();
                          mainC.selectedKey.value = "mp_sidebar";
                          mainC.selectedSideBar.value = 2;
                          mainC.pageController.jumpToPage(2);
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
                                "Add MP",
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
                      onPressed: () {
                        controller.getMpData();
                      },
                      icon: Icon(Icons.refresh, color: Colors.white),
                    ),
                  ],
                ),
              ),
              child: Obx(
                () => controller.isMpDataLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : _mpList(),
              ),
            ),
    );
  }

  Widget _mpList() {
    return Column(
      children: [
        _buildHeaderRow(),
        Expanded(
          child: ListView.builder(
            itemCount: controller.mpList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: _buildDataRow(controller.mpList[index]),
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
              flex: 4,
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
                "Seat No",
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

  Widget _buildDataRow(MpModel model) {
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
              // child: CustomImage(path: model.image, height: 40, width: 40),
              child: model.image != null && model.image.isNotEmpty
                  ? Image.network(
                      model.image,
                      fit: BoxFit.cover,
                      height: 40,
                      width: 40,
                    )
                  : Icon(Icons.person, size: 40, color: Colors.grey),
            ),
          ),
          Expanded(flex: 4, child: Text(model.name)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(model.region)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(model.clan)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(model.seatNo)),
          SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    controller.setEditData(model);
                    controller.isEditActive.value = true;
                  },
                  icon: Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () {
                    showDetailsDialog(model);
                    controller.getCommentList(model.id);
                  },
                  icon: Icon(Icons.remove_red_eye),
                ),
                IconButton(
                  onPressed: () {
                    showDeleteDialog(model.id);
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

  void showDetailsDialog(MpModel mp, {bool isMobile = false}) {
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
            child: MpDetails(mp: mp),
          ),
        ),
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
                  "Are you sure you want to delete this MP?",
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
                        controller.deleteMp(id);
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
}
