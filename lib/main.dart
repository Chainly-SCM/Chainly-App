import 'package:chainly/chainly_app.dart';
import 'package:chainly/config/cache/cache_const.dart';
import 'package:chainly/config/cache/cache_helper.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();



  await CacheHelper.init();
  await checkLoginStatus();
  await setupGetIt();
  await ScreenUtil.ensureScreenSize();

  runApp(const ChainlyApp());
}

checkLoginStatus() async {
  String? token = await CacheHelper.getSecureData(
    key: CacheConstants.userToken,
  );
  if (token != null && token.isNotEmpty) {
    isLoggedIn = true;
  } else {
    isLoggedIn = false;
  }
}