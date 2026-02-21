import 'package:flutter/material.dart';
import 'package:toktik/helpers/format_number.dart';

class BotonesVideoPlayer extends StatelessWidget {
  const BotonesVideoPlayer({
    super.key,
    required this.comments,
    required this.likes,
  });

  final int likes;
  final int comments;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 25,
      children: [
        Column(
          spacing: 8,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: const Color.fromARGB(189, 55, 55, 55),
              ),
              child: IconButton(
                onPressed: () {},
                padding: EdgeInsets.all(20),
                icon: const Icon(Icons.favorite_sharp),
                color: Colors.redAccent,
                autofocus: true,
              ),
            ),
            Text(formateHuman(likes)),
          ],
        ),
        Column(
          spacing: 8,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: const Color.fromARGB(189, 55, 55, 55),
              ),
              child: IconButton(
                onPressed: () {},
                padding: EdgeInsets.all(20),
                icon: const Icon(Icons.mode_comment),
                color: const Color.fromARGB(255, 36, 153, 255),
                autofocus: true,
              ),
            ),
            Text(formateHuman(comments)),
          ],
        ),
        Column(
          spacing: 8,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: const Color.fromARGB(189, 55, 55, 55),
              ),
              child: IconButton(
                onPressed: () {},
                padding: EdgeInsets.all(20),
                icon: const Icon(Icons.share),
                color: const Color.fromRGBO(56, 248, 255, 1),
                autofocus: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
