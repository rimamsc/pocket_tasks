import 'package:flutter/material.dart';

/// Predefined border radius values for consistent rounded corners
class AppBorderRadius {
  AppBorderRadius._();

  // Extra small (4px)
  static const BorderRadius xs = BorderRadius.all(Radius.circular(4));

  // Small (8px)
  static const BorderRadius sm = BorderRadius.all(Radius.circular(8));
  static const BorderRadius smTop = BorderRadius.only(
    topLeft: Radius.circular(8),
    topRight: Radius.circular(8),
  );
  static const BorderRadius smBottom = BorderRadius.only(
    bottomLeft: Radius.circular(8),
    bottomRight: Radius.circular(8),
  );

  // Medium (12px)
  static const BorderRadius md = BorderRadius.all(Radius.circular(12));
  static const BorderRadius mdTop = BorderRadius.only(
    topLeft: Radius.circular(12),
    topRight: Radius.circular(12),
  );
  static const BorderRadius mdBottom = BorderRadius.only(
    bottomLeft: Radius.circular(12),
    bottomRight: Radius.circular(12),
  );

  // Large (16px)
  static const BorderRadius lg = BorderRadius.all(Radius.circular(16));
  static const BorderRadius lgTop = BorderRadius.only(
    topLeft: Radius.circular(16),
    topRight: Radius.circular(16),
  );

  // Extra large (24px)
  static const BorderRadius xl = BorderRadius.all(Radius.circular(24));
  static const BorderRadius xlTop = BorderRadius.only(
    topLeft: Radius.circular(24),
    topRight: Radius.circular(24),
  );

  // Full rounded (32px)
  static const BorderRadius full = BorderRadius.all(Radius.circular(32));

  // Circle/Pill
  static const BorderRadius pill = BorderRadius.all(Radius.circular(100));

  // Button
  static const BorderRadius button = BorderRadius.all(Radius.circular(8));

  // Card
  static const BorderRadius card = BorderRadius.all(Radius.circular(12));

  // Input
  static const BorderRadius input = BorderRadius.all(Radius.circular(8));

  // Bottom sheet
  static const BorderRadius bottomSheet = BorderRadius.only(
    topLeft: Radius.circular(24),
    topRight: Radius.circular(24),
  );

  // Zero
  static const BorderRadius zero = BorderRadius.zero;
}
