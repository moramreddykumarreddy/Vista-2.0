import 'package:flutter/material.dart';

class AppColors {
  // ─── PRIMARY — Dark Forest Green ───────────────────
  static const Color primary      = Color(0xFF13261B); // Dark Forest Green
  static const Color primaryDark  = Color(0xFF0D1C13); // Darker Green
  static const Color primaryLight = Color(0xFF2E5E3A); // Medium Green

  // ─── SECONDARY — Medium Green ────────────────────────────────────────────
  static const Color secondary      = Color(0xFF2E5E3A); // Medium Green
  static const Color secondaryDark  = Color(0xFF0D1C13); // Darker Green
  static const Color secondaryLight = Color(0xFF81C784); // Light Green

  // ─── ACCENT — Dark Forest Green (for CTAs & Main Actions) ─────────────────
  static const Color accent      = Color(0xFF13261B); // Dark Forest Green
  static const Color accentDark  = Color(0xFF0D1C13); // Darker Green
  static const Color accentLight = Color(0xFFD0EED0); // Mint Green

  // ─── BACKGROUND ──────────────────────────────────────────────────────────
  static const Color background     = Color(0xFFF4F3EB); // Warm Cream background
  static const Color backgroundDark = Color(0xFF0A1612); // Deep Dark Teal
  static const Color surfaceLight   = Color(0xFFFFFFFF);
  static const Color surfaceDark    = Color(0xFF122018); // Dark Surface
  static const Color cardDark       = Color(0xFF1A2E24); // Dark Card

  // ─── STATUS ───────────────────────────────────────────────────────────────
  static const Color success      = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning      = Color(0xFFF57C00);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error        = Color(0xFFD32F2F);
  static const Color errorLight   = Color(0xFFFFEBEE);
  static const Color info         = Color(0xFF00838F);
  static const Color infoLight    = Color(0xFFE0F7FA);

  // ─── TEXT ────────────────────────────────────────────────────────────────
  static const Color textDark  = Color(0xFF1A2E24); // Dark Forest
  static const Color textLight = Color(0xFF607D6B); // Muted Green-Gray
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF9EB3A4); // Light Muted

  // ─── DIVIDER & BORDER ────────────────────────────────────────────────────
  static const Color divider = Color(0xFFB9D0C3); // Green Divider
  static const Color border  = Color(0xFF8BA595); // Green Border

  // ─── GRADIENTS ───────────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDark, primary],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryDark, primary],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryLight],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentDark, accent],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [backgroundDark, surfaceDark],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDark, primary, primaryLight],
  );

  // ─── CATEGORY COLORS ─────────────────────────────────────────────────────
  static const Color parkColor    = Color(0xFF2E7D32);
  static const Color museumColor  = Color(0xFF6A1B9A);
  static const Color touristColor = Color(0xFFF57C00);
  static const Color eventColor   = Color(0xFF2E5E3A);
  static const Color beachColor   = Color(0xFF0097A7);
  static const Color heritageColor= Color(0xFF8D6E63);
}
