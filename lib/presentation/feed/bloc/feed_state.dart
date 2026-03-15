import 'package:instacolone/data/models/post_model.dart';

class FeedState {

  final List<PostModel> posts;
  final bool isLoading;
  final bool isPaginationLoading;
  final int page;

  FeedState({
    required this.posts,
    required this.isLoading,
    required this.isPaginationLoading,
    required this.page,
  });

  factory FeedState.initial() {
    return FeedState(
      posts: [],
      isLoading: true,
      isPaginationLoading: false,
      page: 1,
    );
  }

  FeedState copyWith({
    List<PostModel>? posts,
    bool? isLoading,
    bool? isPaginationLoading,
    int? page,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      isPaginationLoading:
      isPaginationLoading ?? this.isPaginationLoading,
      page: page ?? this.page,
    );
  }
}