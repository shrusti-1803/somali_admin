import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/module/news_articles/controller/news_articles_controller.dart';

class FileUploadWidget extends GetView<NewsArticlesController> {
  const FileUploadWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Add Media",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () {
            if (controller.pageMode.value == PageMode.view) {
              return;
            }
            controller.pickFile();
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: _buildPreview(),
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  Widget _buildPreview() {
    return Obx(() {
      if (controller.isFileUploading.value) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 80),
          child: Center(child: CircularProgressIndicator()),
        );
      }

      final fileBytes = controller.fileBytes.value;
      final mediaUrl = controller.newsMediaUrl.value;

      if (fileBytes == null && mediaUrl.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 80),
          child: Icon(Icons.upload_file, color: Colors.grey, size: 50),
        );
      }

      // Clean URL for extension detection
      final cleanUrl = mediaUrl.split('?').first;
      final extension = cleanUrl.split('.').last.toLowerCase();

      if (["jpg", "jpeg", "png", "gif"].contains(extension)) {
        // Show local preview if available, else from network
        if (fileBytes != null) {
          return Image.memory(fileBytes, fit: BoxFit.cover);
        } else {
          return Image.network(mediaUrl, fit: BoxFit.cover);
        }
      } else if (extension == "mp4" || extension == "mov") {
        return const Icon(Icons.videocam, size: 50, color: Colors.blue);
      } else if (extension == "pdf") {
        return const Icon(Icons.picture_as_pdf, size: 50, color: Colors.red);
      } else if (extension == "docx" || extension == "doc") {
        return const Icon(Icons.description, size: 50, color: Colors.green);
      } else {
        return const Icon(
          Icons.insert_drive_file,
          size: 50,
          color: Colors.grey,
        );
      }
    });
  }
}
