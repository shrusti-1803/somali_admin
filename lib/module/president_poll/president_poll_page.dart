import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/president_poll_model.dart';
import 'package:somali_web/module/president_poll/controller/president_poll_controller.dart';
import 'package:somali_web/module/president_poll/widget/add_president_poll.dart';
import 'package:somali_web/module/president_poll/widget/president_poll_details.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/shadow_widget.dart';
import '../../widgets/section_body.dart';

class PresidentPollPage extends GetView<PresidentPollController> {
  const PresidentPollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: const SizedBox(),
      desktopBody: Obx(
        () => controller.activePage.value == 1
            ? AddPresidentPoll()
            : controller.activePage.value == 2
            ? PresidentPollDetails()
            : _desktopBody(),
      ),
    );
  }

  Widget _mobileBody() {
    return Obx(
      () => controller.activePage.value == 1
          ? AddPresidentPoll()
          : controller.activePage.value == 2
          ? PresidentPollDetails()
          : controller.isPresidentPollLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: controller.presidentPollData.value != null
                  ? ListView.builder(
                      itemCount: 1,
                      itemBuilder: (context, index) {
                        var data = controller.presidentPollData.value;
                        return _pollItem(data, isMobile: true);
                      },
                    )
                  : const SizedBox(),
            ),
    );
  }

  Widget _desktopBody() {
    return SectionBody(
      title: "Presidential Poll",
      hintTitle: "Search here",
      onChange: (value) {},
      actionChild: Material(
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () {
            controller.activePage.value = 1;
          },
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Icon(Icons.add, color: Colors.blueGrey),
                SizedBox(width: 10),
                Text(
                  "Add President Poll",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      child: controller.isPresidentPollLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: controller.presidentPollData.value != null
                  ? GridView.builder(
                      itemCount: 1,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2,
                      ),
                      itemBuilder: (context, index) {
                        var data = controller.presidentPollData.value;
                        return _pollItem(data);
                      },
                    )
                  : const SizedBox(),
            ),
    );
  }

  Widget _pollItem(PresidentPollModel? data, {bool isMobile = false}) {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              Expanded(
                child: Text(
                  data?.title ?? "",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ),
              SizedBox(width: 8),
              (data?.isActive) ?? false
                  ? Text("Active", style: TextStyle(color: Colors.green))
                  : Text("In-Active", style: TextStyle(color: Colors.blueGrey)),
              SizedBox(width: 14),
              PopupMenuButton<String>(
                initialValue: null,
                onSelected: (item) {
                  if (item == "active_inactive") {
                    showActiveInactiveDialog(
                      isActive: (data?.isActive) ?? false,
                      id: data?.id ?? "",
                    );
                  } else if (item == "delete") {
                    showDeleteDialog(data?.id ?? "");
                  } else {
                    controller.selectedPollData.value = data;
                    controller.getVoteList();
                    controller.activePage.value = 2;
                  }
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: "active_inactive",
                    child: Text(
                      (data?.isActive) ?? false
                          ? 'Inactive Poll'
                          : 'Active Poll',
                    ),
                  ),
                  const PopupMenuItem<String>(
                    value: "delete",
                    child: Text('Delete Poll'),
                  ),
                  const PopupMenuItem<String>(
                    value: "details",
                    child: Text('View Details'),
                  ),
                ],
              ),
            ],
          ),
          Text(
            "Total Votes: ${data?.totalVotes ?? 0}",
            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
          ),
          SizedBox(height: isMobile ? 30 : 10),
          isMobile
              ? SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: _candidateList(data),
                )
              : Expanded(child: _candidateList(data)),
        ],
      ),
    );
  }

  Widget _candidateList(PresidentPollModel? data) {
    return Row(
      children: List.generate(data?.candidates.length ?? 0, (index) {
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Material(
            color: Colors.grey.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(40),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: CustomImage(
                  path: data?.candidates[index].image ?? "",
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  void showDeleteDialog(String id) {
    Utils.showCustomDialog(
      alignment: Alignment.center,
      child: SizedBox(
        width: 340,
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Delete", style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 20),
                Text(
                  "Are you sure you want to delete this Poll?",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Delete",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showActiveInactiveDialog({required bool isActive, required String id}) {
    Utils.showCustomDialog(
      alignment: Alignment.center,
      child: SizedBox(
        width: 340,
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Poll Activity",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 20),
                Text(
                  "Are you sure you want to ${isActive ? "In-Active" : "active"} this Poll?",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        "No",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        controller.activeInactivePoll(id, !isActive);
                      },
                      child: Text(
                        "Yes",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
