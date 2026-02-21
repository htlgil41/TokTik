import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toktik/presentations/providers/video_provider.dart';
import 'package:toktik/presentations/screens/video_player/widgets/botones_video_player.dart';
import 'package:toktik/shared/widgets/spinner_loads.dart';
import 'package:toktik/shared/widgets/vide_player.dart';

class VidePlayerScreen extends StatelessWidget {
  const VidePlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final videosProvider = context.watch<VideoProvider>();
    final size = MediaQuery.of(context).size;
    return !videosProvider.isloading
        ? Center(child: SpinnerLoads())
        : PageView.builder(
            physics: ScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: videosProvider.videosLoaded.length,
            itemBuilder: (context, index) {
              final video = videosProvider.videosLoaded[index];
              return Stack(
                children: [
                  //Videos
                  SizedBox.expand(
                    child: VideoViewPlayer(
                      url: video.url,
                      tittle: video.tittle,
                      descriptionvideo: video.descriptionvideo,
                      likes: video.likes,
                      commenst: video.commenst,
                    ),
                  ),
                  // Gradiant
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.redAccent,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Color.fromARGB(151, 73, 73, 73),
                          ],
                        ),
                      ),
                    ),
                  ),
                  //Botones
                  Positioned(
                    right: 20,
                    bottom: (size.height * 0.5 / 1.399999),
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
                  //Descripcion
                  Positioned(
                    bottom: 10,
                    left: 0,
                    child: SizedBox(
                      height: size.height * 0.21,
                      width: size.width,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromARGB(36, 243, 243, 243),
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: SingleChildScrollView(
                          child: Text(
                            'Este es un ejemplo de un texto muy largo ' * 50,
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
  }
}
