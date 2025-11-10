import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../core/app_color.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onTap,
    required this.title,
    this.isLoading,
    this.color,
    this.borderColor,
    this.fontWeight,
    this.fontSize = 14,
    this.titleColor,
    this.verticalPadding,
    this.horizontalPadding,
    this.borderRadius = 10,
    this.child,
    this.elevation,
  });
  final String title;
  final Function() onTap;
  final bool? isLoading;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? verticalPadding;
  final Color? titleColor;
  final Color? borderColor;
  final Widget? child;
  final double borderRadius;
  final double? horizontalPadding;
  final double? elevation;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        elevation: elevation ?? 1,
        foregroundColor: Colors.green,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding ?? 24,
          horizontal: horizontalPadding ?? 0,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor ?? Colors.transparent),
        ),
        backgroundColor:
            color ?? AppColors.kPrimaryColor.withValues(alpha: 0.8),
      ),
      child:
          child ??
          Center(
            child: isLoading == true
                ? LoadingAnimationWidget.horizontalRotatingDots(
                    color: Colors.white,
                    size: 24,
                  )
                : Text(
                    title,
                    style: TextStyle(
                      color: titleColor ?? Colors.white,
                      fontWeight: fontWeight ?? FontWeight.w600,
                      fontSize: fontSize,
                    ),
                  ),
          ),
    );
  }
}
