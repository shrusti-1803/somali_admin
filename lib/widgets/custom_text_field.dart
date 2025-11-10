import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData? icon;
  final double? borderRadius;
  final double paddingVertical;
  final double paddingHorizontal;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontWeight? hintWeight;
  final bool filled;
  final Color? fillColor;
  final Color? borderColor;
  final ValueChanged<String>? onChanged;
  final Function()? onTap;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final Color? hintColor;
  final Color? textColor;
  final List<TextInputFormatter>? inputFormatter;
  final Widget? suffixIcon;
  final bool? obsecure;
  final bool isShadow;
  final Color? shadowColor;
  final Offset? shadowOffset;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final int? maxLines;
  final int? maxLength;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final bool? readOnly;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.icon,
    this.borderRadius = 10.0,
    this.paddingVertical = 16,
    this.paddingHorizontal = 16.0,
    this.fontSize = 15,
    this.fontWeight = FontWeight.w600,
    this.hintWeight = FontWeight.w400,
    this.filled = true,
    this.fillColor,
    this.borderColor,
    this.onChanged,
    this.onTap,
    this.prefixIcon,
    this.controller,
    this.inputType,
    this.inputAction,
    this.hintColor,
    this.textColor,
    this.inputFormatter,
    this.suffixIcon,
    this.obsecure,
    this.isShadow = false,
    this.shadowColor,
    this.shadowOffset,
    this.textAlign,
    this.focusNode,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
    this.readOnly,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius ?? 10);

    return Material(
      elevation: isShadow ? 4 : 0,
      shadowColor: shadowColor ?? Colors.black.withValues(alpha: 0.15),
      borderRadius: radius,
      color: Colors.transparent,
      child: TextFormField(
        readOnly: readOnly ?? false,
        controller: controller,
        keyboardType: inputType,
        validator: validator,
        focusNode: focusNode,
        maxLines: maxLines,
        onChanged: onChanged,
        textAlign: textAlign ?? TextAlign.start,
        obscureText: obsecure ?? false,
        inputFormatters: inputFormatter,
        maxLength: maxLength,
        style: TextStyle(color: textColor, fontWeight: fontWeight),
        textInputAction: inputAction ?? TextInputAction.done,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: prefixIcon,
          counterText: "",
          filled: filled,
          contentPadding: EdgeInsets.symmetric(
            horizontal: paddingHorizontal,
            vertical: paddingVertical,
          ),
          fillColor: fillColor ?? Colors.white,
          // Normal border
          border: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(
              color: borderColor ?? Colors.grey.shade300,
              width: 1,
            ),
          ),
          // Enabled border
          enabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(
              color: borderColor ?? Colors.grey.shade300,
              width: 1,
            ),
          ),
          // Focused border
          focusedBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 1.5,
            ),
          ),
          // Error borders (important)
          errorBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          // Error text style (appears below the field)
          errorStyle: const TextStyle(
            color: Colors.red,
            fontSize: 12,
            height: 1.2,
          ),
          hintStyle: TextStyle(
            color: hintColor ?? Colors.black54,
            fontSize: fontSize,
            fontWeight: hintWeight,
          ),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
