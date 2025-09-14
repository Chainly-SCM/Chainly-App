import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle headline = TextStyle(
    color: Colors.white,
    fontFamily: 'Lufga',
    fontSize: 32,
  );
  static const TextStyle Title = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
    fontFamily: 'Lufga',
  );

  static const TextStyle Subtitle = TextStyle(fontSize: 16, color: Colors.grey);

  static const TextStyle SignUpSubtitle = TextStyle(
    fontSize: 18,
    color: Color(0xFF333333),
  );

  // Small text
  static const TextStyle rememberMe = TextStyle(
    fontSize: 14,
    color: Colors.black87,
  );

  static const TextStyle linkText = TextStyle(
    fontSize: 14,
    color: AppColors.primary,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle linkTextSemiBold = TextStyle(
    fontSize: 14,
    color: AppColors.primary,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle welcomeTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: 'Lufga',
  );

  static const TextStyle welcomeHome = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w400,
    fontFamily: 'Lufga',
  );

  static TextStyle quicksand20Regular({Color? color, double? fontSize}) {
    return GoogleFonts.quicksand(
      fontSize: fontSize ?? 20,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle quicksand20BoldW({Color? color, double? fontSize}) {
    return GoogleFonts.quicksand(
      fontSize: fontSize ?? 20,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.white,
    );
  }

  static TextStyle quicksand20BoldB({Color? color, double? fontSize}) {
    return GoogleFonts.quicksand(
      fontSize: fontSize ?? 20,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle quicksand18Regular({Color? color, double? fontSize}) {
    return GoogleFonts.quicksand(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle quicksand18BoldB({Color? color, double? fontSize}) {
    return GoogleFonts.quicksand(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle quicksand18BoldW({Color? color, double? fontSize}) {
    return GoogleFonts.quicksand(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.white,
    );
  }

  static TextStyle poppins16Regular({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle poppins16Bold({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.bold,
      color: color,
    );
  }

  static TextStyle poppins16SemiBoldButton({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle poppins14Regular({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 14,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle poppins14Bold({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 14,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle poppins12Regular({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 12,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle poppins12Bold({Color? color, double? fontSize}) {
    return GoogleFonts.poppins(
      fontSize: fontSize ?? 12,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle dividerText(Color? color) =>
      TextStyle(color: color ?? Colors.grey[600]);
}
