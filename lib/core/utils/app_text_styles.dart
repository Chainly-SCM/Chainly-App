import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Theme/app_colors.dart';

class AppTextStyles {
  //--------------Lufga----------------

  static TextStyle fontH0({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: 'Lufga',
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 32.sp,
    );
  }

  static TextStyle fontH1({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: 'Lufga',
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 24.sp,
    );
  }

  static TextStyle fontH2({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: 'Lufga',
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 22.sp,
    );
  }

  static TextStyle fontH3({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: 'Lufga',
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 20.sp,
    );
  }

  static TextStyle fontRegular({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: 'Lufga',
      fontWeight: FontWeight.w400,
      fontSize: fontSize?.sp ?? 16.sp,
    );
  }

  //--------------Urbanist----------------
  static TextStyle body1({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: fontSize?.sp ?? 18.sp,
    );
  }

  static TextStyle body1Medium({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 18.sp,
    );
  }

  static TextStyle body1SemiBold({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: fontSize?.sp ?? 18.sp,
    );
  }

  static TextStyle body2({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: fontSize?.sp ?? 16.sp,
    );
  }

  static TextStyle body2SemiBold({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: fontSize?.sp ?? 16.sp,
    );
  }

  static TextStyle body3({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: fontSize?.sp ?? 14.sp,
    );
  }

  static TextStyle body3Medium({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 14.sp,
    );
  }

  static TextStyle body3SemiBold({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: fontSize?.sp ?? 14.sp,
    );
  }

  static TextStyle fontTagline({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: fontSize?.sp ?? 12.sp,
    );
  }

  static TextStyle fontTaglineMedium({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: fontSize?.sp ?? 12.sp,
    );
  }

  static TextStyle fontTiny({Color? color, double? fontSize}) {
    return TextStyle(
      color: color ?? Colors.black,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: fontSize?.sp ?? 10.sp,
    );
  }

  ///////////////////////old///////////////////
  static const TextStyle Title = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
    fontFamily: 'Lufga',
  );
  //App Text Styles

  static const TextStyle LoginTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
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
    fontWeight: FontWeight.w400,
    color: Colors.white,
  );

  static const TextStyle welcomeTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    fontFamily: 'Lufga',
  );

  static const TextStyle welcomeHome = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    fontFamily: 'Lufga',
  );
  // Urbanist Text Styles
  static TextStyle urbanist32Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 32,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist18Medium({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist14Medium({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 14,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist28Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 28,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist25Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 25,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist24Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 24,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist22Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 22,
      fontWeight: FontWeight.w400,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist23Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 23,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist20Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 20,
      fontWeight: FontWeight.normal,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist20Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 20,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist18Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.normal,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist18Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist18BoldWhite({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 18,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.white,
    );
  }

  static TextStyle urbanist16Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.normal,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist16Bold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist16SemiBold({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.w600,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist14Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 14,
      fontWeight: FontWeight.normal,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanistMedium500w({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 14,
      fontWeight: FontWeight.w400,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist12Regular({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 12,
      fontWeight: FontWeight.normal,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle urbanist12Medium({Color? color, double? fontSize}) {
    return GoogleFonts.urbanist(
      fontSize: fontSize ?? 12,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle dividerText(Color? color) =>
      TextStyle(color: color ?? Colors.grey[600]);
}
