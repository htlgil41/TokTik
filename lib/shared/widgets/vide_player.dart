import 'package:flutter/material.dart';
import 'package:flutter_multiple_loaders/flutter_multiple_loaders.dart';
import 'package:video_player/video_player.dart';

class VideoViewPlayer extends StatefulWidget {
  const VideoViewPlayer({super.key, required this.tittle});

  final String tittle;

  @override
  State<VideoViewPlayer> createState() => _VideoViewPlayerState();
}

class _VideoViewPlayerState extends State<VideoViewPlayer> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset("assets/")
      ..setLooping(true)
      ..setVolume(0)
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

        return Center(
          child: AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
        );
      },
    );
  }
}
