import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/config/app_config.dart';

void main() {
  // Por defecto, ejecutar el flavor DEV cuando se corre main.dart directamente
  const config = AppConfig(
    appName: "Flavor App",
    flavor: "development",
    apiUrl: "https://jsonplaceholder.typicode.com/posts/1",
    environment: "DEV",
  );
  
  runApp(MyApp(config: config));
}