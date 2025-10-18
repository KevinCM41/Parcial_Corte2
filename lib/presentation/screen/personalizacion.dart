import 'package:flutter/material.dart';

class Personalizacion extends StatelessWidget {
  const Personalizacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Pantalla de Personalización',
        style: TextStyle(fontSize: 25),
      ),
    );
  }
}