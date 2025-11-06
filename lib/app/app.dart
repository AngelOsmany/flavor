import 'package:flutter/material.dart';
import 'config/app_config.dart';
import 'home_page.dart';

class MyApp extends StatelessWidget {
  final AppConfig config;

  const MyApp({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: config.appName,
      theme: ThemeData(
        primarySwatch: _getColorByFlavor(config.flavor),
      ),
      home: HomePage(config: config),
      debugShowCheckedModeBanner: false,
    );
  }

  MaterialColor _getColorByFlavor(String flavor) {
    switch (flavor) {
      case 'development':
        return Colors.blue;
      case 'quality-assurance':
        return Colors.orange;
      case 'production':
        return Colors.green;
      default:
        return Colors.blue;
    }
  }
}