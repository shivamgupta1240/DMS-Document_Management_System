import 'package:flutter/material.dart';

import '/flavors/build_config.dart';
import '/flavors/env_config.dart';
import '/flavors/environment.dart';
import 'app/my_app/views/my_app.dart';

void main() {
  EnvConfig prodConfig = EnvConfig(
    appName: "TripAid",
    baseUrl: "https://api.tripaid.co.uk/",
    // baseUrl: "http://43.204.8.145:8001/",
    chatBaseUrl: "https://api.tripaid.co.uk/",
    // baseUrl: "http://43.204.8.145:4000/",
    shouldCollectCrashLog: true,
  );

  BuildConfig.instantiate(
    envType: Environment.PRODUCTION,
    envConfig: prodConfig,
  );

  runApp(const MyApp());
}
