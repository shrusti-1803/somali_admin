import 'package:flutter/material.dart';
import 'package:somali_web/module/login/controller/login_controller.dart';

import '../../../core/app_color.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';

class SetPassword extends StatelessWidget {
  const SetPassword({super.key, required this.controller});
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
            "Set Password",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          ),
        ),
        SizedBox(height: 40),
        Text(
          "Password",
          style: TextStyle(fontSize: 14, color: AppColors.kGreyColor),
        ),
        SizedBox(height: 4),
        CustomTextField(
          controller: controller.setPasswordController,
          hintText: "Your Password",
          borderColor: AppColors.kPrimaryColor.withValues(alpha: 0.6),
        ),
        SizedBox(height: 60),
        CustomButton(
          onTap: () {
            controller.setPassword();
          },
          title: "Set Password",
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
