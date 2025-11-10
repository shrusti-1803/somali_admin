import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/animation/custom_delayed_animation.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/app_icons.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/core/enum.dart';
import 'package:somali_web/data/model/side_bar_model.dart';
import 'package:somali_web/module/add_mp/add_mp.dart';
import 'package:somali_web/module/add_president/add_president.dart';
import 'package:somali_web/module/claim/claims.dart';
import 'package:somali_web/module/comments_review/comments_review_page.dart';
import 'package:somali_web/module/fms/fms.dart';
import 'package:somali_web/module/main_page/controller/main_controller.dart';
import 'package:somali_web/module/managements/managements.dart';
import 'package:somali_web/module/news_articles/news_articles_page.dart';
import 'package:somali_web/module/president_poll/president_poll_page.dart';
import 'package:somali_web/module/survey/survey_page.dart';
import 'package:somali_web/module/rating/rating_page.dart';
import 'package:somali_web/module/report/report_page.dart';
import 'package:somali_web/module/quizzes/quiz_page.dart';
import 'package:somali_web/module/users/users.dart';
import 'package:somali_web/module/voting_locations/voting_locations_page.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import '../../core/utils.dart';
import '../dashboard/dashboard_page.dart';
import '../mp/mp_page.dart';
import '../mp_poll/mp_poll_page.dart';
import '../president_candidate/president_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.child});

  final Widget child;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final controller = Get.find<MainController>();
  var sidebarList = <SideBarModel>[
    SideBarModel(index: 0, icon: AppIcons.dashboard, title: "Dashboard"),
    SideBarModel(
      key: "mp_sidebar",
      index: null,
      icon: AppIcons.users,
      title: "MPs & Aspirants",
      subItems: [
        SideBarModel(index: 1, icon: AppIcons.users, title: "MPs"),
        SideBarModel(index: 2, icon: AppIcons.addMp, title: "MP Aspirants"),
      ],
    ),
    SideBarModel(
      key: "president_sidebar",
      index: null,
      icon: AppIcons.users,
      title: "Presidential Candidates",
      subItems: [
        SideBarModel(index: 3, icon: AppIcons.users, title: "Presidents"),
        SideBarModel(index: 4, icon: AppIcons.addMp, title: "Add Presidents"),
      ],
    ),
    SideBarModel(index: 5, icon: AppIcons.rate, title: "MP Rating"),
    SideBarModel(
      key: "poll_sidebar",
      index: null,
      icon: AppIcons.poll,
      title: "Polls",
      subItems: [
        SideBarModel(index: 6, icon: AppIcons.poll, title: "Presidential Poll"),
        SideBarModel(
          index: 7,
          icon: AppIcons.poll,
          title: "Parliamentary Polls",
        ),
      ],
    ),
    SideBarModel(index: 8, icon: AppIcons.survey, title: "Surveys"),
    SideBarModel(index: 9, icon: AppIcons.quiz, title: "Quizzes"),
    SideBarModel(index: 10, icon: AppIcons.news, title: "News & Articles"),

    SideBarModel(index: 11, icon: AppIcons.report, title: "Reports"),
    SideBarModel(
      key: "settings_sidebar",
      index: null,
      icon: AppIcons.report,
      title: "Settings",
      subItems: [
        SideBarModel(index: 12, icon: AppIcons.forms, title: "Forms"),
        SideBarModel(
          index: 13,
          icon: AppIcons.state,
          title: "Federal Member States",
        ),
        SideBarModel(index: 14, icon: AppIcons.claim, title: "Claims"),
        SideBarModel(index: 15, icon: AppIcons.users, title: "Users"),
        SideBarModel(index: 16, icon: AppIcons.users, title: "Managements"),
         SideBarModel(index: 17, icon: AppIcons.location, title: "Voting Locations"),
      ],
    ),
    SideBarModel(index: 18, icon: AppIcons.comments, title: "Review Comments"),
    SideBarModel(index: 19, icon: AppIcons.logout, title: "Log Out"),
  ];

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: _tabletBody(),
      desktopBody: _desktopBody(),
    );
  }

  Widget _mobileBody() {
    return Scaffold(
      drawer: Drawer(backgroundColor: Colors.white, child: _sideBar()),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leadingWidth: 60,
        toolbarHeight: 60,
        leading: Center(
          child: CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.kSocialBtnColor,
            child: Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: Icon(Icons.menu),
                );
              },
            ),
          ),
        ),
        title: Text(
          "Dashboard",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
        actions: [CircleAvatar(), SizedBox(width: 14)],
      ),
      body: PageView.builder(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 19,
        onPageChanged: (index) => controller.selectedSideBar.value = index,
        itemBuilder: (context, index) {
          return buildPage(
            index,
            DeviceType.mobile,
          ); // controller is initialized here
        },
      ),
    );
  }

  Widget _tabletBody() {
    return Scaffold(
      backgroundColor: Color(0xFFE9ECF4),
      body: Row(
        children: <Widget>[
          SizedBox(
            width: 80,
            height: double.infinity,
            child: Material(
              color: Colors.white,
              child: _sideBar(isTablet: true),
            ),
          ),
          SizedBox(width: getWidth(20)),
          Expanded(child: widget.child),
          SizedBox(width: getWidth(10)),
        ],
      ),
    );
  }

  Widget _desktopBody() {
    return Scaffold(
      backgroundColor: Color(0xFFE9ECF4),
      body: Row(
        children: <Widget>[
          SizedBox(
            width: 260,
            height: double.infinity,
            child: Material(color: Colors.white, child: _sideBar()),
          ),
          SizedBox(width: getWidth(20)),
          Expanded(
            child: PageView.builder(
              controller: controller.pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 19,
              onPageChanged: (index) =>
                  controller.selectedSideBar.value = index,
              itemBuilder: (context, index) {
                return buildPage(
                  index,
                  DeviceType.desktop,
                ); // controller is initialized here
              },
            ),
          ),
          SizedBox(width: getWidth(10)),
        ],
      ),
    );
  }

  Widget _sideBar({bool isTablet = false}) {
    return Column(
      children: [
        SizedBox(height: 20),
        CustomImage(path: AppIcons.logo, width: isTablet ? 50 : 80),
        SizedBox(height: 40),
        Expanded(
          child: SingleChildScrollView(
            child: Obx(
              () => Column(
                children: List.generate(sidebarList.length, (index) {
                  var item = sidebarList[index];
                  if (item.subItems != null && item.subItems!.isNotEmpty) {
                    return _sideBarItemWithSubItem(
                      key: item.key!,
                      onTap: () {
                        controller.setKey(item.key ?? "");
                      },
                      isSelected: false,
                      icon: item.icon,
                      title: item.title,
                      subItem: item.subItems!,
                    );
                  }
                  return _sideBarItem(
                    key: item.key,
                    onTap: () {
                      if (item.index == 16) {
                        showLogoutDialog();
                      } else {
                        controller.selectedSideBar.value = item.index!;
                        if (item.index != null) {
                          controller.pageController.jumpToPage(item.index!);
                        }
                      }
                    },
                    isSelected: item.index != null
                        ? controller.selectedSideBar.value == item.index
                        : false,
                    icon: item.icon,
                    title: item.title,
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _sideBarItem({
    String? key,
    required Function() onTap,
    required bool isSelected,
    required String icon,
    required String title,
    double iconSize = 18,
    bool isTablet = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(10),
                child: Material(
                  color: isSelected
                      ? AppColors.kPrimaryColor.withValues(alpha: 0.2)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: isTablet
                        ? CustomImage(
                            path: icon,
                            height: iconSize,
                            color: isSelected
                                ? AppColors.kPrimaryColor
                                : AppColors.textBlackColor.withValues(
                                    alpha: 0.6,
                                  ),
                          )
                        : Row(
                            children: <Widget>[
                              CustomImage(
                                path: icon,
                                height: iconSize,
                                color: isSelected
                                    ? AppColors.kPrimaryColor
                                    : AppColors.textBlackColor.withValues(
                                        alpha: 0.6,
                                      ),
                              ),

                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: isSelected
                                        ? AppColors.kPrimaryColor
                                        : AppColors.textBlackColor.withValues(
                                            alpha: 0.6,
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            isSelected
                ? SizedBox(
                    width: 4,
                    height: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Material(
                        color: AppColors.kPrimaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }

  Widget _sideBarItemWithSubItem({
    required String key,
    required Function() onTap,
    required bool isSelected,
    required String icon,
    required String title,
    required List<SideBarModel> subItem,
    double iconSize = 18,
    bool isTablet = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, right: 10),
      child: Column(
        children: [
          IntrinsicHeight(
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Material(
                      color: isSelected
                          ? AppColors.kPrimaryColor.withValues(alpha: 0.2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: isTablet
                            ? CustomImage(
                                path: icon,
                                height: iconSize,
                                color: isSelected
                                    ? AppColors.kPrimaryColor
                                    : AppColors.textBlackColor.withValues(
                                        alpha: 0.6,
                                      ),
                              )
                            : Row(
                                children: <Widget>[
                                  CustomImage(
                                    path: icon,
                                    height: iconSize,
                                    color: isSelected
                                        ? AppColors.kPrimaryColor
                                        : AppColors.textBlackColor.withValues(
                                            alpha: 0.6,
                                          ),
                                  ),

                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        color: isSelected
                                            ? AppColors.kPrimaryColor
                                            : AppColors.textBlackColor
                                                  .withValues(alpha: 0.6),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  controller.selectedKey.value == key
                      ? Icon(
                          Icons.keyboard_arrow_up_rounded,
                          color: AppColors.kPrimaryColor,
                        )
                      : Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Colors.grey,
                        ),
                ],
              ),
            ),
          ),
          controller.selectedKey.value == key
              ? Padding(
                  padding: const EdgeInsets.only(left: 14),
                  child: Column(
                    children: List.generate(subItem.length, (index) {
                      var item = subItem[index];
                      return CustomDelayedAnimation(
                        dx: 0,
                        dy: -0.2,
                        delay: 1,
                        child: _sideBarItem(
                          onTap: () {
                            controller.selectedSideBar.value = item.index!;
                            controller.pageController.jumpToPage(item.index!);
                          },
                          isSelected:
                              controller.selectedSideBar.value == item.index,
                          icon: item.icon,
                          title: item.title,
                        ),
                      );
                    }),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget buildPage(int index, DeviceType type) {
    switch (index) {
      case 0:
        return const DashboardPage();
      case 1:
        return const MpPage();
      case 2:
        return AddMpPage();
      case 3:
        return const PresidentPage();
      case 4:
        return const AddPresident();
      case 5:
        return const RatingPage();
      case 6:
        return const PresidentPollPage();
      case 7:
        return const MpPollPage();
      case 8:
        return const SurveyPage();
      case 9:
        return const QuizPage();
      case 10:
        return const NewsArticlesPage();
      case 11:
        return const ReportPage();
      case 12:
        return const SizedBox();
      case 13:
        return const FmsPage();
      case 14:
        return const ClaimsPage();
      case 15:
        return const UserPage();
      case 16:
        return const ManagementsPage();
      case 17:
        return const VotingLocationsPage();
      case 18:
        return const CommentsReviewPage();
      default:
        return const Center(child: Text('Not Found'));
    }
  }

  void showLogoutDialog() {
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
                Text("Log Out", style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 20),
                Text(
                  "Are you sure you want to Logout?",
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
                        controller.logout();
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
