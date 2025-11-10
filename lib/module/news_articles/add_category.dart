import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';
import 'package:somali_web/widgets/section_body.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  final NewsArticlesController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Add Category",
      hintTitle: "",
      onChange: (p0) {},
      leading: Padding(
        padding: const EdgeInsets.only(right: 14),
        child: IconButton(
          onPressed: () {
            controller.activePage.value = 0;
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () => controller.showCategoryDialog(context),
                icon: const Icon(Icons.add),
                label: const Text("Add Category"),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final cat = controller.categories[index];
                    return Card(
                      child: ListTile(
                        title: Text(cat["name"]),
                        subtitle: Text(
                          "Created At: ${cat["createdAt"].toString().split(" ").first}",
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.edit,
                                color: AppColors.midGreyColor,
                              ),
                              onPressed: () => controller.showCategoryDialog(
                                context,
                                index: index,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: AppColors.midGreyColor,
                              ),
                              onPressed: () => controller.deleteCategory(index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
