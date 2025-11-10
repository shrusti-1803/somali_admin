import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';
import 'package:somali_web/module/news_articles/widget/action_buttons.dart';
import 'package:somali_web/module/news_articles/widget/file_upload_widget.dart';
import 'package:somali_web/module/news_articles/widget/rect_toggle.dart';
import 'package:somali_web/services/validation_service.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/section_body.dart';

class AddArticle extends StatefulWidget {
  const AddArticle({super.key, required this.controller});
  final NewsArticlesController controller;

  @override
  State<AddArticle> createState() => _AddArticleState();
}

class _AddArticleState extends State<AddArticle> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SectionBody(
        leading: Padding(
          padding: const EdgeInsets.only(right: 14),
          child: IconButton(
            onPressed: () {
              widget.controller.activePage.value = 0;
              widget.controller.setMode(PageMode.add, AppConstants.article);
            },
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          ),
        ),
        title: widget.controller.pageTitle.value,
        hintTitle: "",
        onChange: (p0) {},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            controller:
                widget.controller.scrollNewsController, // ✅ attach controller

            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 30),
                  Text(
                    "Artcile Information",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "Heading",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  CustomTextField(
                    // controller: widget.controller.artcileHeadController,
                    hintText: "Ex: Parliament Approves New Security Bill",
                    borderColor: Colors.blueGrey.withValues(alpha: 0.4),
                    validator: ValidationService.validateHeading,
                    readOnly: widget.controller.pageMode.value == PageMode.view,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Description",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  CustomTextField(
                    // controller: widget.controller.artcileDescController,
                    hintText:
                        "Ex: The bill aims to strengthen national security operations.",
                    borderColor: Colors.blueGrey.withValues(alpha: 0.4),
                    validator: ValidationService.validateDescription,
                    maxLines: 6,
                    readOnly: widget.controller.pageMode.value == PageMode.view,
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Category",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Obx(() {
                    if (widget.controller.categories.isEmpty) {
                      return const Text("No categories found");
                    }

                    final isViewMode =
                        widget.controller.pageMode.value == PageMode.view;

                    return AbsorbPointer(
                      // ✅ disables interaction
                      absorbing: isViewMode,
                      child: DropdownButton2<Map<String, dynamic>>(
                        isExpanded: true,
                        underline: const SizedBox(),
                        buttonStyleData: ButtonStyleData(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 0,
                          ),
                          decoration: BoxDecoration(
                            color: isViewMode
                                ? Colors.grey.shade100
                                : Colors
                                      .transparent, // ✅ background for view mode
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.blueGrey.withValues(alpha: 0.4),
                            ),
                          ),
                        ),

                        value: widget.controller.selectedCategory.value,

                        onChanged: (value) {
                          if (value != null) {
                            widget.controller.selectedCategory.value = value;
                          }
                        },

                        items: widget.controller.categories.map((item) {
                          return DropdownMenuItem<Map<String, dynamic>>(
                            value: item,
                            child: Text(
                              item["name"],
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isViewMode
                                    ? Colors.grey
                                    : Colors
                                          .black, // ✅ text greyed out in view mode
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    );
                  }),
                  SizedBox(height: 20),

                  Text(
                    "Content",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  CustomTextField(
                    validator: ValidationService.validateContent,
                    // controller: widget.controller.artcileContentController,
                    hintText:
                        "Ex: Today, lawmakers passed the long-awaited bill on security reforms...",
                    borderColor: Colors.blueGrey.withValues(alpha: 0.4),
                    maxLines: 10,
                    readOnly: widget.controller.pageMode.value == PageMode.view,
                  ),
                  SizedBox(height: 20),

                  FileUploadWidget(),
                  SizedBox(height: 20),

                  // Notification Toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Send Push Notification",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Obx(
                        () => RectToggle(
                          value: widget.controller.sendNotification.value,
                          onChanged: (val) {
                            if (widget.controller.pageMode.value ==
                                PageMode.view) {
                              return;
                            }
                            widget.controller.sendNotification.value = val;
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  if (widget.controller.pageMode.value != PageMode.view)
                    ActionButtons(
                      formKey: formKey,
                      type: AppConstants.article,
                      controller: widget.controller,
                    ),
                  SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
