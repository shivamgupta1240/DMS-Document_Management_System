import 'package:document_management_system/app/my_app/views/my_app.dart';
import 'package:flutter/material.dart';

import '/flavors/build_config.dart';
import '/flavors/env_config.dart';
import '/flavors/environment.dart';

void main() {
  EnvConfig devConfig = EnvConfig(
    appName: "TripAid",
    // baseUrl: "http://43.204.8.145:8001/",
    baseUrl: "https://api.tripaid.co.uk/",
    chatBaseUrl: "https://api.tripaid.co.uk/",
    // baseUrl: "http://43.204.8.145:4000/",
    shouldCollectCrashLog: true,
  );

  BuildConfig.instantiate(
    envType: Environment.DEVELOPMENT,
    envConfig: devConfig,
  );

  runApp(const MyApp());
}
