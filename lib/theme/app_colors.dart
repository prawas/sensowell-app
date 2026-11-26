import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color sand = Color(0xFFF5EFE8);
  static const Color white = Color(0xFFFFFFFF);
  static const Color graphite = Color(0xFF1F2937);
  static const Color deepTeal = Color(0xFF0E7C7B);
  static const Color oceanBlue = Color(0xFF3B82F6);
  static const Color softMint = Color(0xFFBDF4E3);
  static const Color lavender = Color(0xFFA78BFA);
  static const Color coral = Color(0xFFFF8A7A);
  static const LinearGradient dayGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [sand, Color(0xFFD8F3EA), Color(0xFFDCE8FB)],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient nightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [graphite, Color(0xFF145C61), Color(0xFF2D5FA8)],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient graphiteBlueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [graphite, Color(0xFF2D5FA8)],
    stops: [0.0, 1.0],
  );

  static const LinearGradient graphiteGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [graphite, Color(0xFF58759D)],
    stops: [0.0, 1.0],
  );

  static const LinearGradient signatureGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [deepTeal, oceanBlue, lavender],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient onboardingBaseGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF111827), Color(0xFF0A0E15), Color(0xFF06080C)],
    stops: [0.0, 0.55, 1.0],
  );
}
