import 'package:flutter/material.dart';
import 'package:toktik/domain/video_entity.dart';
import 'package:toktik/infrastructure/model/video_model.dart';
import 'package:toktik/shared/data/data_videos.dart';

class VideoProvider extends ChangeNotifier {
  bool isloading = false;
  List<VideoEntity> videosLoaded = [];

  Future<void> loadsVideos() async {
    //await Future.delayed(const Duration(seconds: 3));
    final List<VideoEntity> videos = listVideoData
        .map((element) => VideoModel.fromMap(element).getEntity())
        .toList();
    videosLoaded.addAll(videos);

    isloading = true;
    notifyListeners();
  }
}
