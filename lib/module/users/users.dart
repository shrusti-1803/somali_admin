import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/data/model/user_model.dart';
import 'package:somali_web/module/users/controller/user_controller.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';
import 'package:somali_web/widgets/section_body.dart';
import 'package:somali_web/widgets/shadow_widget.dart';

import '../../core/app_color.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final controller = Get.find<UserController>();
  final ScrollController scController = ScrollController();

  @override
  void initState() {
    scController.addListener(() {
      if (scController.position.pixels >=
              scController.position.maxScrollExtent - 200 &&
          !controller.isUserLoading.value &&
          controller.hasMore.value) {
        controller.getUser();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "All Users",
      hintTitle: "",
      onChange: (p0) {},
      child: Obx(
        () => RefreshIndicator(
          onRefresh: controller.refreshData,
          child: ResponsiveLayout(
            mobileBody: _mobileBody(),
            tabletBody: const SizedBox(),
            desktopBody: Column(
              children: [
                _buildHeaderRow(),
                Expanded(
                  child: ListView.builder(
                    controller: scController,
                    itemCount: controller.userList.length + 1,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      if (index < controller.userList.length) {
                        return _buildDataRow(controller.userList[index]);
                      } else {
                        return controller.isUserLoading.value
                            ? const Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            : const SizedBox();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _mobileBody() {
    return ListView.builder(
      controller: scController,
      itemCount: controller.userList.length + 1,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        if (index < controller.userList.length) {
          var item = controller.userList[index];
          return Padding(
            padding: const EdgeInsets.all(14.0),
            child: ShadowWidget(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CustomImage(
                      path: item.image,
                      width: getWidth(130),
                      height: getWidth(130),
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.name,
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.remove_red_eye,
                                color: Colors.blueGrey,
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                color: Colors.blueGrey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(item.email),
                        SizedBox(height: 4),
                        Text(item.clan),
                        SizedBox(height: 4),
                        Text(item.phone),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return controller.isUserLoading.value
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                )
              : const SizedBox();
        }
      },
    );
  }

  Widget _buildHeaderRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Container(
        color: Colors.grey[200],

        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: const [
            Expanded(
              flex: 1,
              child: Text(
                "Image",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                "Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Email",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: Text(
                "Clan",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Phone",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: Text(
                "Action",
                textAlign: TextAlign.end,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(UserModel model) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.dividerColor)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: CustomImage(path: model.image, height: 40, width: 40),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              model.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(model.email)),
          SizedBox(width: 6),
          Expanded(flex: 1, child: Text(model.clan)),
          SizedBox(width: 6),
          Expanded(flex: 2, child: Text(model.phone)),
          SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.remove_red_eye, color: Colors.blueGrey),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.delete, color: Colors.blueGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
