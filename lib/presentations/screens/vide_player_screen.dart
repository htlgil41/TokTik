import 'package:flutter/material.dart';

class VidePlayerScreen extends StatelessWidget {
  const VidePlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      physics: ScrollPhysics(),
      scrollDirection: Axis.vertical,
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: [
              Colors.red,
              Colors.blueAccent,
              Colors.yellow,
              Colors.purpleAccent,
            ][index],
          ),
          child: Center(child: Text("Hola $index")),
        );
      },
    );
  }
}
