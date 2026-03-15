import 'package:bloc/bloc.dart';

import '../../../data/repositories/post_repository.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {

  final PostRepository repository;

  FeedBloc(this.repository) : super(FeedState.initial()) {

    on<LoadInitialFeed>(_loadInitial);
    on<LoadMoreFeed>(_loadMore);
    on<ToggleLike>(_toggleLike);
    on<ToggleSave>(_toggleSave);
  }

  Future<void> _loadInitial(
      LoadInitialFeed event,
      Emitter<FeedState> emit,
      ) async {

    emit(state.copyWith(
      isLoading: true,
    ));

    final posts = await repository.fetchPosts(1);

    emit(state.copyWith(
      posts: posts,
      isLoading: false,
      page: 2,
    ));
  }

  Future<void> _loadMore(
      LoadMoreFeed event,
      Emitter<FeedState> emit,
      ) async {

    if (state.isPaginationLoading) return;

    emit(state.copyWith(isPaginationLoading: true));

    final newPosts =
    await repository.fetchPosts(state.page);

    emit(
      state.copyWith(
        posts: [...state.posts, ...newPosts],
        isPaginationLoading: false,
        page: state.page + 1,
      ),
    );
  }

  void _toggleLike(
      ToggleLike event,
      Emitter<FeedState> emit,
      ) {

    final updated = state.posts.map((p) {
      if (p.id == event.postId) {
        p.isLiked = !p.isLiked;
      }
      return p;
    }).toList();

    emit(state.copyWith(posts: updated));
  }

  void _toggleSave(
      ToggleSave event,
      Emitter<FeedState> emit,
      ) {

    final updated = state.posts.map((p) {
      if (p.id == event.postId) {
        p.isSaved = !p.isSaved;
      }
      return p;
    }).toList();

    emit(state.copyWith(posts: updated));
  }
}