import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get _base => const TextStyle(color: AppColors.ink);

  static TextStyle get display => _base.copyWith(fontSize: 28, fontWeight: FontWeight.w700);
  static TextStyle get h1 => _base.copyWith(fontSize: 24, fontWeight: FontWeight.w700);
  static TextStyle get h2 => _base.copyWith(fontSize: 18, fontWeight: FontWeight.w700);
  static TextStyle get body => const TextStyle(fontSize: 15, color: AppColors.ink);
  static TextStyle get bodyMuted =>
      const TextStyle(fontSize: 14, color: AppColors.inkMuted);
  static TextStyle get caption =>
      const TextStyle(fontSize: 12, color: AppColors.inkMuted);
  static TextStyle get labelUppercase => const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        color: AppColors.inkMuted,
        letterSpacing: 0.8,
      );
  static TextStyle get button =>
      const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white);

  /// Used for rendering real Javanese script glyphs.
  static TextStyle aksara({double size = 40, Color? color}) =>
      TextStyle(fontSize: size, color: color ?? AppColors.ink);
}
