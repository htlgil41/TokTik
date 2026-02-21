import 'package:flutter/material.dart';
import 'package:flutter_multiple_loaders/flutter_multiple_loaders.dart';

class SpinnerLoads extends StatelessWidget {
  const SpinnerLoads({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(),
      child: const RippleLoader(
        options: LoaderOptions(size: LoaderSize.extraLarge),
      ),
    );
  }
}
