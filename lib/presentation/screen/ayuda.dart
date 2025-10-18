import 'package:flutter/material.dart';

class Ayuda extends StatelessWidget {
  const Ayuda({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Pantalla de Ayuda',
        style: TextStyle(fontSize: 25),
      ),
    );
  }
}