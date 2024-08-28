import 'package:document_management_system/app/my_app/views/my_app.dart';
import 'package:document_management_system/flavors/build_config.dart';
import 'package:document_management_system/flavors/env_config.dart';
import 'package:document_management_system/flavors/environment.dart';
import 'package:flutter/material.dart';

void main() {
  EnvConfig prodConfig = EnvConfig(
    appName: "Share Docs",
    baseUrl: "https://api/",
    chatBaseUrl: "https://api/",
    shouldCollectCrashLog: true,
  );

  BuildConfig.instantiate(
    envType: Environment.PRODUCTION,
    envConfig: prodConfig,
  );

  runApp(const MyApp());
}
