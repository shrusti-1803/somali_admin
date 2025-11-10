import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'controller/comments_controller.dart';

class CommentsReviewPage extends StatefulWidget {
  const CommentsReviewPage({super.key});

  @override
  State<CommentsReviewPage> createState() => _CommentsReviewPageState();
}

class _CommentsReviewPageState extends State<CommentsReviewPage> {
  final CommentsController controller = Get.put(CommentsController());

  @override
  void initState() {
    super.initState();
    controller.fetchFlaggedComments();
  }

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Flagged Comments",
      hintTitle: "Search comments",
      onChange: (value) {
        // optional: implement search later
      },
      actionChild: IconButton(
        onPressed: () => controller.fetchFlaggedComments(),
        icon: const Icon(Icons.refresh, color: Colors.white),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.flaggedComments.isEmpty) {
            return const Center(child: Text("No flagged comments"));
          }

          return ListView.builder(
            itemCount: controller.flaggedComments.length,
            itemBuilder: (context, index) {
              final item = controller.flaggedComments[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage:
                        item["user_image"] != null &&
                            item["user_image"].toString().isNotEmpty
                        ? NetworkImage(item["user_image"])
                        : null,
                    child:
                        (item["user_image"] == null ||
                            item["user_image"].toString().isEmpty)
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  title: Text(
                    item["user_name"] ?? "Unknown User",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item["comment"] ?? ""),
                      const SizedBox(height: 4),
                      Text(
                        "Status: ${item["status"]}",
                        style: TextStyle(
                          color: item["status"] == "rejected"
                              ? Colors.red
                              : item["status"] == "pending"
                              ? Colors.orange
                              : Colors.blue,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (item["moderation"]?["reason"] != null)
                        Text(
                          "Reason: ${item["moderation"]["reason"]}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () => controller.approveComment(item["ref"]),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => controller.rejectComment(item["ref"]),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
