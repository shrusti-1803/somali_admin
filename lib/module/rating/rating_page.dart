import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/data/model/rating_model.dart';
import 'package:somali_web/module/rating/controller/rating_controller.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

import '../../core/app_color.dart';
import '../../core/utils.dart';
import '../../widgets/custom_image.dart';
import '../../widgets/section_body.dart';

class RatingPage extends GetView<RatingController> {
  const RatingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: const SizedBox(),
      desktopBody: SectionBody(
        title: "MP Ratings",
        hintTitle: "Search here",
        onChange: (value) {},
        actionChild: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: IconButton(
            onPressed: () {
              controller.getRatingList();
            },
            icon: Icon(Icons.refresh, color: Colors.white),
          ),
        ),
        child: Obx(
          () => controller.isRatingLoading.value
              ? Center(child: CircularProgressIndicator())
              : _mpList(),
        ),
      ),
    );
  }

  Widget _mobileBody() {
    return Obx(
      () => controller.isRatingLoading.value
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: controller.ratingList.length,
              itemBuilder: (context, index) {
                var item = controller.ratingList[index];
                return Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: ShadowWidget(
                    child: Row(
                      children: <Widget>[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: CustomImage(
                            path: item.mpModel?.image,
                            width: AppSizes.width * 0.2,
                            height: AppSizes.width * 0.2,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.mpModel?.name ?? "",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      showDeleteDialog(
                                        "${item.mpId}_${item.userId}",
                                      );
                                    },
                                    icon: Icon(
                                      Icons.delete_outline_rounded,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 14),
                              Text(item.mpModel?.clan ?? ""),
                              SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: List.generate(5, (index) {
                                  return item.rate > index
                                      ? Icon(
                                          Icons.star_rounded,
                                          color: Colors.amber,
                                        )
                                      : Icon(
                                          Icons.star_border_rounded,
                                          color: Colors.grey,
                                        );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _mpList() {
    return Column(
      children: [
        _buildHeaderRow(),
        Expanded(
          child: ListView.builder(
            itemCount: controller.ratingList.length,
            itemBuilder: (context, index) {
              var item = controller.ratingList[index];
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
              flex: 3,
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: Text(
                "Rate",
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

  Widget _buildDataRow(RatingModel item) {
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
                    path: item.userModel?.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Expanded(flex: 3, child: Text(item.userModel?.name ?? "")),
          SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return item.rate > index
                    ? Icon(Icons.star_rounded, color: Colors.amber)
                    : Icon(Icons.star_border_rounded, color: Colors.grey);
              }),
            ),
          ),
          SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Text(item.mpModel?.name ?? "", textAlign: TextAlign.start),
          ),
          SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // IconButton(onPressed: () {}, icon: Icon(Icons.remove_red_eye)),
                IconButton(
                  onPressed: () {
                    showDeleteDialog("${item.mpId}_${item.userId}");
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
                  "Are you sure you want to delete this rating?",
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
                        controller.deleteRating(id);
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
