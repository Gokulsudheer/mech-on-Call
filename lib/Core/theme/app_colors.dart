import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Primary ──────────────────────────────────────────────
  static const Color primary = Color(0xFF1A3A6B);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFD6E3FF);
  static const Color onPrimaryContainer = Color(0xFF001A3D);

  // ── Secondary (Orange accent) ───────────────────────────
  static const Color secondary = Color(0xFFE86C00);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFFFE0CC);
  static const Color onSecondaryContainer = Color(0xFF2B1600);

  // ── Tertiary ────────────────────────────────────────────
  static const Color tertiary = Color(0xFF4A6572);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFD2E9F8);
  static const Color onTertiaryContainer = Color(0xFF051F2B);

  // ── Error ───────────────────────────────────────────────
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);

  // ── Background / Surface ────────────────────────────────
  static const Color background = Color(0xFFF5F5F5);
  static const Color onBackground = Color(0xFF1C1C1C);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF1C1C1C);

  static const Color surfaceVariant = Color(0xFFE7E8EC);
  static const Color onSurfaceVariant = Color(0xFF44474E);

  static const Color surfaceContainerHighest = Color(0xFFE0E3E8);
  static const Color surfaceContainerLow = Color(0xFFF7F8FA);

  // ── Outline ─────────────────────────────────────────────
  static const Color outline = Color(0xFF74777F);
  static const Color outlineVariant = Color(0xFFC4C6CF);

  // ── Shadow / Scrim ──────────────────────────────────────
  static const Color shadow = Color(0xFF000000);
  static const Color scrim = Color(0xFF000000);
}
