import 'package:flutter/material.dart';
import 'screens/home_shell.dart';   // en lugar de inicio_screen.dart

void main() => runApp(const AppServiciosApp());

class AppServiciosApp extends StatelessWidget {
  const AppServiciosApp({super.key});

  @override
  Widget build(BuildContext context) {
    const semilla = Color(0xFF2F6DF6);
    return MaterialApp(
      title: 'App Servicios',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: semilla, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: semilla,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const HomeShell(),      // en lugar de InicioScreen()
    );
  }
}