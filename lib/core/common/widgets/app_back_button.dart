import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_colors.dart';

/// A customizable back button widget
class AppBackButton extends StatelessWidget {
  const AppBackButton({this.onPressed, this.color, this.backgroundColor, this.size = 40, super.key});

  final VoidCallback? onPressed;
  final Color? color;
  final Color? backgroundColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ?? () => context.pop(),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(color: color ?? AppColors.inputBorder),
        ),
        alignment: Alignment.center,
        child: Icon(Icons.chevron_left, color: color ?? AppColors.textPrimary, size: 24),
      ),
    );
  }
}
