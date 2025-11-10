import 'package:flutter/material.dart';
import 'package:somali_web/core/app_color.dart';

import 'header_widget.dart';

class SectionBody extends StatelessWidget {
  const SectionBody({
    super.key,
    required this.title,
    required this.hintTitle,
    required this.onChange,
    required this.child,
    this.actionChild,
    this.isProfileSectionAvailable = false,
    this.isSearchAvailable = true,
    this.leading,
  });

  final String title;
  final String hintTitle;
  final Function(String) onChange;
  final Widget child;
  final Widget? actionChild;
  final bool isProfileSectionAvailable;
  final bool isSearchAvailable;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: isProfileSectionAvailable ? 20 : 80),
        isProfileSectionAvailable
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "SOMALI POLLS",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: AppColors.kPrimaryColor,
                            ),
                          ),
                          Text("Let’s you decide"),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        children: <Widget>[
                          Text(
                            "James",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              color: AppColors.kPrimaryColor,
                            ),
                          ),
                          SizedBox(width: 14),
                          CircleAvatar(),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox(),
        SizedBox(height: isProfileSectionAvailable ? 64 : 0),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: child,
                    ),
                  ),
                ),
                Positioned(
                  top: -50,
                  left: 0,
                  right: 0,
                  child: HeaderWidget(
                    title: title,
                    hintTitle: hintTitle,
                    onChange: onChange,
                    actionChild: actionChild,
                    leading: leading,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 60),
      ],
    );
  }
}
