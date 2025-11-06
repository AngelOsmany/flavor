import 'package:flutter/material.dart';
import '../config/app_config.dart';

class SecondPage extends StatelessWidget {
  final AppConfig config;

  const SecondPage({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${config.appName} - Segunda Página'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Esta es la segunda página',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text('Environment: ${config.environment}'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Regresar a la página anterior
                Navigator.pop(context);
              },
              child: Text('VOLVER A HOME'),
            ),
          ],
        ),
      ),
    );
  }
}