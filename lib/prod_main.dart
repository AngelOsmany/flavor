import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/config/app_config.dart';

void main() {
  const config = AppConfig(
    appName: "Flavor Prod",
    flavor: "production", 
    apiUrl: "https://api.genderize.io?name=alex",
    environment: "PRODUCTION",
  );
  
  runApp(MyApp(config: config));
}