import 'package:flutter/material.dart';

class ShadowWidget extends StatelessWidget {
  const ShadowWidget({
    super.key,
    required this.child,
    this.spareRadius = 2,
    this.blurRadius = 6,
    this.radius = 12,
    this.padding = 14,
  });

  final Widget child;
  final double spareRadius;
  final double blurRadius;
  final double radius;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: blurRadius,
            spreadRadius: spareRadius,
          ),
        ],
      ),
      child: child,
    );
  }
}
