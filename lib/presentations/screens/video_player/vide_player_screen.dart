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
                  SizedBox.expand(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 12, 12, 12),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            const Color.fromARGB(17, 242, 242, 242),
                          ],
                        ),
                      ),
                    ),
                  ),
                  //Videos
                  SizedBox.expand(
                    child: VideoViewPlayer(
                      url: video.url,
                      tittle: video.tittle,
                      descriptionvideo: video.descriptionvideo,
                    ),
                  ),
                  // Gradiant
                  //Botones
                  Positioned(
                    right: 10,
                    bottom: 15,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(189, 55, 55, 55),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Padding(
                        padding: EdgeInsetsGeometry.all(8),
                        child: BotonesVideoPlayer(
                          likes: video.likes ?? 0,
                          comments: video.commenst ?? 0,
                        ),
                      ),
                    ),
                  ),
                  //Descripcion
                  Positioned(
                    bottom: 15,
                    left: 10,
                    child: SizedBox(
                      height: 110,
                      width: size.width * 0.7,
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(189, 55, 55, 55),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: SingleChildScrollView(
                          child: Text(
                            video.descriptionvideo,
                            textAlign: TextAlign.start,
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
