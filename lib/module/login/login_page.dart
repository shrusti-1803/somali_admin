import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/core/app_icons.dart';
import 'package:somali_web/core/app_images.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/module/login/controller/login_controller.dart';
import 'package:somali_web/module/login/widget/check_email.dart';
import 'package:somali_web/module/login/widget/set_password.dart';
import 'package:somali_web/widgets/custom_button.dart';
import 'package:somali_web/widgets/custom_image.dart';
import 'package:somali_web/widgets/custom_text_field.dart';
import 'package:somali_web/widgets/responsive_layout.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBody: _mobileBody(),
      tabletBody: _desktopBody(),
      desktopBody: _desktopBody(),
    );
  }

  Widget _mobileBody() {
    return Scaffold(
      body: Column(
        children: <Widget>[
          SizedBox(height: getHeight(100), width: double.infinity),
          CustomImage(path: AppIcons.logo, height: getHeight(80)),
          SizedBox(height: getHeight(100)),
          _loginSection(340),
        ],
      ),
    );
  }

  Widget _desktopBody() {
    return Scaffold(
      backgroundColor: Color(0xFFE9ECF4),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: getWidth(20),
          vertical: getWidth(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.loginBg),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: getHeight(60)),
                CustomImage(path: AppIcons.logo, height: getHeight(80)),
                SizedBox(height: getHeight(60)),
                _loginSection(420),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginSection(double width) {
    return Container(
      width: width,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Color(0xFFFCFCFF),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: Obx(
        () => controller.activePage.value == 0
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      "Sign in",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Text(
                    "Email",
                    style: TextStyle(fontSize: 14, color: AppColors.kGreyColor),
                  ),
                  SizedBox(height: 4),
                  CustomTextField(
                    controller: controller.emailController,
                    inputType: TextInputType.emailAddress,
                    hintText: "admin email...",
                    borderColor: AppColors.kPrimaryColor.withValues(alpha: 0.6),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Password",
                    style: TextStyle(fontSize: 14, color: AppColors.kGreyColor),
                  ),
                  SizedBox(height: 4),
                  CustomTextField(
                    controller: controller.passwordController,
                    hintText: "admin password...",
                    obsecure: true,
                    borderColor: AppColors.kPrimaryColor.withValues(alpha: 0.6),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          controller.activePage.value = 1;
                        },
                        child: Text("Don't have Password?"),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text("Forgot Password?"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  CustomButton(
                    onTap: () {
                      controller.login();
                    },
                    title: "Sign In",
                  ),
                  SizedBox(height: 20),
                ],
              )
            : controller.activePage.value == 1
            ? CheckEmailPage(controller: controller)
            : SetPassword(controller: controller),
      ),
    );
  }
}
