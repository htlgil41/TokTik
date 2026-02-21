class VideoEntity {
  const VideoEntity({
    required this.url,
    required this.tittle,
    required this.descriptionvideo,
    this.likes = 0,
    this.commenst = 0,
  });

  final String url;
  final String tittle;
  final String descriptionvideo;
  final int? likes;
  final int? commenst;
}
