import 'package:chainly/core/Theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Small helper that returns a centered CupertinoActivityIndicator with the
/// app primary color. Kept here for convenience; move to a shared helpers file
/// if you want to reuse across the app.
Widget centeredCupertinoLoader({Color? color, double size = 40}) {

  return Center(
    child: SizedBox(
      width: size,
      height: size,
      child: CupertinoActivityIndicator(
        color: color ?? AppColors.primary,
        radius: size / 2,
      ),
    ),
  );
}
