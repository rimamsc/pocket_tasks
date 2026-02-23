import 'package:flutter/material.dart';

/// Predefined padding values for consistent spacing
class AppPaddings {
  AppPaddings._();

  // Screen/body padding (24px)
  static const EdgeInsets screenAll = EdgeInsets.all(24);
  static const EdgeInsets screenH = EdgeInsets.symmetric(horizontal: 24);
  static const EdgeInsets screenV = EdgeInsets.symmetric(vertical: 24);
  static const EdgeInsets screenT = EdgeInsets.only(top: 24);
  static const EdgeInsets screenB = EdgeInsets.only(bottom: 24);

  // Large padding (20px)
  static const EdgeInsets xlA = EdgeInsets.all(20);
  static const EdgeInsets xlH = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets xlV = EdgeInsets.symmetric(vertical: 20);

  // Large padding (16px)
  static const EdgeInsets lA = EdgeInsets.all(16);
  static const EdgeInsets lH = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets lV = EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets lT = EdgeInsets.only(top: 16);
  static const EdgeInsets lB = EdgeInsets.only(bottom: 16);
  static const EdgeInsets lL = EdgeInsets.only(left: 16);
  static const EdgeInsets lR = EdgeInsets.only(right: 16);

  // Medium padding (12px)
  static const EdgeInsets mA = EdgeInsets.all(12);
  static const EdgeInsets mH = EdgeInsets.symmetric(horizontal: 12);
  static const EdgeInsets mV = EdgeInsets.symmetric(vertical: 12);
  static const EdgeInsets mT = EdgeInsets.only(top: 12);
  static const EdgeInsets mB = EdgeInsets.only(bottom: 12);

  // Small padding (8px)
  static const EdgeInsets sA = EdgeInsets.all(8);
  static const EdgeInsets sH = EdgeInsets.symmetric(horizontal: 8);
  static const EdgeInsets sV = EdgeInsets.symmetric(vertical: 8);
  static const EdgeInsets sT = EdgeInsets.only(top: 8);
  static const EdgeInsets sB = EdgeInsets.only(bottom: 8);

  // Extra small padding (4px)
  static const EdgeInsets xsA = EdgeInsets.all(4);
  static const EdgeInsets xsH = EdgeInsets.symmetric(horizontal: 4);
  static const EdgeInsets xsV = EdgeInsets.symmetric(vertical: 4);

  // Button padding
  static const EdgeInsets buttonPadding =
      EdgeInsets.symmetric(horizontal: 24, vertical: 16);

  // Card padding
  static const EdgeInsets cardPadding = EdgeInsets.all(16);

  // Input padding
  static const EdgeInsets inputPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 16);
}
