import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle numFont(double size, Color? color, double spaceLetter) {
  return GoogleFonts.stardosStencil(
      fontSize: size, color: color, letterSpacing: spaceLetter);
}

TextStyle titleStyle(double size, [Color? color, FontWeight? fontWeight]) {
  return GoogleFonts.cairo(
    fontSize: size,
    color: color,
    fontWeight: fontWeight ?? FontWeight.bold,
  );
}

TextStyle quoteStyle(double size,
    [Color? color, FontWeight? fontWeight, double height = 1.0]) {
  return GoogleFonts.amiri(
    fontSize: size,
    color: color,
    fontWeight: fontWeight ?? FontWeight.normal,
    height: height,
  );
}
