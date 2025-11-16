import 'package:flutter/material.dart';

class AppColors {
  static Color backColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF0D1B1E) // خلفية داكنة روحانية    0xFF0D1B1E
        : const Color(0xFFF8F9F4); // خلفية فاتحة هادئة
  }

  static Color primaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFFD4AF37) // ذهبي راقٍ
        : const Color(0xFF355C4C); // أخضر زيتوني هادئ
  }

  static Color accentColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2F4F4F) // رمادي مائل للأخضر
        : const Color(0xFFA3B18A); // زيتي فاتح
  }

  static Color textColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFFE5E5E5) // نص فاتح للوضع الداكن
        : const Color(0xFF2E2E2E); // نص غامق للوضع الفاتح
  }

  static Color cardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1B2A2F) // لون البطاقات في الوضع الداكن
        : const Color(0xFFE9ECE5); // بطاقات بيضاء في الوضع الفاتح
  }
}
