import 'package:flutter/material.dart';

class VidePlayer extends StatelessWidget {
  const VidePlayer({super.key, required this.tittle});

  final String tittle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.grey),
      child: Center(child: Text(tittle)),
    );
  }
}
