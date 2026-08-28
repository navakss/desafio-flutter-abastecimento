import 'package:flutter/material.dart';
import 'pages/splash.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool temaEscuro = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: temaEscuro ? ThemeMode.dark : ThemeMode.light,
      home: Splash(
        temaEscuro: temaEscuro,
        trocarTema: () {
          setState(() {
            temaEscuro = !temaEscuro;
          });
        },
      ),
    );
  }
}
