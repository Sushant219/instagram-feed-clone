import 'package:instacolone/data/models/post_model.dart';

class PostRepository {
  Future<List<PostModel>>fetchPosts (int page) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    return List.generate(10, (index){
      return PostModel(
          id: "post_${page}_$index",
          userName: "traveler_$index",
          userImage:
          "https://i.pravatar.cc/150?img=${index + page}",
          images: [
            "https://picsum.photos/500/600?random=${index + page}",
            "https://picsum.photos/500/600?random=${index + page + 20}",
            "https://picsum.photos/500/600?random=${index + page + 40}",
          ],
          caption: "Beautiful travel memory 🌍 #flutter #instagramClone",
      );
          });

  }
}