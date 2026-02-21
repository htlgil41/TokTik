import 'package:flutter/material.dart';
import 'package:flutter_multiple_loaders/flutter_multiple_loaders.dart';
import 'package:video_player/video_player.dart';

class VideoViewPlayer extends StatefulWidget {
  const VideoViewPlayer({
    super.key,
    required this.url,
    required this.tittle,
    required this.descriptionvideo,
    required this.likes,
    required this.commenst,
  });

  final String url;
  final String tittle;
  final String descriptionvideo;
  final int? likes;
  final int? commenst;

  @override
  State<VideoViewPlayer> createState() => _VideoViewPlayerState();
}

class _VideoViewPlayerState extends State<VideoViewPlayer> {
  bool isplay = true;
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(widget.url)
      ..setLooping(true)
      ..setVolume(1)
      ..play();
    _initializeVideoPlayerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Center(child: SpinnerLoader());
        }

        return GestureDetector(
          onDoubleTap: () {
            if (_controller.value.isPlaying) {
              setState(() {
                _controller.pause();
                isplay = false;
              });
              return;
            }

            setState(() {
              _controller.play();
              isplay = true;
            });
          },
          child: SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: Stack(
                  children: [
                    VideoPlayer(_controller),
                    isplay
                        ? Container()
                        : Center(
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(28, 255, 255, 255),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _controller.play();
                                    isplay = true;
                                  });
                                },
                                icon: Icon(Icons.play_circle_fill, size: 120),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
