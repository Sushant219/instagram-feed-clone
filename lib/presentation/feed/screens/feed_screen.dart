import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instacolone/presentation/widgets/bottom_bar.dart';

import '../../widgets/post_item.dart';
import '../../widgets/shimmer_post.dart';
import '../../widgets/story.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {

  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<FeedBloc>().add(LoadInitialFeed());

    _controller.addListener(_onScroll);
  }

  void _onScroll() {

    if (_controller.position.maxScrollExtent -
        _controller.offset <= 400) {

      context.read<FeedBloc>().add(LoadMoreFeed());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      bottomNavigationBar: const InstaBottomBar(),
      body: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {

          if (state.isLoading) {
            return _buildShimmerList();
          }

          return ListView.builder(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            itemCount: state.posts.length + 2,
            itemBuilder: (context, index) {

              if (index == 0) {
                return const StoryList();
              }

              if (index <= state.posts.length) {
                final post = state.posts[index - 1];
                return PostItem(post: post);
              }

              if (state.isPaginationLoading) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              return const SizedBox();
            },
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,

      /// LEFT
      leading: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: FaIcon(
          FontAwesomeIcons.plus,
          size: 24,
        ),
      ),

      /// CENTER (LOGO + ARROW CLOSE)
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/instagram-logo-font.png',
            height: 30,
          ),

          const SizedBox(width: 2),

          const Icon(
            Icons.keyboard_arrow_down,
            size: 22,
          ),
        ],
      ),

      /// RIGHT
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 12),
          child: Icon(
            Icons.favorite_border,
            size: 26,
          ),
        ),
      ],
    );
  }
  Widget _buildShimmerList() {

    return ListView.builder(
      itemCount: 5,
      itemBuilder: (_, __) => const ShimmerPost(),
    );
  }
}