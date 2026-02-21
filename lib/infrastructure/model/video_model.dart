import 'package:toktik/domain/video_entity.dart';

class VideoModel {
  VideoModel.fromMap(Map<String, dynamic> data)
    : video = VideoEntity(
        url: data["urlVideo"],
        tittle: data["tile"],
        descriptionvideo: data["description"],
        likes: data["likes"],
        commenst: data["comments"],
      );

  final VideoEntity video;

  VideoEntity getEntity() {
    return video;
  }
}
