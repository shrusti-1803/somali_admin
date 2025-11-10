import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';

class ActionButtons extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final String type;
  final NewsArticlesController controller;

  const ActionButtons({
    super.key,
    required this.formKey,
    required this.type,
    required this.controller,
  });

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final mode = widget.controller.pageMode.value;
    final currentItem = widget.controller.currentItem;
    final status = currentItem?['status'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (mode == PageMode.add) ...[
          _buildActionButton(
            label: "Publish",
            status: AppConstants.published,
            isEdit: false,
          ),
          const SizedBox(width: 20),
          _buildActionButton(
            label: "Save as draft",
            status: AppConstants.unpublished,
            isEdit: false,
          ),
        ] else if (mode == PageMode.edit &&
            status == AppConstants.published) ...[
          _buildActionButton(
            label: "Update",
            status: AppConstants.published,
            isEdit: true,
          ),
          const SizedBox(width: 20),
          _buildActionButton(
            label: "Unpublish",
            status: AppConstants.unpublished,
            isEdit: true,
          ),
        ] else if (mode == PageMode.edit &&
            status == AppConstants.unpublished) ...[
          _buildActionButton(
            label: "Publish",
            status: AppConstants.published,
            isEdit: true,
          ),
          const SizedBox(width: 20),
          _buildActionButton(
            label: "Save as draft",
            status: AppConstants.unpublished,
            isEdit: true,
          ), // FIXED
        ],
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required String status,
    required bool isEdit,
  }) {
    return Material(
      color: status == AppConstants.unpublished
          ? Colors.grey[600]
          : AppColors.kPrimaryColor,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: _isLoading
            ? null
            : () async {
                if (!widget.formKey.currentState!.validate()) {
                  Get.snackbar(
                    "Validation Failed",
                    "Please fix errors before continuing",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                  return;
                }

                setState(() => _isLoading = true);
                try {
                  if (isEdit) {
                    // safety: ensure currentItem exists before update
                    if (widget.controller.currentItem == null) {
                      // This shouldn't normally happen, but guard for it.
                      log("Tried to update but currentItem is null");
                      Get.snackbar("Error", "No item selected to update");
                    } else {
                      await widget.controller.updateNewsArticle(
                        status: status,
                        type: widget.type,
                      );
                    }
                  } else {
                    await widget.controller.addNewsArticle(
                      status: status,
                      type: widget.type,
                    );
                  }
                } catch (e) {
                  Get.snackbar("Error", "Something went wrong: $e");
                } finally {
                  setState(() => _isLoading = false);
                }
              },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: _isLoading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
        ),
      ),
    );
  }
}



/* import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';

class ActionButtons extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final String type;
  final NewsArticlesController controller;

  const ActionButtons({
    super.key,
    required this.formKey,
    required this.type,
    required this.controller,
  });

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  bool _isLoading = false; // track loading state

  @override
  Widget build(BuildContext context) {
    final mode = widget.controller.pageMode.value;
    final currentItem = widget.controller.currentItem;
    final status = currentItem?['status'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (mode == PageMode.add) ...[
          _buildDraftButton(isEdit: false),
          const SizedBox(width: 20),
          _buildPublishOrUpdateButton(
            "Publish",
            AppConstants.publish,
            isEdit: false,
          ),
        ] else if (mode == PageMode.edit && status == AppConstants.draft) ...[
          _buildDraftButton(isEdit: true),
          const SizedBox(width: 20),
          _buildPublishOrUpdateButton(
            "Publish",
            AppConstants.publish,
            isEdit: true,
          ),
        ] else if (mode == PageMode.edit && status == AppConstants.publish) ...[
          _buildPublishOrUpdateButton(
            "Update",
            AppConstants.publish,
            isEdit: true,
          ),
        ],
      ],
    );
  }

  Widget _buildDraftButton({required bool isEdit}) {
    return Material(
      color: Colors.grey[400],
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: _isLoading
            ? null
            : () async {
                if (widget.formKey.currentState!.validate()) {
                  setState(() => _isLoading = true);
                  if (isEdit) {
                    await widget.controller.updateNewsArticle(
                      status: AppConstants.draft,
                      type: widget.type,
                    );
                  } else {
                    await widget.controller.addNewsArticle(
                      status: AppConstants.draft,
                      type: widget.type,
                    );
                  }
                  setState(() => _isLoading = false);
                } else {
                  Get.snackbar(
                    "Validation Failed",
                    "Please fix errors before continuing",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
              },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: _isLoading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text(
                  "Save Draft",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
        ),
      ),
    );
  }

  Widget _buildPublishOrUpdateButton(
    String label,
    String status, {
    required bool isEdit,
  }) {
    return Material(
      color: AppColors.kPrimaryColor,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: _isLoading
            ? null
            : () async {
                if (widget.formKey.currentState!.validate()) {
                  setState(() => _isLoading = true);
                  if (isEdit) {
                    await widget.controller.updateNewsArticle(
                      status: status,
                      type: widget.type,
                    );
                  } else {
                    await widget.controller.addNewsArticle(
                      status: status,
                      type: widget.type,
                    );
                  }
                  setState(() => _isLoading = false);
                } else {
                  Get.snackbar(
                    "Validation Failed",
                    "Please fix errors before continuing",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
              },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: _isLoading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.upload, color: Colors.white),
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
}
 */