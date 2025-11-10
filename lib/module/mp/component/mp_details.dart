import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/module/mp/controller/mp_controller.dart';
import 'package:somali_web/widgets/custom_image.dart';

class MpDetails extends GetView<MpController> {
  const MpDetails({super.key, required this.mp});
  final MpModel mp;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isEditDataLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "MP Details",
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
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.4),
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.withValues(alpha: 0.2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(getWidth(20)),
                          child: CustomImage(
                            path: mp.image,
                            height: getWidth(40),
                            width: getWidth(40),
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              mp.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(mp.bio, style: TextStyle(fontSize: 16)),
                            Text(
                              "Region : ${mp.region}",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Clan : ${mp.clan}",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Sub Clan : ${mp.subClan}",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Seat No : ${mp.seatNo}",
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.thumb_up_alt_outlined,
                                      color: Colors.black54,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      Utils.formatNumber(mp.totalLike),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: getWidth(8)),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.comment,
                                      color: Colors.black54,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      Utils.formatNumber(mp.totalComment),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: getWidth(8)),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.share,
                                      color: Colors.black54,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      Utils.formatNumber(mp.totalShare),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Text("Comment List"),
                SizedBox(height: 20),
                Expanded(
                  child: Obx(
                    () => controller.isCommnetLoading.value
                        ? const SizedBox()
                        : ListView.builder(
                            itemCount: controller.commentList.length,
                            itemBuilder: (context, index) {
                              var item = controller.commentList[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: CustomImage(
                                            path: item.userImage,
                                            height: 40,
                                            width: 40,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.only(
                                              left: 10,
                                              right: 10,
                                              top: 4,
                                              bottom: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey.withValues(
                                                  alpha: 0.2,
                                                ),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                  item.userName,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(item.comment),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 50),
                                      child: Row(
                                        children: <Widget>[
                                          Text(
                                            Utils.formatTimeAgo(
                                              DateTime.parse(item.createdAt),
                                            ),
                                          ),
                                          SizedBox(width: 4),

                                          TextButton(
                                            onPressed: () {},
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: <Widget>[
                                                Icon(Icons.report),
                                                SizedBox(width: 4),
                                                Text(
                                                  "Report",
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          TextButton(
                                            onPressed: () {},
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: <Widget>[
                                                Icon(Icons.delete, size: 18),
                                                SizedBox(width: 4),
                                                Text(
                                                  "Delete",
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
    );
  }
}
