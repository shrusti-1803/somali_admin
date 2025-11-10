import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_icons.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/module/splash/controller/splash_controller.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/responsive_layout.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Get.find<SplashController>().checkLogin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveLayout(
        mobileBody: _defaultBody(60),
        tabletBody: _defaultBody(100),
        desktopBody: _defaultBody(120),
      ),
    );
  }

  Widget _defaultBody(double imageSize) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Center(
            child: CustomImage(
              path: AppIcons.logo,
              height: getWidth(imageSize),
              width: getWidth(imageSize),
            ),
          ),
        ],
      ),
    );
  }
}
