import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/app_images.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';
import 'package:somali_web/module/news_articles/widget/build_media_preview.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

class NewsArticlesList extends StatefulWidget {
  final NewsArticlesController controller;
  final RxList<Map<String, dynamic>> items;

  const NewsArticlesList({
    super.key,
    required this.controller,
    required this.items,
  });

  @override
  State<NewsArticlesList> createState() => _NewsArticlesListState();
}

class _NewsArticlesListState extends State<NewsArticlesList> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
      child: GridView.builder(
        itemCount: widget.items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          final item = widget.items[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                ShadowWidget(
                  padding: 0,
                  radius: 14,
                  child: Column(
                    children: <Widget>[
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(14),
                          topRight: Radius.circular(14),
                        ),
                        child: buildMediaPreview(item["mediaUrl"] , defaultImg: AppImages.defaultNews),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                item["heading"] ?? "No Title",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                item["categoryName"] ?? "No Category",
                                maxLines: 1,
                                style: TextStyle(
                                  color: AppColors.kSecondaryColor,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 5),
                              Text(
                                item["description"] ?? "No Description",
                                maxLines: 1,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),

                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item["content"] ?? "No Content",
                                style: TextStyle(color: AppColors.midGreyColor),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: <Widget>[
                                  const Icon(
                                    Icons.watch_later_outlined,
                                    color: Colors.grey,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    (item["createdAt"] as Timestamp)
                                        .toDate()
                                        .toString()
                                        .split(".")
                                        .first,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    onPressed: () {
                                      widget.controller.setMode(
                                        PageMode.edit,
                                        widget.controller.selectedTab.value == 0
                                            ? AppConstants.news
                                            : AppConstants.article,

                                        item,
                                      );

                                      widget.controller.activePage.value =
                                          widget.controller.selectedTab.value ==
                                              0
                                          ? 1
                                          : 2;
                                    },
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.grey,
                                      size: 18,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      widget.controller.setMode(
                                        PageMode.view,
                                        widget.controller.selectedTab.value == 0
                                            ? AppConstants.news
                                            : AppConstants.article,

                                        item,
                                      );
                                      widget.controller.activePage.value =
                                          widget.controller.selectedTab.value ==
                                              0
                                          ? 1
                                          : 2;
                                    },
                                    icon: const Icon(
                                      Icons.remove_red_eye,
                                      color: Colors.grey,
                                      size: 18,
                                    ),
                                  ),
                                  /*   IconButton(
                                    onPressed: () {
                                      Get.defaultDialog(
                                        contentPadding: const EdgeInsets.only(
                                          bottom: 20,
                                          right: 40,
                                          left: 40,
                                        ),
                                        title: "Confirm the Action",
                                        titleStyle: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        middleText:
                                            item["status"] ==
                                                AppConstants.published
                                            ? "Are you sure you want to unpublish this item?"
                                            : "Are you sure you want to publish this item?",
                                        middleTextStyle: const TextStyle(
                                          fontSize: 15,
                                        ),
                                        textCancel: "NO",
                                        textConfirm: "YES",
                                        confirmTextColor: Colors.white,
                                        onConfirm: () async {
                                          final type =
                                              widget
                                                      .controller
                                                      .selectedTab
                                                      .value ==
                                                  0
                                              ? AppConstants.news
                                              : AppConstants.article;

                                          if (item["status"] ==
                                              AppConstants.published) {
                                            await widget.controller
                                                .unpublishNewsArticle(
                                                  item["id"],
                                                  type,
                                                );
                                          } else if (item["status"] ==
                                              AppConstants.unpublished) {
                                            await widget.controller
                                                .updateNewsArticle(
                                                  status:
                                                      AppConstants.published,
                                                  type: type,
                                                );
                                          }
                                          Get.back();
                                        },
                                      );
                                    },
                                    icon: Icon(
                                      item["status"] == AppConstants.published
                                          ? Icons
                                                .unpublished // show Unpublish icon
                                          : Icons.publish, // show Publish icon
                                      color: Colors.grey,
                                      size: 18,
                                    ),
                                  ),
                              */
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  right: 10,
                  top: 10,
                  child: CustomButton(
                    color: Colors.white,
                    verticalPadding: 2,
                    horizontalPadding: 15,
                    titleColor: AppColors.kPrimaryColor,
                    borderRadius: 20,
                    fontSize: 14,
                    onTap: () {},
                    title: item['status'] == AppConstants.published
                        ? AppConstants.published
                        : AppConstants.unpublished,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void viewOrEdit() {
    if (widget.controller.selectedTab.value == 0) {
      widget.controller.activePage.value = 1;
    }
    if (widget.controller.selectedTab.value == 1) {
      widget.controller.activePage.value = 2;
    }
  }
}
