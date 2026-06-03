import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF1B5E20);

  static const Color surface = Color(0xFFF8F9FA);
  static const Color surfaceDark = Color(0xFF121212);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E1E1E);

  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textDark = Color(0xFFF5F5F5);

  // Category colors
  static const Color glass = Color(0xFF4CAF50);
  static const Color glassLight = Color(0xFFE8F5E9);
  static const Color plastic = Color(0xFF1976D2);
  static const Color plasticLight = Color(0xFFE3F2FD);
  static const Color organic = Color(0xFF388E3C);
  static const Color organicLight = Color(0xFFE8F5E9);
  static const Color metal = Color(0xFF616161);
  static const Color metalLight = Color(0xFFF5F5F5);
  static const Color paper = Color(0xFFF57F17);
  static const Color paperLight = Color(0xFFFFFDE7);
  static const Color trash = Color(0xFFD32F2F);
  static const Color trashLight = Color(0xFFFFEBEE);

  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFEF5350);
  static const Color warning = Color(0xFFFF9800);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
