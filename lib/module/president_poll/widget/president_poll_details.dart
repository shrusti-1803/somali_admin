import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/module/president_poll/controller/president_poll_controller.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

class PresidentPollDetails extends GetView<PresidentPollController> {
  const PresidentPollDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: const SizedBox(),
      desktopBody: _desktopBody(),
    );
  }

  Widget _mobileBody() {
    return Obx(() {
      if (controller.selectedPollData.value != null) {
        var data = controller.selectedPollData.value;
        return Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                data?.title ?? "",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              SizedBox(height: 10),
              Text(
                "Total Votes : ${data?.totalVotes ?? 0}",
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: getHeight(250),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: data?.candidates.length,
                  itemBuilder: (context, index) {
                    var candidate = data?.candidates[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: getHeight(4),
                          horizontal: getWidth(10),
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Column(
                          children: <Widget>[
                            ShadowWidget(
                              spareRadius: 1,
                              blurRadius: 2,
                              padding: 4,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CustomImage(
                                  path: candidate?.image,
                                  height: getHeight(80),
                                  width: getHeight(80),
                                ),
                              ),
                            ),
                            SizedBox(height: getHeight(6)),
                            Text(
                              candidate?.name ?? "",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: getHeight(14),
                              ),
                            ),
                            SizedBox(height: getHeight(4)),
                            Text(
                              "Clan : ${candidate?.clan ?? ""}",
                              style: TextStyle(fontSize: getHeight(13)),
                            ),
                            SizedBox(height: getHeight(2)),
                            Text(
                              "Region : ${candidate?.region ?? ""}",
                              style: TextStyle(fontSize: getHeight(13)),
                            ),
                            SizedBox(height: getHeight(2)),
                            Text(
                              "Party : ${candidate?.party ?? ""}",
                              style: TextStyle(fontSize: getHeight(13)),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Total Achive Votes  : ${candidate?.votes ?? ""}",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.kPrimaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 20),
              Expanded(child: _voteList()),
            ],
          ),
        );
      }
      return SizedBox();
    });
  }

  Widget _desktopBody() {
    return SectionBody(
      leading: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: IconButton(
          onPressed: () {
            controller.activePage.value = 0;
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
      ),
      title: "Poll Details",
      hintTitle: "",
      onChange: (value) {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Obx(() {
          if (controller.selectedPollData.value != null) {
            var data = controller.selectedPollData.value;
            return Row(
              children: <Widget>[
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.grey.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          data?.title ?? "",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Total Votes : ${data?.totalVotes ?? 0}",
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 20),
                        Expanded(
                          child: ListView.builder(
                            itemCount: data?.candidates.length,
                            itemBuilder: (context, index) {
                              var candidate = data?.candidates[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Row(
                                  children: <Widget>[
                                    ShadowWidget(
                                      spareRadius: 1,
                                      blurRadius: 2,
                                      padding: 4,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: CustomImage(
                                          path: candidate?.image,
                                          height: getWidth(40),
                                          width: getWidth(40),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            candidate?.name ?? "",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Row(
                                            children: <Widget>[
                                              Text(
                                                "Clan :",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  candidate?.clan ?? "",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w300,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 4),
                                          Row(
                                            children: <Widget>[
                                              Text(
                                                "Region :",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  candidate?.region ?? "",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w300,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 4),
                                          Row(
                                            children: <Widget>[
                                              Text(
                                                "Party :",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  candidate?.party ?? "",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w300,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 10),
                                          Row(
                                            children: <Widget>[
                                              Text(
                                                "Total Achive Votes  : ",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color:
                                                      AppColors.kPrimaryColor,
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  "${candidate?.votes ?? 0}",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                                    color:
                                                        AppColors.kPrimaryColor,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(flex: 3, child: _voteList()),
              ],
            );
          }
          return const SizedBox();
        }),
      ),
    );
  }

  Widget _voteList() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              Expanded(
                child: Text(
                  "All Votes",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Icon(Icons.filter_alt_outlined),
            ],
          ),
          SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.withValues(alpha: 0.1)),
          SizedBox(height: 14),
          Expanded(
            child: Obx(
              () => controller.isVoteListLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: controller.voteList.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Column(
                            children: [
                              Row(
                                children: <Widget>[
                                  Expanded(flex: 2, child: Text("Voted To")),
                                  Expanded(child: Text("Clan")),
                                  Expanded(child: Text("Time")),
                                ],
                              ),
                              Divider(
                                color: Colors.grey.withValues(alpha: 0.15),
                              ),
                              SizedBox(height: 4),
                            ],
                          );
                        }
                        var item = controller.voteList[index - 1];
                        return Column(
                          children: [
                            Row(
                              children: <Widget>[
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    item.president?.name ?? "",

                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(child: Text(item.clan)),
                                Expanded(
                                  child: Text(
                                    DateFormat("dd MMM yyyy").format(item.time),
                                  ),
                                ),
                              ],
                            ),
                            Divider(color: Colors.grey.withValues(alpha: 0.1)),
                            SizedBox(height: 10),
                          ],
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
