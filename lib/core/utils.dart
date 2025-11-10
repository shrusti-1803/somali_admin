import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:somali_web/bindings/global_controller.dart';
import 'package:somali_web/core/constants.dart';
import 'package:somali_web/core/enum.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'app_sizes.dart';

class Utils {
  static showCustomDialog({
    required Widget child,
    Alignment? alignment,
    bool? isDissmissable,
    Offset? offset,
    Color? barrierColor,
  }) {
    showGeneralDialog(
      context: Get.context!,
      barrierLabel: "Barrier",
      barrierDismissible: isDissmissable ?? true,
      barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, __, ___) {
        return Align(
          alignment: alignment ?? Alignment.bottomCenter,
          child: child,
        );
      },
      transitionBuilder: (_, anim, __, child) {
        Tween<Offset> tween;
        if (anim.status == AnimationStatus.reverse) {
          tween = Tween(begin: offset ?? const Offset(0, 1), end: Offset.zero);
        } else {
          tween = Tween(begin: offset ?? const Offset(0, 1), end: Offset.zero);
        }

        return SlideTransition(
          position: tween.animate(anim),
          child: FadeTransition(opacity: anim, child: child),
        );
      },
    );
  }

  static bool isLoadingDialogShowed = false;
  static void showSnackBar({
    String? title,
    required String message,
    Color? color,
    Color? bgColor,
    bool showButton = true,
  }) {
    Get.snackbar(
      title ?? "Warning",
      message,
      maxWidth: AppSizes.width * 0.2,
      backgroundColor: bgColor ?? Colors.red,
      colorText: color ?? Colors.white,
      snackPosition: SnackPosition.TOP,
      isDismissible: true,
      mainButton: showButton
          ? TextButton(
              onPressed: () {
                Get.closeCurrentSnackbar();
              },
              child: Text(
                "OK",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            )
          : null,
      duration: showButton ? Duration(days: 1) : Duration(seconds: 2),
    );
  }

  static void showSuccessSnackBar({required String message}) {
    Get.snackbar(
      "Success",
      message,
      maxWidth: AppSizes.width * 0.2,
      backgroundColor: Colors.orange,
      snackPosition: SnackPosition.TOP,
      isDismissible: true,
      duration: Duration(seconds: 2),
    );
  }

  static void showCustomLoader({
    Widget? loadingAnimation,
    Color? color,
    double? size,
  }) {
    isLoadingDialogShowed = true;
    showDialog(
      context: Get.context!,
      builder: (context) {
        return Center(
          child:
              loadingAnimation ??
              LoadingAnimationWidget.staggeredDotsWave(
                color: color ?? Colors.white,
                size: size ?? 30,
              ),
        );
      },
    );
  }

  static void dismissLoadingDialog() {
    if (isLoadingDialogShowed) {
      isLoadingDialogShowed = false;
      Get.back();
    }
  }

  static Future<Uint8List?> pickImageWeb() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true,
      );

      if (result != null) {
        return result.files.first.bytes;
      } else {
        return null;
      }
    } on Exception catch (e) {
      debugPrint("Error to pic image. Exception ${e.toString()}");
      return null;
    }
  }

  static Future<FilePickerResult?> pickFile() async {
    try {
      return await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx'],
        withData: true,
      );
    } on Exception catch (e) {
      debugPrint("Error to pic file. Exception ${e.toString()}");
      return null;
    }
  }

  static String toPascalCase(String input) {
    final words = input
        .toLowerCase()
        .replaceAll(RegExp(r'[_\s]+'), ' ')
        .trim()
        .split(' ')
        .where((word) => word.isNotEmpty)
        .toList();

    return words.map((w) => w[0].toUpperCase() + w.substring(1)).join();
  }

  static DateTime convertDateFromTimestamp(Timestamp date) {
    return DateTime.fromMillisecondsSinceEpoch(date.millisecondsSinceEpoch);
  }

  static Widget generateStatus(String status) {
    var convertedStatus = Utils.toPascalCase(status);

    return Material(
      color: status == "Approved"
          ? Colors.green
          : status == "Rejected"
          ? Colors.red
          : Colors.orange,
      borderRadius: BorderRadius.circular(5),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: Text(
          convertedStatus,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  static String getThisWeekDays() {
    DateTime now = DateTime.now();
    int daysSinceSunday = now.weekday % 7;
    DateTime startOfWeek = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(Duration(days: daysSinceSunday));

    return "${startOfWeek.day}";
  }

  static String formatNumber(int number) {
    if (number >= 1000000000) {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    } else if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }

  static String formatTimeAgo(DateTime dateTime) {
    return timeago.format(dateTime, locale: "en_short");
  }

  static bool isSuperAdmin() {
    final globalControllerr = Get.find<GlobalController>();
    return globalControllerr.userType.value == AppConstants.superAdmin;
  }

  static dynamic safeJsonDecode(String raw) {
    try {
      // Extract only JSON part if wrapped in text
      final start = raw.indexOf("[");
      final end = raw.lastIndexOf("]") + 1;
      return jsonDecode(raw.substring(start, end));
    } catch (e) {
      debugPrint("JSON decode failed: $e");
      return [];
    }
  }
 
}
