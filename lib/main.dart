import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_starter_template/config/localization/app_localization.dart';
import 'package:flutter_starter_template/template_app.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLocalization.init();
  await dotenv.load(fileName: ".env");
  runApp(
    AppLocalization.wrapper(
      const TemplateApp(),
    ),
  );
}
