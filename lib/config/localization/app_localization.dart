import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppLocalization {
  AppLocalization._();

  static const supportedLocales = [
    Locale('en'),
    Locale('ar'),
  ];

  static const fallbackLocale = Locale('en');
  static const startLocale = Locale('en');

  static const path = 'assets/translations';

  static Future<void> init() async {
    await EasyLocalization.ensureInitialized();
  }

  static EasyLocalization wrapper(Widget child) {
    return EasyLocalization(
      supportedLocales: supportedLocales,
      fallbackLocale: fallbackLocale,
      startLocale: startLocale,
      path: path,
      child: child,
    );
  }
}
