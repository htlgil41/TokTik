import 'package:flutter/material.dart';
import 'package:toktik/config/themes/main_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: MainTheme().theme(),
      home: Scaffold(body: Text("Hola")),
    );
  }
}
