import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/app_images.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/news_articles/add_category.dart';
import 'package:somali_web/module/news_articles/add_news.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';
import 'package:somali_web/module/news_articles/news_articles_list.dart';
import 'package:somali_web/module/news_articles/widget/build_media_preview.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/section_body.dart';

class NewsArticlesPage extends StatefulWidget {
  const NewsArticlesPage({super.key});

  @override
  State<NewsArticlesPage> createState() => _NewsArticlesPageState();
}

class _NewsArticlesPageState extends State<NewsArticlesPage> {
  final NewsArticlesController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchNewsAndArticles();
    controller.fetchFms();
    controller.fetchCategories();
  }

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.activePage.value == 1
          ? AddNews(controller: controller)
          // : controller.activePage.value == 2
          // ? AddArticle(controller: controller)
          : controller.activePage.value == 3
          ? AddCategory()
          : SectionBody(
              title: "News & Articles",
              hintTitle: "Search here",
              onChange: (value) {},
              actionChild: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: isMobile(context)
                    ? PopupMenuButton<String>(
                        iconColor: Colors.white,
                        onSelected: (value) {
                          if (value == "news") {
                            controller.activePage.value = 1;
                            controller.pageTitle.value = "Add News";
                          }
                          if (value == "article") {
                            controller.activePage.value = 2;
                            controller.pageTitle.value = "Add Article";
                          }
                          if (value == "category") {
                            controller.activePage.value = 3;
                          }
                          if (value == "refresh") {
                            controller.fetchNewsAndArticles();
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: "news",
                            child: Text("Add News"),
                          ),
                          const PopupMenuItem(
                            value: "article",
                            child: Text("Add Article"),
                          ),
                          const PopupMenuItem(
                            value: "category",
                            child: Text("Add Category"),
                          ),
                          const PopupMenuItem(
                            value: "refresh",
                            child: Text("Refresh"),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Material(
                            color: AppColors.kSecondaryColor.withValues(
                              alpha: 0.4,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            child: InkWell(
                              onTap: () async {
                                Get.dialog(
                                  AlertDialog(
                                    title: const Text(
                                      "Batch Upload Confirmation",
                                    ),
                                    content: const Text(
                                      "Do you want to publish all uploaded news & articles directly to users,\n"
                                      "or save them as drafts for admin review before publishing?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Get.back(); // close dialog
                                          controller.pickAndUploadExcelFile(
                                            isPublishDirectly: false,
                                          );
                                        },
                                        child: const Text("Save as Draft"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          Get.back(); // close dialog
                                          controller.pickAndUploadExcelFile(
                                            isPublishDirectly: true,
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                        ),
                                        child: const Text("Publish Directly"),
                                      ),
                                    ],
                                  ),
                                  barrierDismissible: false,
                                );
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
                                    const SizedBox(width: 10),
                                    const Text(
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

                          buildActionButton(
                            label: "News",
                            icon: Icons.add,
                            onTap: () {
                              controller.activePage.value = 1;
                              controller.pageTitle.value = "Add News";
                            },
                          ),
                          const SizedBox(width: 10),

                          buildActionButton(
                            label: "Category",
                            icon: Icons.add,
                            onTap: () => controller.activePage.value = 3,
                          ),
                          const SizedBox(width: 10),

                          buildActionButton(
                            label:
                                "Approve Drafts (${controller.draftCount.value})",
                            icon: Icons.check_circle,
                            onTap: () {
                              Get.dialog(
                                AlertDialog(
                                  title: const Text("Approve All Drafts"),
                                  content: const Text(
                                    "Are you sure you want to publish all saved drafts?\n"
                                    "This action will make them visible to all users.",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Get.back(),
                                      child: const Text("Cancel"),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Get.back();
                                        controller.approveAllDrafts();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                      ),
                                      child: const Text("Approve All"),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          const SizedBox(width: 10),

                          IconButton(
                            onPressed: () => controller.fetchNewsAndArticles(),
                            icon: const Icon(
                              Icons.refresh,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
              ),

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    /*     // 🔹 Tabs for News & Articles
                    Material(
                      color: AppColors.kPrimaryColor.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Obx(
                          () => Row(
                            children: [
                              _tabItem(
                                title: "News",
                                index: 0,
                                isSelected: controller.selectedTab.value == 0,
                              ),
                              _tabItem(
                                title: "Articles",
                                index: 1,
                                isSelected: controller.selectedTab.value == 1,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ), */

                    // 🔹 Content for selected tab
                    Expanded(
                      child: Obx(() {
                        if (controller.isNewsArtcileLoading.value) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        // final isNews = controller.selectedTab.value == 0;

                        final items = controller.newsList;

                        // final items = isNews
                        //     ? controller.newsList
                        //     : controller.articleList;

                        if (items.isEmpty) {
                          return const Center(child: Text("No items found"));
                        }

                        return ResponsiveLayout(
                          mobileBody: mobileBody(),
                          tabletBody: const SizedBox(),
                          desktopBody: NewsArticlesList(
                            items: items,
                            controller: controller,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  /* 
  Expanded _tabItem({
    required String title,
    required int index,
    bool isSelected = false,
  }) {
    return Expanded(
      child: Material(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () {
            controller.selectedTab.value = index;
            controller.fetchNewsAndArticles();
          },
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.black : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
 */
  Widget buildActionButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: AppColors.kSecondaryColor.withValues(alpha: 0.4),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: Colors.white),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget mobileBody() {
    // final items = isNews ? controller.newsList : controller.articleList;

    final items = controller.newsList;

    if (controller.isNewsArtcileLoading.value) {
      return const Center(child: CircularProgressIndicator());
    }

    if (items.isEmpty) {
      return const Center(child: Text("No items found"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.only(bottom: 12),
          color: Colors.white,
          elevation: 3,
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(14),
                  topRight: Radius.circular(14),
                ),
                child: buildMediaPreview(
                  item["mediaUrl"],
                  defaultImg: AppImages.defaultNews,
                ),
              ),
              ListTile(
                contentPadding: const EdgeInsets.all(12),
                title: Text(
                  item["heading"] ?? "Untitled",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  item["description"] ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == "edit") {
                      controller.setMode(
                        PageMode.edit,
                        controller.selectedTab.value == 0
                            ? AppConstants.news
                            : AppConstants.article,

                        item,
                      );

                      controller.activePage.value =
                          controller.selectedTab.value == 0 ? 1 : 2;
                    } else if (value == "delete") {
                      Get.defaultDialog(
                        contentPadding: EdgeInsets.only(
                          bottom: 20,
                          right: 40,
                          left: 40,
                        ),
                        title: "Confirm Delete",
                        titleStyle: TextStyle(fontWeight: FontWeight.bold),
                        middleText:
                            "Are you sure you want to delete this item?",
                        middleTextStyle: TextStyle(fontSize: 15),
                        textCancel: "Cancel",
                        textConfirm: "Delete",
                        confirmTextColor: Colors.white,
                        onConfirm: () {
                          controller.unpublishNewsArticle(
                            item["id"],
                            controller.selectedTab.value == 0
                                ? AppConstants.news
                                : AppConstants.article,
                          );
                          Get.back(); // close dialog
                        },
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: "edit", child: Text("Edit")),
                    const PopupMenuItem(value: "delete", child: Text("Delete")),
                  ],
                ),
                onTap: () {
                  controller.setMode(
                    PageMode.view,
                    controller.selectedTab.value == 0
                        ? AppConstants.news
                        : AppConstants.article,

                    item,
                  );
                  controller.activePage.value =
                      controller.selectedTab.value == 0 ? 1 : 2;
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
