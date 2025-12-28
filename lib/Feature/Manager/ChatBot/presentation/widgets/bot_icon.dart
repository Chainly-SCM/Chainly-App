 import 'package:chainly/core/Theme/app_images.dart';
import 'package:flutter/material.dart';

Widget botIcon() {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: 20,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Image.asset(AppImages.ai, fit: BoxFit.contain),
      ),
    );
  }
