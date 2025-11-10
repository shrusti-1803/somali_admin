import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/module/dashboard/controller/dashboard_controller.dart';
import 'package:somali_web/module/dashboard/widgets/active_user_charts.dart';
import 'package:somali_web/module/main_page/controller/main_controller.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/module/dashboard/widgets/rating_chart.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/section_body.dart';

import '../../widgets/shadow_widget.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: SizedBox(),
      desktopBody: SectionBody(
        title: "Dashboard",
        hintTitle: "Search here",
        onChange: (value) {},
        isProfileSectionAvailable: true,
        child: Obx(
          () => controller.isDataLoading.value
              ? Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomScrollView(
                    slivers: <Widget>[
                      ///add section
                      SliverToBoxAdapter(
                        child: Column(
                          children: [SizedBox(height: 6), _addSection()],
                        ),
                      ),

                      ///mp, president , alart
                      SliverToBoxAdapter(
                        child: Column(
                          children: <Widget>[
                            SizedBox(height: 20),
                            IntrinsicHeight(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    Expanded(flex: 3, child: _mpPart()),
                                    SizedBox(width: 20),
                                    Expanded(flex: 3, child: _presidentPart()),
                                    SizedBox(width: 20),
                                    Expanded(flex: 2, child: _reportSection()),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      ///rating and daily active user
                      SliverToBoxAdapter(
                        child: Column(
                          children: <Widget>[
                            SizedBox(height: 20),
                            IntrinsicHeight(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    Expanded(child: _ratingSection()),
                                    SizedBox(width: 20),
                                    Expanded(child: _activeUserSection()),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      ///top polls and most voted mp
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            SizedBox(height: 20),
                            IntrinsicHeight(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Row(
                                  children: <Widget>[
                                    Expanded(flex: 3, child: _topPolls()),
                                    SizedBox(width: 20),
                                    Expanded(flex: 3, child: _mostRatedMps()),
                                    SizedBox(width: 20),
                                    Expanded(flex: 2, child: SizedBox()),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _mpPart() {
    return _mpPresidentCard(
      title: "MPs",
      total: "${controller.totalMpCount.value}",
      list: ListView.builder(
        itemCount: controller.mpList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          var mp = controller.mpList[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.withValues(alpha: 0.4),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: CustomImage(path: mp.image, fit: BoxFit.cover),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _presidentPart() {
    return _mpPresidentCard(
      title: "Presidents",
      total: "${controller.presidentList.length}",
      isMp: false,
      list: ListView.builder(
        itemCount: controller.presidentList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          var president = controller.presidentList[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.withValues(alpha: 0.4),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: CustomImage(path: president.image, fit: BoxFit.cover),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _reportSection() {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "Alerts",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          SizedBox(height: 20),
          Row(
            children: <Widget>[
              Icon(Icons.warning, color: Colors.amber),
              SizedBox(width: 10),
              Expanded(child: Text("Unpublished Polls")),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: <Widget>[
              Icon(
                Icons.system_security_update_warning_outlined,
                color: AppColors.kPrimaryColor,
              ),
              SizedBox(width: 10),
              Expanded(child: Text("12 User Reports")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ratingSection() {
    return ShadowWidget(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                "Ratings",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              Spacer(),
              Text(Utils.getThisWeekDays()),
              ShadowWidget(
                padding: 0,
                blurRadius: 1,
                spareRadius: 1,
                radius: 20,
                child: PopupMenuButton(
                  icon: Row(
                    children: <Widget>[
                      Text(
                        "Weekly",
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.kGreyColor,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.kGreyColor,
                      ),
                    ],
                  ),
                  itemBuilder: (context) => <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: "Weekly",
                      child: Text('Weekly'),
                    ),
                    const PopupMenuItem<String>(
                      value: "Monthly",
                      child: Text('Monthly'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 200,
            child: controller.isChartDataLoading.value
                ? const SizedBox()
                : RatingChart(),
          ),
        ],
      ),
    );
  }

  Widget _activeUserSection() {
    return ShadowWidget(
      child: Column(
        children: [
          Row(
            children: <Widget>[
              Text(
                "Daily Active User",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              Spacer(),
              ShadowWidget(
                padding: 0,
                blurRadius: 1,
                spareRadius: 1,
                radius: 20,
                child: PopupMenuButton(
                  icon: Row(
                    children: <Widget>[
                      Text(
                        "Weekly",
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.kGreyColor,
                        ),
                      ),
                      SizedBox(width: 2),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.kGreyColor,
                      ),
                    ],
                  ),
                  itemBuilder: (context) => <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: "Weekly",
                      child: Text('Weekly'),
                    ),
                    const PopupMenuItem<String>(
                      value: "Monthly",
                      child: Text('Monthly'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 200,
            child: controller.isChartUserDataLoading.value
                ? const SizedBox()
                : ActiveUserCharts(),
          ),
        ],
      ),
    );
  }

  Widget _topPolls() {
    return ShadowWidget(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                "Top Polls",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              Spacer(),
              TextButton(
                onPressed: () {},
                child: Text(
                  "View all",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.kPrimaryColor,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Obx(
            () => controller.isTopPollLoading.value
                ? const SizedBox()
                : Column(
                    children: List.generate(controller.topPollList.length, (
                      index,
                    ) {
                      var item = controller.topPollList[index];
                      return InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Expanded(child: Text(item.hopNo)),
                                  Text(Utils.formatNumber(item.totalVotes)),
                                ],
                              ),
                              SizedBox(height: 6),
                              Divider(
                                height: 1,
                                color: Colors.grey.withValues(alpha: 0.2),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _mostRatedMps() {
    return ShadowWidget(
      child: Column(
        children: [
          Row(
            children: <Widget>[
              Text(
                "Most Liked MP",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              Spacer(),
              TextButton(
                onPressed: () {},
                child: Text(
                  "View all",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.kPrimaryColor,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Obx(
            () => controller.isTopMpLoading.value
                ? const SizedBox()
                : controller.topMpList.isNotEmpty
                ? Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: CustomImage(
                              path: controller.topMpList.first.image,
                              height: 60,
                              width: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 14),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Text(
                                Utils.formatNumber(
                                  controller.topMpList.first.totalLike,
                                ),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              Text("Likes", style: TextStyle(fontSize: 14)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      controller.topMpList.length > 1
                          ? SizedBox(
                              height: 60,
                              child: ListView.builder(
                                itemCount: controller.topMpList.length - 1,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  var item = controller.topMpList[index + 1];
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 14),
                                    child: Row(
                                      children: <Widget>[
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: CustomImage(
                                            path: item.image,
                                            height: 40,
                                            width: 40,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              Utils.formatNumber(
                                                item.totalLike,
                                              ),
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Text(
                                              "Likes",
                                              style: TextStyle(fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            )
                          : const SizedBox(),
                    ],
                  )
                : const SizedBox(),
          ),
        ],
      ),
    );
  }

  Widget _mobileBody() {
    return Obx(
      () => controller.isDataLoading.value
          ? Center(child: CircularProgressIndicator())
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      SizedBox(height: 6),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: _addSection(),
                      ),
                    ],
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      children: <Widget>[
                        _mpPart(),
                        SizedBox(height: 20),
                        _presidentPart(),
                        SizedBox(height: 20),
                        _reportSection(),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      children: <Widget>[
                        _ratingSection(),
                        SizedBox(height: 20),
                        _activeUserSection(),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      children: <Widget>[
                        _topPolls(),
                        SizedBox(height: 20),
                        _mostRatedMps(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Row _addSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        _addBtn(
          onTap: () {
            var mainC = Get.find<MainController>();
            mainC.selectedKey.value = "mp_sidebar";
            mainC.selectedSideBar.value = 2;
            mainC.pageController.jumpToPage(2);
          },
          title: "Add MP",
        ),
        _addBtn(
          onTap: () {
            var mainC = Get.find<MainController>();
            mainC.selectedKey.value = "president_sidebar";
            mainC.selectedSideBar.value = 4;
            mainC.pageController.jumpToPage(4);
          },
          title: "Add President",
        ),
        _addBtn(
          onTap: () {
            var mainC = Get.find<MainController>();
            mainC.selectedKey.value = "poll_sidebar";
            mainC.selectedSideBar.value = 6;
            mainC.pageController.jumpToPage(6);
          },
          title: "Add Poll",
        ),
        _addBtn(
          onTap: () {
            var mainC = Get.find<MainController>();
            mainC.selectedSideBar.value = 9;
            mainC.pageController.jumpToPage(9);
          },
          title: "Add Quiz",
        ),
        _addBtn(
          onTap: () {
            var mainC = Get.find<MainController>();
            mainC.selectedSideBar.value = 8;
            mainC.pageController.jumpToPage(8);
          },
          title: "Add Survey",
        ),
      ],
    );
  }

  Widget _mpPresidentCard({
    required String title,
    required String total,
    bool isMp = true,
    required Widget list,
  }) {
    return ShadowWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          SizedBox(height: 10),
          ShadowWidget(
            spareRadius: 1,
            blurRadius: 1,
            radius: 12,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(total, style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(height: 26),
          Row(
            children: <Widget>[
              Text(
                "Top $title",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              Spacer(),
              TextButton(
                onPressed: () {
                  var mainC = Get.find<MainController>();
                  if (isMp) {
                    mainC.selectedKey.value = "mp_sidebar";
                    mainC.selectedSideBar.value = 1;
                    mainC.pageController.jumpToPage(1);
                  } else {
                    mainC.selectedKey.value = "president_sidebar";
                    mainC.selectedSideBar.value = 3;
                    mainC.pageController.jumpToPage(3);
                  }
                },
                child: Text(
                  "View All",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.kPrimaryColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 60, child: list),
        ],
      ),
    );
  }

  Widget _addBtn({required Function() onTap, required String title}) {
    return Padding(
      padding: const EdgeInsets.only(left: 14),
      child: CustomButton(
        onTap: onTap,
        title: "",
        verticalPadding: 20,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(Icons.add, color: Colors.white),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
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
