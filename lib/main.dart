import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_sizes.dart';
import 'package:somali_web/data/services/init_service.dart';
import 'package:somali_web/routes/app_routes.dart';
import 'bindings/app_bindings.dart';
import 'module/app_init.dart';
import 'routes/app_pages.dart';

Future main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    try {
      await dotenv.load(fileName: ".env");
      log("✅ .env loaded");
    } catch (e) {
      log("❌ Error loading .env: $e");
    }

    WidgetsFlutterBinding.ensureInitialized();
    await AppInit().init();
    await InitService().onInit();
    runApp(const MyApp());
  }, (error, stack) {});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    return GetMaterialApp(
      title: 'Somali Polls',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialBinding: AppBindings(),
      initialRoute: AppRoutes.initial,
      getPages: AppPages.routes,
    );
  }
}
