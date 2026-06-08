import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFFA8527E);
  static const Color secondary = Color(0xFF8E3D66);
  static const Color accent = Color(0xFFBF6D95);
  static const Color accentLight = accent;
  static const Color primarySoft = Color(0xFFFCF2F7);

  // Background and surfaces
  static const Color background = Color(0xFFFDF8F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceBg = Color(0xFFF5EDF3);

  // Text
  static const Color textPrimary = Color(0xFF2E2028);
  static const Color textSecondary = Color(0xFF6B5A65);
  static const Color textTertiary = Color(0xFF9B8492);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color muted = textSecondary;
  static const Color inputHint = textTertiary;

  // Border and dividers
  static const Color border = Color(0xFFE8D9E3);
  static const Color borderMedium = Color(0xFFC4AEBA);
  static const Color divider = Color(0xFFF5EDF3);
  static const Color stickerOutline = border;

  // Status
  static const Color danger = Color(0xFFC93B52);
  static const Color error = danger;
  static const Color success = Color(0xFF4A9447);
  static const Color star = Color(0xFFFFB800);
  static const Color warning = star;

  // Chips
  static const Color chipLavenderBg = Color(0xFFF2EDFF);
  static const Color chipLavenderFg = Color(0xFF6F5CC2);
  static const Color chipMintBg = Color(0xFFEEF8ED);
  static const Color chipMintFg = Color(0xFF4A9447);

  // Semantic aliases kept for existing widgets.
  static const Color info = chipLavenderFg;
  static const Color teal = chipMintFg;
  static const Color darkButton = textPrimary;
  static const Color teamStar = star;
  static const Color teamSeeAll = chipLavenderFg;
  static const Color appointmentBg = primarySoft;
  static const Color appointmentBorder = primary;
  static const Color avatarBg = primary;
  static const Color shadowInk = textPrimary;

  static final Color statusBooked = primary.withOpacity(0.18);
  static final Color statusConfirmed = success.withOpacity(0.15);
  static final Color statusStarted = star.withOpacity(0.15);
  static final Color statusCancelled = danger.withOpacity(0.12);
  static final Color statusCompleted = success.withOpacity(0.15);
  static final Color statusNoShow = danger.withOpacity(0.12);
  static final Color statusArrived = chipMintFg.withOpacity(0.15);

  static final Color aptBlockBg = primary.withOpacity(0.15);
  static final Color aptBlockBorder = primary.withOpacity(0.35);

  static const Color negativeZoneBg = surfaceBg;
  static final Color negativeZoneHatch = borderMedium.withOpacity(0.25);

  static List<BoxShadow> get kShadowSm => const [
    BoxShadow(color: Color(0x082E2028), blurRadius: 5, offset: Offset(0, 1)),
  ];

  static List<BoxShadow> get kShadowUpMd => const [
    BoxShadow(color: Color(0x0B2E2028), blurRadius: 10, offset: Offset(0, -4)),
  ];

  static List<BoxShadow> get kShadowDownSm => const [
    BoxShadow(color: Color(0x0A2E2028), blurRadius: 8, offset: Offset(0, 4)),
  ];

  static List<BoxShadow> get kShadowMd => const [
    BoxShadow(color: Color(0x0B2E2028), blurRadius: 10, offset: Offset(0, 3)),
  ];

  static List<BoxShadow> get kShadowPill => const [
    BoxShadow(color: Color(0x0F2E2028), blurRadius: 10, offset: Offset(0, 4)),
  ];

  static List<BoxShadow> get kShadowLg => const [
    BoxShadow(color: Color(0x0F2E2028), blurRadius: 16, offset: Offset(0, 6)),
  ];

  static List<BoxShadow> get kStickerShadow => const [
    BoxShadow(color: Color(0x10A8527E), blurRadius: 16, offset: Offset(0, 5)),
    BoxShadow(color: Color(0x082E2028), blurRadius: 6, offset: Offset(0, 1)),
  ];

  static List<BoxShadow> get kShadowCircleBtn => const [
    BoxShadow(color: Color(0x142E2028), blurRadius: 12, offset: Offset(0, 4)),
  ];

  static BoxDecoration kStickerCardDecoration({double radius = 12.0}) =>
      BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: stickerOutline),
        boxShadow: kStickerShadow,
      );
}
