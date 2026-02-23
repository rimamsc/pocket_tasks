import 'package:flutter/material.dart';

/// A widget for adding vertical or horizontal spacing
class AppSpacing extends StatelessWidget {
  const AppSpacing({this.v = 0, this.h = 0, super.key});

  /// Vertical spacing in pixels
  final double v;

  /// Horizontal spacing in pixels
  final double h;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: v, width: h);
  }
}
