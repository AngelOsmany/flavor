import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/config/app_config.dart';

void main() {
  const config = AppConfig(
    appName: "Flavor Dev",
    flavor: "development",
    apiUrl: "https://jsonplaceholder.typicode.com/posts/1",
    environment: "DEV",
  );
  
  runApp(MyApp(config: config));
}