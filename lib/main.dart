import 'package:flutter/material.dart';
import 'package:toktik/config/themes/main_theme.dart';
import 'package:toktik/presentations/screens/video_player/vide_player_screen.dart';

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
      home: Scaffold(body: VidePlayerScreen()),
    );
  }
}
