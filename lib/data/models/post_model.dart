class PostModel {
  final String id;
  final String userName;
  final String userImage;
  final List<String> images;
  final String caption;

  bool isLiked;
  bool isSaved;

  PostModel({
    required this.id,
    required this.userName,
    required this.userImage,
    required this.images,
    required this.caption,
    this.isLiked = false,
    this.isSaved = false,
  });
}