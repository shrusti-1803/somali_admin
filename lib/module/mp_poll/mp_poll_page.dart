import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/mp_poll_model.dart';
import 'package:somali_web/module/mp_poll/controller/mp_poll_controller.dart';
import 'package:somali_web/module/mp_poll/widget/add_mp_poll.dart';
import 'package:somali_web/module/mp_poll/widget/mp_poll_details.dart';
import 'package:somali_web/widgets/header_widget.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import '../../core/utils.dart';
import '../../widgets/custom_image.dart';
import '../../widgets/section_body.dart';
import '../../widgets/shadow_widget.dart';

class MpPollPage extends GetView<MpPollController> {
  const MpPollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.activePage.value == 1
          ? AddMPPoll()
          : controller.activePage.value == 2
          ? MpPollDetails()
          : ResponsiveLayout(
              mobileBody: _mobileBody(),
              tabletBody: const SizedBox(),
              desktopBody: _desktopBody(),
            ),
    );
  }

  Widget _mobileBody() {
    return Column(
      children: <Widget>[
        SizedBox(height: 10),
        HeaderWidget(title: "Mp Poll", hintTitle: "", onChange: (v) {}),
        SizedBox(height: 10),
        Expanded(
          child: controller.isMpPollLoading.value
              ? const Center(child: CircularProgressIndicator())
              : controller.mpPollData.isNotEmpty
              ? ListView.builder(
                  itemCount: controller.mpPollData.length,
                  itemBuilder: (context, index) {
                    var data = controller.mpPollData[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: pollCard(data, isMobile: true),
                    );
                  },
                )
              : const SizedBox(),
        ),
      ],
    );
  }

  Widget _desktopBody() {
    return SectionBody(
      title: "MP Poll",
      hintTitle: "Search here",
      actionChild: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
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
                      "Add MP Poll",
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
          const SizedBox(width: 20),
          IconButton(
            onPressed: () {
              controller.getMpPolls();
            },
            icon: Icon(Icons.refresh, color: Colors.white),
          ),
        ],
      ),
      onChange: (value) {},
      child: controller.isMpPollLoading.value
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: controller.mpPollData.isNotEmpty
                  ? GridView.builder(
                      itemCount: controller.mpPollData.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2,
                      ),
                      itemBuilder: (context, index) {
                        var data = controller.mpPollData[index];
                        return pollCard(data);
                      },
                    )
                  : const SizedBox(),
            ),
    );
  }

  Widget pollCard(MpPollModel data, {bool isMobile = false}) {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              Expanded(
                child: Text(
                  data.hopNo,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ),
              SizedBox(width: 8),
              data.isActive
                  ? Text("Active", style: TextStyle(color: Colors.green))
                  : Text("In-Active", style: TextStyle(color: Colors.blueGrey)),
              SizedBox(width: 14),
              PopupMenuButton<String>(
                initialValue: null,
                onSelected: (item) {
                  if (item == "active_inactive") {
                    showActiveInactiveDialog(
                      isActive: data.isActive,
                      id: data.id,
                    );
                  } else if (item == "delete") {
                    showDeleteDialog(data.id);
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
                      data.isActive ? 'Inactive Poll' : 'Active Poll',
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
            "Total Votes: ${data.totalVotes}",
            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
          ),
          SizedBox(height: isMobile ? 30 : 10),
          isMobile
              ? SingleChildScrollView(child: _candidateList(data))
              : Expanded(child: _candidateList(data)),
        ],
      ),
    );
  }

  Row _candidateList(MpPollModel data) {
    return Row(
      children: List.generate(data.candidates.length, (index) {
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
                  path: data.candidates[index].image,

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
