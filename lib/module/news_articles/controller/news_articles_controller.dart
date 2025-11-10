import 'dart:developer';
import 'package:excel/excel.dart' as ex;
import 'package:somali_web/core/app_images.dart';
import 'package:somali_web/core/utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/constants.dart';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:somali_web/core/enum.dart';

class NewsArticlesController extends GetxController {
  final ScrollController scrollNewsController = ScrollController(); // ✅
  final ScrollController scrollArticlesController = ScrollController(); // ✅
  TextEditingController tagsController = TextEditingController();
  TextEditingController regionController = TextEditingController();

  void scrollToTop() {
    if (scrollNewsController.hasClients) {
      scrollNewsController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    }
    if (scrollArticlesController.hasClients) {
      scrollArticlesController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    }
  }

  var activePage = 0.obs;

  var selectedTab = 0.obs; // 0 = news, 1 = articles

  TextEditingController newsHeadController = TextEditingController();
  TextEditingController newsDescController = TextEditingController();
  TextEditingController newsContentController = TextEditingController();

  Rx<String> newsMediaUrl = ''.obs;

  RxBool sendNotification = false.obs;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // 🔑 Reactive list of categories
  RxList<Map<String, dynamic>> categories = <Map<String, dynamic>>[].obs;
  Rxn<Map<String, dynamic>> selectedCategory = Rxn<Map<String, dynamic>>();
  final TextEditingController categoryController = TextEditingController();

  // 🔹 Add this near categories declaration
  RxList<Map<String, dynamic>> fmsList = <Map<String, dynamic>>[].obs;
  RxList<String> selectedRegions = <String>[].obs; // multiple selection

  @override
  void onClose() {
    fmsList.clear();
    selectedRegions.clear();
    newsHeadController.dispose();
    newsDescController.dispose();
    newsContentController.dispose();
    tagsController.dispose();
    regionController.dispose();
    categoryController.dispose();
    super.onClose();
  }

  // 🔹 Fetch FMS (Federal Member States)
  Future<void> fetchFms() async {
    try {
      final snapshot = await firestore
          .collection("Region")
          .orderBy("name")
          .get();

      fmsList.assignAll(
        snapshot.docs.map((doc) {
          return {"name": doc["name"]};
        }).toList(),
      );
    } catch (e, st) {
      Get.snackbar("Error", "Failed to fetch FMS list");
      log("Error fetching FMS: $e\n$st");
    }
  }

  Future<void> fetchCategories({bool autoSelectFirst = true}) async {
    try {
      log("Fetching categories from Firestore...");
      final snapshot = await firestore
          .collection("categories")
          .orderBy("createdAt", descending: true)
          .get();

      categories.assignAll(
        snapshot.docs.map((doc) {
          return {
            "id": doc.id,
            "name": doc["name"],
            "createdAt": (doc["createdAt"] as Timestamp).toDate(),
          };
        }).toList(),
      );

      // ✅ Only auto-select the first category in Add mode
      if (autoSelectFirst && categories.isNotEmpty) {
        selectedCategory.value = categories.first;
      }

      log("Categories fetched successfully: ${categories.length}");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to fetch categories");
      log("Error fetching categories: $e\n$st");
    }
  }

  /* 
  // 🔹 Fetch Categories
  Future<void> fetchCategories() async {
    try {
      log("Fetching categories from Firestore...");
      final snapshot = await firestore
          .collection("categories")
          .orderBy("createdAt", descending: true)
          .get();

      categories.assignAll(
        snapshot.docs.map((doc) {
          return {
            "id": doc.id,
            "name": doc["name"],
            "createdAt": (doc["createdAt"] as Timestamp).toDate(),
          };
        }).toList(),
      );
      // ✅ Auto-select first category if available
      if (categories.isNotEmpty) {
        selectedCategory.value = categories.first;
      }
      log("Categories fetched successfully: ${categories.length}");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to fetch categories");
      log("Error fetching categories: $e\n$st");
    }
  }
 */
  // 🔹 Add Category
  Future<void> addCategory(String name) async {
    try {
      log("Trying to add category: $name");

      // Check duplicate in local
      if (categories.any(
        (c) => c["name"].toString().toLowerCase() == name.toLowerCase(),
      )) {
        Get.snackbar("Error", "Category already exists");
        return;
      }

      final docRef = await firestore.collection("categories").add({
        "name": name,
        "createdAt": DateTime.now(),
      });

      categories.insert(0, {
        "id": docRef.id,
        "name": name,
        "createdAt": DateTime.now(),
      });

      Get.snackbar("Success", "Category added");
      log("Category added with id: ${docRef.id}");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to add category");
      log("Error adding category: $e\n$st");
    }
  }

  // 🔹 Update Category
  Future<void> updateCategory(int index, String name) async {
    try {
      final cat = categories[index];
      log("Trying to update category ${cat["id"]} to name: $name");

      if (categories.any(
        (c) =>
            c["name"].toString().toLowerCase() == name.toLowerCase() &&
            categories.indexOf(c) != index,
      )) {
        Get.snackbar("Error", "Category already exists");
        return;
      }

      await firestore.collection("categories").doc(cat["id"]).update({
        "name": name,
      });

      categories[index] = {...cat, "name": name};

      Get.snackbar("Success", "Category updated");
      log("Category ${cat["id"]} updated successfully");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to update category");
      log("Error updating category: $e\n$st");
    }
  }

  // 🔹 Delete Category
  Future<void> deleteCategory(int index) async {
    try {
      final cat = categories[index];
      log("Trying to delete category ${cat["id"]}");

      await firestore.collection("categories").doc(cat["id"]).delete();
      categories.removeAt(index);

      Get.snackbar("Success", "Category deleted");
      log("Category ${cat["id"]} deleted successfully");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to delete category");
      log("Error deleting category: $e\n$st");
    }
  }

  void showCategoryDialog(BuildContext context, {int? index}) {
    final isEditing = index != null;
    if (isEditing) {
      categoryController.text = categories[index]["name"];
    } else {
      categoryController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isEditing ? "Edit Category" : "Add Category"),
        content: TextField(
          controller: categoryController,
          decoration: const InputDecoration(hintText: "Enter category name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final name = categoryController.text.trim();
              if (name.isEmpty) {
                Get.snackbar("Error", "Category name cannot be empty");
                return;
              }

              if (isEditing) {
                updateCategory(index, name);
              } else {
                addCategory(name);
              }

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  final Rx<Uint8List?> fileBytes = Rx<Uint8List?>(null);
  final RxString fileName = "".obs;
  final RxString fileType = "".obs;
  final RxBool isFileUploading = false.obs;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4', 'pdf', 'docx'],
    );

    if (result != null && result.files.single.bytes != null) {
      fileBytes.value = result.files.single.bytes;
      fileName.value = result.files.single.name;
      fileType.value = result.files.single.extension ?? "unknown";

      await uploadFile(fileBytes.value!, fileName.value);
    }
  }

  Future<void> uploadFile(Uint8List fileBytes, String fileName) async {
    try {
      isFileUploading.value = true; // 🔹 start loading

      final storageRef = FirebaseStorage.instance.ref().child(
        'news_files/$fileName',
      );
      await storageRef.putData(fileBytes);

      final url = await storageRef.getDownloadURL();
      newsMediaUrl.value = url;
    } catch (e) {
      Get.snackbar(
        "Error",
        "Upload failed: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withValues(alpha: 0.8),
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
        borderRadius: 8,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isFileUploading.value = false; // 🔹 stop loading
    }
  }

  Future<void> addNewsArticle({
    required String status,
    required String type,
  }) async {
    if (newsMediaUrl.value.isEmpty) {
      newsMediaUrl.value = AppImages.defaultNews;
      // Get.snackbar("Error", "Please upload a file before saving");
      // return;
    }

    if (selectedCategory.value == null) {
      Get.snackbar("Error", "Please select a category");
      return;
    }

    final docRef = firestore.collection("News and Articles").doc();
    final newsArticleId = docRef.id;

    await docRef.set({
      "id": newsArticleId,
      "heading": newsHeadController.text.trim(),
      "description": newsDescController.text.trim(),
      "content": newsContentController.text.trim(),

      /* "heading": type == AppConstants.news
          ? newsHeadController.text.trim()
          : artcileHeadController.text.trim(),
      "description": type == AppConstants.news
          ? newsDescController.text.trim()
          : artcileDescController.text.trim(),
      "content": type == AppConstants.news
          ? newsContentController.text.trim()
          : artcileContentController.text.trim(), */
      "categoryId": selectedCategory.value!["id"],
      "categoryName": selectedCategory.value!["name"],
      "mediaUrl": newsMediaUrl.value,
      "sendNotification": sendNotification.value,
      "createdAt": DateTime.now(),
      "status": status, // ✅ Published or Unpublished
      "type": type,
      "tags": tagsController.text.trim(),
      "region": regionController.text.trim(),
    });

    if (status == AppConstants.published && sendNotification.value) {
      await sendNewsArticleNotification(
        heading: newsHeadController.text.trim(),
        description: newsDescController.text.trim(),
        category: selectedCategory.value!["name"],
        id: newsArticleId,
        type: type,
      );
    }

    clearFunction();
    await fetchNewsAndArticles();
    Get.snackbar("Success", getSuccessMessage(status, type));
  }

  /* 
  Future<void> addNewsArticle({
    required String status,
    required String type,
  }) async {
    log("newsMediaUrl: ${newsMediaUrl.value}");
    if (newsMediaUrl.value.isEmpty) {
      Get.snackbar("Error", "Please upload a file before publishing");
      log("Media upload missing, article not saved.");
      return;
    }
    final successMsg = getSuccessMessage(status, type);
    final errorMsg = getErrorMessage(status, type);

    try {
      if (selectedCategory.value == null) {
        Get.snackbar("Error", "Please select a category");
        return;
      }

      log("Adding news in category: ${selectedCategory.value!["name"]}");

      final heading = type == AppConstants.news
          ? newsHeadController.text.trim()
          : artcileHeadController.text.trim();
      final description = type == AppConstants.news
          ? newsDescController.text.trim()
          : artcileDescController.text.trim();
      final content = type == AppConstants.news
          ? newsContentController.text.trim()
          : artcileContentController.text.trim();

      final mediaUrl = newsMediaUrl.value.isNotEmpty
          ? newsMediaUrl.value
          : null;

      // 🔹 Create doc with ID
      final docRef = firestore.collection("News and Articles").doc();
      final newsArticleId = docRef.id;

      await docRef.set({
        "id": newsArticleId,
        "heading": heading,
        "description": description,
        "content": content,
        "categoryId": selectedCategory.value!["id"],
        "categoryName": selectedCategory.value!["name"],
        "mediaUrl": mediaUrl,
        "sendNotification": sendNotification.value,
        "createdAt": DateTime.now(),
        "status": status,
        "type": type,
      });

      // 🔹 Trigger notification if enabled
      if (sendNotification.value == true && status == AppConstants.publish) {
        await sendNewsArticleNotification(
          heading: heading,
          description: description,
          category: selectedCategory.value!["name"],
          id: newsArticleId,
          type: type,
        );
      }

      clearFunction();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollToTop();
      });
      Get.snackbar("Success", successMsg);
    } catch (e, st) {
      Get.snackbar("Error", errorMsg);
      log("Error publishing news: $e\n$st");
    }
  }
 */

  Future<void> unpublishNewsArticle(String docId, String type) async {
    try {
      await firestore.collection("News and Articles").doc(docId).update({
        "status": AppConstants.unpublished,
        "updatedAt": DateTime.now(),
      });

      // Update locally
      if (type == AppConstants.news) {
        final idx = newsList.indexWhere((item) => item["id"] == docId);
        if (idx != -1) newsList[idx]["status"] = AppConstants.unpublished;
      } /*  else {
        final idx = articleList.indexWhere((item) => item["id"] == docId);
        if (idx != -1) articleList[idx]["status"] = AppConstants.unpublished;
      } */

      Get.snackbar("Success", "Item unpublished successfully.");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to unpublish. Please try again.");
      log("Error unpublishing document: $e\n$st");
    }
  }

  /*  Future<void> deleteNewsArticle(String docId, String type) async {
    try {
      await firestore.collection("News and Articles").doc(docId).delete();

      // Remove locally too
      if (type == AppConstants.news) {
        newsList.removeWhere((item) => item["id"] == docId);
      } else {
        articleList.removeWhere((item) => item["id"] == docId);
      }

      Get.snackbar(
        "Deleted",
        type == AppConstants.news
            ? "News deleted successfully."
            : "Article deleted successfully.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e, st) {
      Get.snackbar(
        "Error",
        "Failed to delete. Please try again.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      log("Error deleting document: $e\n$st");
    }
  }
 */
  Future<void> sendNewsArticleNotification({
    required String heading,
    required String description,
    required String category,
    required String id,
    required String type,
  }) async {
    try {
      final result = await FirebaseFunctions.instance
          .httpsCallable("sendNewsNotification")
          .call({
            "title": "$category • $heading",
            "body": description,
            "data": {
              "screen": type == AppConstants.news ? "news" : "article",
              "id": id,
              "category": category,
            },
          });

      log("Notification sent: ${result.data}");
    } on FirebaseFunctionsException catch (e) {
      log("Functions Exception: code=${e.code}, message=${e.message}");
    } catch (e) {
      log("Other error: $e");
    }
  }

  String getSuccessMessage(
    String status,
    String type, {
    bool isUpdate = false,
  }) {
    if (status == AppConstants.published) {
      return isUpdate
          ? "$type updated and published successfully."
          : "$type published successfully.";
    } else if (status == AppConstants.unpublished) {
      return isUpdate
          ? "$type updated and saved as draft."
          : "$type saved as draft.";
    }
    return "Action completed successfully.";
  }

  String getErrorMessage(String status, String type, {bool isUpdate = false}) {
    if (status == AppConstants.published) {
      return isUpdate
          ? "Failed to update and publish $type. Please try again."
          : "Failed to publish $type. Please try again.";
    } else if (status == AppConstants.unpublished) {
      return isUpdate
          ? "Failed to update $type. Please try again."
          : "Failed to save $type as draft. Please try again.";
    }
    return "Something went wrong. Please try again.";
  }

  void clearFunction() {
    newsHeadController.clear();
    newsDescController.clear();
    newsContentController.clear();
    tagsController.clear();
    regionController.clear();
    // artcileHeadController.clear();
    // artcileDescController.clear();
    // artcileContentController.clear();
    selectedCategory.value = categories.first;
    newsMediaUrl.value = "";
    fileBytes.value = null;
    fileName.value = "";
    fileType.value = "";
    sendNotification.value = false;
  }

  final RxList<Map<String, dynamic>> newsList = <Map<String, dynamic>>[].obs;
  // final RxList<Map<String, dynamic>> articleList = <Map<String, dynamic>>[].obs;

  final RxBool isNewsArtcileLoading = false.obs;

  Future<void> fetchNewsAndArticles() async {
    try {
      isNewsArtcileLoading.value = true;
      final snapshot = await firestore
          .collection("News and Articles")
          .orderBy("createdAt", descending: true)
          .get();

      final allData = snapshot.docs.map((doc) {
        return {"id": doc.id, ...doc.data()};
      }).toList();

      // Separate into News & Articles
      newsList.value = allData
          .where((item) => item["type"] == AppConstants.news)
          .toList();
      draftCount.value = allData
          .where((item) => item["status"] == AppConstants.unpublished)
          .length;

      // articleList.value = allData
      //     .where((item) => item["type"] == AppConstants.article)
      //     .toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch data: $e");
    } finally {
      isNewsArtcileLoading.value = false;
    }
  }

  Rx<PageMode> pageMode = PageMode.add.obs;
  RxString pageTitle = "Add News".obs;

  Map<String, dynamic>? currentItem; // hold clicked news/article

  Future<void> setMode(
    PageMode mode,
    String type, [
    Map<String, dynamic>? item,
  ]) async {
    pageMode.value = mode;
    currentItem = item;

    if (mode == PageMode.add) {
      pageTitle.value = type == AppConstants.news ? "Add News" : "Add Article";
      clearFunction();

      await fetchFms();
    } else if (mode == PageMode.edit) {
      pageTitle.value = type == AppConstants.news
          ? "Edit News"
          : "Edit Article";
      if (item != null) fillForm(item, type);
    } else if (mode == PageMode.view) {
      pageTitle.value = type == AppConstants.news
          ? "View News"
          : "View Article";
      if (item != null) fillForm(item, type);
    }
  }

  Future<void> fillForm(Map<String, dynamic> item, String type) async {
    final catName = item["categoryName"] ?? "";
    log("Editing news with categoryName: $catName");

    // 👇 Fetch categories but don’t auto-select
    await fetchCategories(autoSelectFirst: false);

    // 👇 Wait for categories to be populated, then set selectedCategory
    if (categories.isNotEmpty) {
      final match = categories.firstWhereOrNull(
        (c) =>
            c["name"].toString().trim().toLowerCase() ==
            catName.trim().toLowerCase(),
      );

      if (match != null) {
        log(
          "Categories available: ${categories.map((e) => e["name"]).toList()}",
        );

        selectedCategory.value = match;
        log("Matched category: ${match["name"]}");
      } else {
        log("⚠️ Category '$catName' not found in fetched categories");
        selectedCategory.value = categories.first; // fallback
      }
    } else {
      log("⚠️ No categories fetched before setting selectedCategory");
    }
    if (type == AppConstants.news) {
      newsHeadController.text = item["heading"] ?? "";
      newsDescController.text = item["description"] ?? "";
      newsContentController.text = item["content"] ?? "";
      tagsController.text = item["tags"] ?? "";
      regionController.text = item["region"] ?? "";

      final regionString = item["region"] ?? "";
      selectedRegions.assignAll(
        regionString.split(",").map((e) => e.trim()).toList(),
      );
    }

    sendNotification.value = item["sendNotification"] ?? false;
    newsMediaUrl.value = item["mediaUrl"] ?? "";
  }

  /*  Future<void> fillForm(Map<String, dynamic> item, String type) async {
    if (type == AppConstants.news) {
      newsHeadController.text = item["heading"] ?? "";
      newsDescController.text = item["description"] ?? "";
      newsContentController.text = item["content"] ?? "";
      tagsController.text = item["tags"] ?? "";
      regionController.text = item["region"] ?? "";
      final regionString = item["region"] ?? "";
      regionController.text = regionString;
      selectedRegions.assignAll(
        regionString.split(",").map((e) => e.trim()).toList(),
      );
    }
    final catName = item["categoryName"];
    await fetchCategories();
    for (int i = 0; i < categories.length; i++) {
      if (categories[i]["name"] == catName) {
        selectedCategory.value = categories[i];
        break;
      }
    }

    //this catefgory stuff is not wokring, it is being selected as Defence ministry by default
    sendNotification.value = item["sendNotification"] ?? false;
    newsMediaUrl.value = item["mediaUrl"] ?? "";
  } */

  // ✅ Update News/Article
  Future<void> updateNewsArticle({
    required String status,
    required String type,
  }) async {
    if (currentItem == null || currentItem!["id"] == null) {
      Get.snackbar("Error", "No item selected to update");
      return;
    }

    final docId = currentItem!["id"];
    final successMsg = getSuccessMessage(status, type, isUpdate: true);
    final errorMsg = getErrorMessage(status, type, isUpdate: true);

    try {
      // 🔹 Prepare data

      final heading = newsHeadController.text.trim();
      final description = newsDescController.text.trim();
      final content = newsContentController.text.trim();

      /*  final heading = type == AppConstants.news
          ? newsHeadController.text.trim()
          : artcileHeadController.text.trim();
      final description = type == AppConstants.news
          ? newsDescController.text.trim()
          : artcileDescController.text.trim();
      final content = type == AppConstants.news
          ? newsContentController.text.trim()
          : artcileContentController.text.trim();
 */
      final mediaUrl = newsMediaUrl.value.isNotEmpty
          ? newsMediaUrl.value
          : AppImages.defaultNews;

      // 🔹 Update Firestore doc
      await firestore.collection("News and Articles").doc(docId).update({
        "heading": heading,
        "description": description,
        "content": content,
        "categoryId": selectedCategory.value!["id"],
        "categoryName": selectedCategory.value!["name"],
        "mediaUrl": mediaUrl,
        "sendNotification": sendNotification.value,
        "status": status,
        "updatedAt": DateTime.now(),
        "tags": tagsController.text.trim(),
        "region": regionController.text.trim(),
      });

      // 🔹 Trigger notification if enabled
      if (sendNotification.value == true && status == AppConstants.published) {
        await sendNewsArticleNotification(
          heading: heading,
          description: description,
          category: selectedCategory.value!["name"],
          id: docId,
          type: type,
        );
      }

      clearFunction();

      Get.snackbar("Success", successMsg);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollToTop();
      });

      await fetchNewsAndArticles(); // refresh list
    } catch (e, st) {
      Get.snackbar("Error", errorMsg);
      log("Error updating news: $e\n$st");
    }
  }

  Future<void> pickAndUploadExcelFile({bool isPublishDirectly = true}) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls'],
      );

      if (result == null || result.files.isEmpty) {
        Get.snackbar("Error", "No file selected");
        return;
      }

      Uint8List? fileBytes = result.files.first.bytes;
      if (fileBytes == null) {
        Get.snackbar("Error", "Invalid file selected");
        return;
      }

      var excel = ex.Excel.decodeBytes(fileBytes);
      List<Map<String, dynamic>> newsListToUpload = [];

      for (var sheetName in excel.tables.keys) {
        var rows = excel.tables[sheetName]!.rows;

        for (var i = 1; i < rows.length; i++) {
          var row = rows[i];
          if (row.isEmpty || row.first?.value == null) continue;

          // Correct mapping based on your sheet
          String heading = row[0]?.value?.toString().trim() ?? "";
          String content = row.length > 1
              ? row[1]?.value?.toString().trim() ?? ""
              : "";
          // String date = row.length > 2
          //     ? row[2]?.value?.toString().trim() ?? ""
          //     : "";
          String categoryName = row.length > 3
              ? row[3]?.value?.toString().trim() ?? ""
              : "";
          String tags = row.length > 4
              ? row[4]?.value?.toString().trim() ?? ""
              : "";
          String region = row.length > 5
              ? row[5]?.value?.toString().trim() ?? ""
              : "";
          String mediaUrl = row.length > 6
              ? row[6]?.value?.toString().trim() ?? ""
              : "";

          // 🧠 Smart fixes:
          // Skip empty rows
          if (heading.isEmpty && content.isEmpty) continue;

          // Fix if heading is missing but first line looks like a title
          if (heading.isEmpty && content.isNotEmpty && content.length < 150) {
            heading = content.split('.').first;
          }

          // If date accidentally appears in content
          if (RegExp(r'^\d{4}-\d{2}-\d{2}').hasMatch(content)) {
            content = "";
          }

          // ✅ Auto-generate description if missing
          String description = "";
          if (content.isNotEmpty) {
            // Take first sentence of content as description if description column missing
            final sentences = content.split(RegExp(r'(?<=[.!?])\s+'));
            if (sentences.isNotEmpty) {
              description = sentences.first.trim();
            }
          }

          // Fetch or create category
          await fetchCategories();
          var category = categories.firstWhereOrNull(
            (c) =>
                c["name"].toString().toLowerCase() ==
                categoryName.toLowerCase(),
          );

          if (category == null) {
            final docRef = await firestore.collection("categories").add({
              "name": categoryName.isEmpty ? "General" : categoryName,
              "createdAt": DateTime.now(),
            });
            category = {
              "id": docRef.id,
              "name": categoryName.isEmpty ? "General" : categoryName,
            };
          }

          // Final data map
          newsListToUpload.add({
            "heading": heading,
            "description": description,
            "content": content,
            "categoryId": category["id"],
            "categoryName": category["name"],
            "tags": tags,
            "region": region,
            "mediaUrl": mediaUrl,
            "status": isPublishDirectly
                ? AppConstants.published
                : AppConstants.unpublished,
            "sendNotification":
                isPublishDirectly, // Only send if published directly
            "createdAt": DateTime.now(),
            "type": AppConstants.news,
          });
        }
      }

      if (newsListToUpload.isEmpty) {
        Get.snackbar("Error", "No valid news rows found in Excel");
        return;
      }

      Utils.showCustomLoader();

      // 🔹 Batch write
      final batch = firestore.batch();
      for (var data in newsListToUpload) {
        final docRef = firestore.collection("News and Articles").doc();
        batch.set(docRef, {"id": docRef.id, ...data});
      }

      await batch.commit();
      Utils.dismissLoadingDialog();

      Get.snackbar(
        "Success",
        "Batch uploaded ${newsListToUpload.length} news items successfully",
      );

      await fetchNewsAndArticles();
    } catch (e, st) {
      Utils.dismissLoadingDialog();
      Get.snackbar("Error", "Failed to upload Excel file");
      debugPrint("Error reading file: $e\n$st");
    }
  }

  RxInt draftCount = 0.obs;

  Future<void> approveAllDrafts() async {
    try {
      Utils.showCustomLoader();

      // Fetch all unpublished news & articles
      final draftsSnapshot = await firestore
          .collection("News and Articles")
          .where("status", isEqualTo: AppConstants.unpublished)
          .get();

      if (draftsSnapshot.docs.isEmpty) {
        Utils.dismissLoadingDialog();
        Get.snackbar("No Drafts", "There are no unpublished items to approve.");
        return;
      }

      final batch = firestore.batch();

      for (var doc in draftsSnapshot.docs) {
        batch.update(doc.reference, {
          "status": AppConstants.published,
          "updatedAt": DateTime.now(),
        });
      }

      await batch.commit();

      Utils.dismissLoadingDialog();
      Get.snackbar(
        "Success",
        "All ${draftsSnapshot.docs.length} drafts approved and published.",
      );

      await fetchNewsAndArticles(); // refresh UI
    } catch (e, st) {
      Utils.dismissLoadingDialog();
      Get.snackbar("Error", "Failed to approve drafts: $e");
      debugPrint("Error approving drafts: $e\n$st");
    }
  }
}
