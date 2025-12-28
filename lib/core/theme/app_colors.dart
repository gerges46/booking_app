import 'package:flutter/material.dart';

class AppColors {
  // ═══════════════════════════════════════════════════════════════════════════
  // PRIMARY COLORS - Premium Blue-Violet gradient
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color primary = Color(0xFF667EEA);
  static const Color primaryDark = Color(0xFF5A67D8);
  static const Color primaryLight = Color(0xFF7C8AFF);
  static const Color primarySoft = Color(0xFFE0E7FF);

  // ═══════════════════════════════════════════════════════════════════════════
  // SECONDARY COLORS - Warm coral accent
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color secondary = Color(0xFFED8936);
  static const Color secondaryDark = Color(0xFFDD6B20);
  static const Color secondaryLight = Color(0xFFFBD38D);

  // ═══════════════════════════════════════════════════════════════════════════
  // ACCENT COLORS - For variety
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color accent = Color(0xFF9F7AEA);
  static const Color accentSoft = Color(0xFFE9D8FD);

  // ═══════════════════════════════════════════════════════════════════════════
  // STATUS COLORS - Soft, eye-friendly variants
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color success = Color(0xFF48BB78);
  static const Color successLight = Color(0xFFC6F6D5);
  static const Color warning = Color(0xFFECC94B);
  static const Color warningLight = Color(0xFFFEFCBF);
  static const Color error = Color(0xFFFC8181);
  static const Color errorDark = Color(0xFFE53E3E);
  static const Color errorLight = Color(0xFFFED7D7);
  static const Color info = Color(0xFF4299E1);
  static const Color infoLight = Color(0xFFBEE3F8);

  // ═══════════════════════════════════════════════════════════════════════════
  // BOOKING STATUS - Clear, distinct colors
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color pending = Color(0xFFED8936);
  static const Color pendingLight = Color(0xFFFEEBC8);
  static const Color approved = Color(0xFF48BB78);
  static const Color approvedLight = Color(0xFFC6F6D5);
  static const Color rejected = Color(0xFFFC8181);
  static const Color rejectedLight = Color(0xFFFED7D7);

  // ═══════════════════════════════════════════════════════════════════════════
  // NEUTRAL COLORS - Light Theme
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1A202C);
  static const Color grey = Color(0xFFA0AEC0);
  static const Color greyLight = Color(0xFFE2E8F0);
  static const Color greyDark = Color(0xFF718096);
  static const Color greyMedium = Color(0xFFCBD5E0);

  // ═══════════════════════════════════════════════════════════════════════════
  // BACKGROUND COLORS
  // ═══════════════════════════════════════════════════════════════════════════
  // Light Theme
  static const Color background = Color(0xFFF7FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);

  // Dark Theme - Premium dark with subtle warmth
  static const Color backgroundDark = Color(0xFF0F1419);
  static const Color surfaceDark = Color(0xFF192734);
  static const Color cardDark = Color(0xFF22303C);
  static const Color elevatedDark = Color(0xFF2D3E50);

  // ═══════════════════════════════════════════════════════════════════════════
  // TEXT COLORS
  // ═══════════════════════════════════════════════════════════════════════════
  // Light Theme
  static const Color textPrimary = Color(0xFF1A202C);
  static const Color textSecondary = Color(0xFF4A5568);
  static const Color textLight = Color(0xFF718096);
  static const Color textMuted = Color(0xFFA0AEC0);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Dark Theme
  static const Color textPrimaryDark = Color(0xFFF7FAFC);
  static const Color textSecondaryDark = Color(0xFFCBD5E0);
  static const Color textMutedDark = Color(0xFF718096);

  // ═══════════════════════════════════════════════════════════════════════════
  // BORDER COLORS
  // ═══════════════════════════════════════════════════════════════════════════
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFF2D3E50);
  static const Color borderFocus = Color(0xFF667EEA);

  // ═══════════════════════════════════════════════════════════════════════════
  // SHADOW COLORS
  // ═══════════════════════════════════════════════════════════════════════════
  static Color shadow = const Color(0xFF1A202C).withValues(alpha:  0.08);
  static Color shadowMedium = const Color(0xFF1A202C).withValues(alpha:  0.12);
  static Color shadowDark = const Color(0xFF000000).withValues(alpha:  0.25);

  // ═══════════════════════════════════════════════════════════════════════════
  // GRADIENT COLORS
  // ═══════════════════════════════════════════════════════════════════════════
  static const List<Color> primaryGradient = [
    Color(0xFF667EEA),
    Color(0xFF764BA2),
  ];

  static const List<Color> warmGradient = [
    Color(0xFFF093FB),
    Color(0xFFF5576C),
  ];

  static const List<Color> coolGradient = [
    Color(0xFF4FACFE),
    Color(0xFF00F2FE),
  ];

  static const List<Color> sunsetGradient = [
    Color(0xFFFA709A),
    Color(0xFFFEE140),
  ];

  static const List<Color> oceanGradient = [
    Color(0xFF667EEA),
    Color(0xFF48BB78),
  ];

  // ═══════════════════════════════════════════════════════════════════════════
  // HELPER METHODS
  // ═══════════════════════════════════════════════════════════════════════════
  static LinearGradient get primaryLinearGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: primaryGradient,
  );

  static BoxShadow get softShadow =>
      BoxShadow(color: shadow, blurRadius: 10, offset: const Offset(0, 4));

  static BoxShadow get mediumShadow => BoxShadow(
    color: shadowMedium,
    blurRadius: 20,
    offset: const Offset(0, 8),
  );
}
