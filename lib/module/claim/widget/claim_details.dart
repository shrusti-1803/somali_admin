import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:somali_web/module/claim/controller/claim_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_image.dart';

import '../../../core/app_sizes.dart';
import '../../../data/model/claim_model.dart';

class ClaimDetails extends GetView<ClaimController> {
  const ClaimDetails({super.key, required this.item, this.isMobile = false});
  final ClaimModel item;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Expanded(
              child: Text(
                "Claim Details",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
        Text(
          "Claimed at - ${DateFormat("dd MMMM, yyyy At hh:mm a").format(item.claimedAt ?? DateTime.now())}",
        ),
        SizedBox(height: 20),
        Text("Claimed To", style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withValues(alpha: 0.6)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: isMobile
              ? Column(
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: CustomImage(
                        path: item.mp?.image,
                        width: getWidth(100),
                        height: getHeight(100),
                      ),
                    ),
                    SizedBox(width: 14),
                    _claimedToDetails(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: CustomImage(
                        path: item.mp?.image,
                        width: AppSizes.width * 0.1,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(child: _claimedToDetails()),
                  ],
                ),
        ),
        SizedBox(height: 40),
        Text("Claimed By", style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withValues(alpha: 0.6)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: isMobile
              ? Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: CustomImage(
                        path: item.claimedBy?.image,
                        width: getWidth(100),
                        height: getHeight(100),
                      ),
                    ),
                    SizedBox(height: 14),
                    _claimedByDetails(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: CustomImage(
                        path: item.claimedBy?.image,
                        width: AppSizes.width * 0.1,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(child: _claimedByDetails()),
                  ],
                ),
        ),
        SizedBox(height: 40),
        Text("Status", style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 20),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withValues(alpha: 0.5)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Obx(
            () => DropdownButton2<String?>(
              isExpanded: true,
              value: controller.selectedStatus.value,
              onChanged: (value) {
                controller.selectedStatus.value = value ?? "Pending";
              },
              underline: const SizedBox(),
              items: ["Pending", "Approved", "Reject"]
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
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomButton(
              onTap: () {
                controller.updateStatus(item.id ?? "");
              },
              title: "Update Status",
              horizontalPadding: 40,
            ),
          ],
        ),
      ],
    );
  }

  Column _claimedByDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          item.claimedBy?.name ?? "",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Text("Clan - "),
            Expanded(
              child: Text(
                item.claimedBy?.clan ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Text("Email - "),
            Expanded(
              child: Text(
                item.claimedBy?.email ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Text("Phone - "),
            Expanded(
              child: Text(
                item.claimedBy?.phone ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Column _claimedToDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          item.mp?.name ?? "",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Text("Clan - "),
            Expanded(
              child: Text(
                item.mp?.clan ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Text("Seat - "),
            Expanded(
              child: Text(
                item.mp?.seatNo ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Text("Region - "),
            Expanded(
              child: Text(
                item.mp?.region ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Text("Party - "),
            Expanded(
              child: Text(
                item.mp?.party ?? "",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
