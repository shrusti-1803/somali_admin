import 'package:flutter/material.dart';
import 'package:somali_web/module/login/controller/login_controller.dart';

import '../../../core/app_color.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';

class CheckEmailPage extends StatelessWidget {
  const CheckEmailPage({super.key, required this.controller});
  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(height: 20),
        Center(
          child: Text(
            "Check Email",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
        ),
        SizedBox(height: 40),
        Text(
          "Email",
          style: TextStyle(fontSize: 14, color: AppColors.kGreyColor),
        ),
        SizedBox(height: 4),
        CustomTextField(
          controller: controller.checkEmailController,
          inputType: TextInputType.emailAddress,
          hintText: "Invited email",
          borderColor: AppColors.kPrimaryColor.withValues(alpha: 0.6),
        ),
        SizedBox(height: 60),
        CustomButton(
          onTap: () {
            controller.checkEmail();
          },
          title: "Check Email",
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
