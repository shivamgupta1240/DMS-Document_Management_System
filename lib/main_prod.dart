import 'package:flutter/material.dart';

import '/flavors/build_config.dart';
import '/flavors/env_config.dart';
import '/flavors/environment.dart';
import 'app/my_app/views/my_app.dart';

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
