import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:intl/intl.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/claim_model.dart';
import 'package:somali_web/module/claim/controller/claim_controller.dart';
import 'package:somali_web/module/claim/widget/claim_details.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

import '../../core/app_color.dart';
import '../../widgets/custom_image.dart';
import '../../widgets/section_body.dart';

class ClaimsPage extends GetView<ClaimController> {
  const ClaimsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Claims",
      hintTitle: "Search here",
      onChange: (value) {},
      actionChild: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: IconButton(
          onPressed: () {},
          icon: Icon(Icons.refresh, color: Colors.white),
        ),
      ),
      child: Obx(
        () => controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : _mpList(),
      ),
    );
  }

  Widget _mpList() {
    return ResponsiveLayout(
      mobileBody: ListView.builder(
        itemCount: controller.claims.length,
        itemBuilder: (context, index) {
          var item = controller.claims[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _mobileClaimCard(item),
          );
        },
      ),
      tabletBody: const SizedBox(),
      desktopBody: Column(
        children: [
          _buildHeaderRow(),
          Expanded(
            child: ListView.builder(
              itemCount: controller.claims.length,
              itemBuilder: (context, index) {
                var item = controller.claims[index];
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
    );
  }

  Widget _mobileClaimCard(ClaimModel item) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: ShadowWidget(
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    DateFormat(
                      "dd MMM yyyy",
                    ).format(item.claimedAt ?? DateTime.now()),
                  ),
                ),
                Utils.generateStatus(item.status ?? "pending"),
                _actionWidget(item, isMobile: true),
              ],
            ),
            Divider(color: Colors.grey.withValues(alpha: 0.2)),
            Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        "Claimed By : ",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomImage(
                        path: item.claimedBy?.image,
                        height: getWidth(100),
                        width: getWidth(100),
                      ),
                      SizedBox(height: 10),
                      Text(item.claimedBy?.name ?? ""),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        "Claimed To : ",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomImage(
                        path: item.mp?.image,
                        height: getWidth(100),
                        width: getWidth(100),
                      ),
                      SizedBox(height: 10),
                      Text(item.mp?.name ?? ""),
                    ],
                  ),
                ),
              ],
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
              flex: 1,
              child: Text(
                "Image",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: Text(
                "Mail",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 4),
            Expanded(
              flex: 2,
              child: Text(
                "Mp Image",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Mp Name",
                textAlign: TextAlign.start,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Text(
                "Status",
                textAlign: TextAlign.center,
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

  Widget _buildDataRow(ClaimModel item) {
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
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.withValues(alpha: 0.4),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CustomImage(
                    path: item.claimedBy?.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Expanded(flex: 2, child: Text(item.claimedBy?.name ?? "")),
          SizedBox(width: 10),
          Expanded(flex: 2, child: Text(item.email ?? "")),
          SizedBox(width: 4),
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.withValues(alpha: 0.4),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CustomImage(path: item.mp?.image, fit: BoxFit.cover),
                ),
              ),
            ),
          ),
          SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Text(item.mp?.name ?? "", textAlign: TextAlign.start),
          ),
          SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.center,
              child: Utils.generateStatus(item.status ?? "pending"),
            ),
          ),
          SizedBox(width: 6),
          Expanded(flex: 2, child: _actionWidget(item)),
        ],
      ),
    );
  }

  Row _actionWidget(ClaimModel item, {bool isMobile = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          onPressed: () {
            controller.selectedStatus.value = Utils.toPascalCase(
              item.status ?? "pending",
            );
            showDetailsDialog(item, isMobile: isMobile);
          },
          icon: Icon(
            FontAwesomeIcons.eye,
            color: AppColors.kPrimaryColor,
            size: 16,
          ),
        ),
        IconButton(
          onPressed: () {
            showDeleteDialog();
          },
          icon: Icon(FontAwesomeIcons.trashCan, size: 16, color: Colors.red),
        ),
      ],
    );
  }

  void showDetailsDialog(ClaimModel item, {bool isMobile = false}) {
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
            child: ClaimDetails(item: item, isMobile: isMobile),
          ),
        ),
      ),
    );
  }

  void showDeleteDialog() {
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
                  "Are you sure you want to delete this claim?",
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
                      onPressed: () {},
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
