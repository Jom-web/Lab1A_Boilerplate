import 'package:material_ui/material_ui.dart';

// Values used in many places: colors for the app.
// Custom color palette for DespogadoConnect social media app.

class AppColors {
  AppColors._();

  // Primary brand colors (Modern Indigo & Deep Navy palette)
  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryDark = Color(0xFF3730A3);
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color accent = Color(0xFF06B6D4);

  // Legacy alias for compatibility across existing components
  static const Color facebookBlue = primary;

  // Neutrals and surfaces
  static const Color white = Colors.white;
  static const Color black = Color(0xFF1F2937);
  static const Color grey = Color(0xFF6B7280);
  static const Color lightGrey = Color(0xFFE5E7EB);
  static const Color background = Color(0xFFF3F4F6);
  static const Color cardBackground = Colors.white;
}
