import 'package:flutter/material.dart';

class PantallaVacia extends StatelessWidget {
  final String titulo;
  const PantallaVacia(this.titulo, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Center(
        child: Text(
          '$titulo: en construcción',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}