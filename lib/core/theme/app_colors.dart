import 'package:flutter/material.dart';

/// Centralized color palette extracted from the Figma design.
///
/// Keeping every color here (instead of hard-coding hex values inside
/// widgets) means a single change updates the whole app and keeps the
/// UI consistent with the design system.
class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF0A0F0C);
  static const Color surface = Color(0xFF141B18);
  static const Color surfaceElevated = Color(0xFF1C2521);
  static const Color card = Color(0xFF161F1B);

  // Brand / primary
  static const Color primary = Color(0xFF3EE089); // main neon green
  static const Color primaryDark = Color(0xFF1F8F55);
  static const Color primarySoft = Color(0x333EE089); // 20% opacity green

  // Status colors
  static const Color success = Color(0xFF3EE089);
  static const Color warning = Color(0xFFE0B93E);
  static const Color danger = Color(0xFFE0543E);
  static const Color pending = Color(0xFFE07A3E);
  static const Color info = Color(0xFF3E7FE0);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAEB8B4);
  static const Color textMuted = Color(0xFF6E7A75);
  static const Color textOnPrimary = Color(0xFF06140D);

  // Borders / dividers
  static const Color border = Color(0xFF26302C);
  static const Color borderActive = primary;

  // Slot states (Book a Slot screen)
  static const Color slotAvailable = Color(0xFF1A2420);
  static const Color slotAvailableBorder = Color(0xFF2C3A34);
  static const Color slotSelected = primary;
  static const Color slotBooked = Color(0xFF11150F);
  static const Color slotBookedText = Color(0xFF4A544E);

  // Overlays
  static const Color scrim = Color(0xB3000000);
}
