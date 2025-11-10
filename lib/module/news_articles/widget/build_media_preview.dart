import 'package:flutter/material.dart';
import 'package:somali_web/core/app_images.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/widgets/custom_image.dart';

Widget buildMediaPreview(
  String? mediaUrl, {
  double? height,
  double? width,
  String? defaultImg,
}) {
  if (mediaUrl == null || mediaUrl.isEmpty) {
    return CustomImage(
      path: defaultImg ?? AppImages.surveyBg,
      height: getHeight(282),
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }

  // clean query params like ?alt=media&token=...
  final cleanUrl = mediaUrl.split('?').first;
  final extension = cleanUrl.split('.').last.toLowerCase();

  if (["jpg", "jpeg", "png", "gif"].contains(extension)) {
    return CustomImage(
      path: mediaUrl,
      height: getHeight(282),
      width: double.infinity,
      fit: BoxFit.cover,
    );
  } else if (extension == "mp4" || extension == "mov") {
    return Container(
      color: Colors.black12,
      height: getHeight(282),
      width: double.infinity,
      child: const Center(
        child: Icon(Icons.videocam, size: 50, color: Colors.blue),
      ),
    );
  } else if (extension == "mp3" || extension == "wav") {
    return Container(
      color: Colors.black12,
      height: getHeight(282),
      width: double.infinity,
      child: const Center(
        child: Icon(Icons.audiotrack, size: 50, color: Colors.green),
      ),
    );
  } else if (extension == "pdf") {
    return Container(
      color: Colors.black12,
      height: getHeight(282),
      width: double.infinity,
      child: const Center(
        child: Icon(Icons.picture_as_pdf, size: 50, color: Colors.red),
      ),
    );
  } else if (extension == "docx" || extension == "doc") {
    return Container(
      color: Colors.black12,
      height: getHeight(282),
      width: double.infinity,
      child: const Center(
        child: Icon(Icons.description, size: 50, color: Colors.orange),
      ),
    );
  } else {
    return CustomImage(
      path: AppImages.surveyBg,
      height: getHeight(282),
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
