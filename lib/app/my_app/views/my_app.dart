import 'package:document_management_system/app/bindings/initial_binding.dart';
import 'package:document_management_system/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '/flavors/build_config.dart';
import '/flavors/env_config.dart';
import '../../core/values/app_themes.dart';
import '../../modules/theme/theme_controller.dart';
import '../bindings/my_app_bindings.dart';

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final EnvConfig _envConfig = BuildConfig.instance.config;
  late ThemeController _themeController;

  @override
  void initState() {
    MyAppBindings().dependencies();
    _themeController = Get.find<ThemeController>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 1028),
      builder: (_, __) => Obx(
        () => GetMaterialApp(
          title: _envConfig.appName,
          initialRoute: AppPages.INITIAL,
          initialBinding: InitialBinding(),
          getPages: AppPages.routes,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: _themeController.currentThemeMode.value,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
