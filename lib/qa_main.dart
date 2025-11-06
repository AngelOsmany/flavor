import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/config/app_config.dart';

void main() {
  const config = AppConfig(
    appName: "Flavor QA", 
    flavor: "quality-assurance",
    apiUrl: "https://api.agify.io?name=john",
    environment: "QA",
  );
  
  runApp(MyApp(config: config));
}