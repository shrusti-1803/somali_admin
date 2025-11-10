import 'package:flutter/material.dart';

import '../core/app_color.dart';
import '../core/app_icons.dart';
import 'custom_image.dart';
import 'custom_text_field.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({
    super.key,
    required this.title,
    required this.hintTitle,
    required this.onChange,
    this.actionChild,
    this.isSearchAvailable = false,
    this.leading,
  });
  final String title;
  final String hintTitle;
  final Function(String) onChange;
  final Widget? actionChild;
  final bool isSearchAvailable;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        height: 100,
        child: Material(
          color: AppColors.kPrimaryColor,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: <Widget>[
                leading ?? const SizedBox(),
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      actionChild ?? SizedBox(),
                      isSearchAvailable
                          ? SizedBox(
                              width: 300,
                              child: CustomTextField(
                                hintText: hintTitle,
                                fillColor: Colors.white,
                                hintColor: AppColors.kGreyColor,
                                borderRadius: 30,
                                onChanged: onChange,
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CustomImage(
                                    path: AppIcons.search,
                                    height: 20,
                                    width: 20,
                                    color: AppColors.kGreyColor,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(),
                      SizedBox(width: 30),
                      IconButton(
                        onPressed: () {},
                        icon: CustomImage(
                          path: AppIcons.bell,
                          height: 24,
                          color: Colors.white,
                        ),
                      ),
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
}
