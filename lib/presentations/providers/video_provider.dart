import 'package:flutter/material.dart';
import 'package:toktik/shared/data/data_videos.dart';

class VideoProvider extends ChangeNotifier {
  bool isloading = false;
  List<Map<String, dynamic>> videosLoaded = listVideoData;

  Future<void> loadsVideos() async {
    await Future.delayed(const Duration(seconds: 3));

    isloading = true;
    notifyListeners();
  }
}
