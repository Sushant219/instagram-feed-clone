abstract class FeedEvent {}

class LoadInitialFeed extends FeedEvent{}

class LoadMoreFeed extends FeedEvent{}

class ToggleLike extends FeedEvent{
  final String postId;

  ToggleLike(this.postId);
}

class ToggleSave extends FeedEvent{
  final String postId;

  ToggleSave(this.postId);
}