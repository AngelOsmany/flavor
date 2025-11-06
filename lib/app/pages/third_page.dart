import 'package:flutter/material.dart';
import '../config/app_config.dart';

class ThirdPage extends StatelessWidget {
  final AppConfig config;

  const ThirdPage({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${config.appName} - Tercera Página'),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, size: 60, color: Colors.amber),
            SizedBox(height: 20),
            Text(
              'Página de Configuración',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text('Flavor: ${config.flavor}'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('REGRESAR'),
            ),
          ],
        ),
      ),
    );
  }
}