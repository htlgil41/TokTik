import 'package:flutter/material.dart';
import 'package:toktik/presentations/screens/video_player/widgets/botones_video_player.dart';
import 'package:toktik/shared/widgets/vide_player.dart';

class VidePlayerScreen extends StatelessWidget {
  const VidePlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return PageView.builder(
      physics: ScrollPhysics(),
      scrollDirection: Axis.vertical,
      itemCount: 4,
      itemBuilder: (context, index) {
        return Stack(
          children: [
            //Videos
            SizedBox.expand(child: VidePlayer()),

            // Gradiant

            //Descripcion

            //Botones
            Positioned(
              right: 20,
              bottom: (size.height * 0.5) / 5,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(20, 254, 254, 254),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.all(8),
                  child: BotonesVideoPlayer(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
