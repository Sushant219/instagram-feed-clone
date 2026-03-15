import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instacolone/presentation/widgets/zoomable_image.dart';

import '../../../data/models/post_model.dart';
import '../feed/bloc/feed_bloc.dart';
import '../feed/bloc/feed_event.dart';


class PostItem extends StatefulWidget {
  final PostModel post;

  const PostItem({super.key, required this.post});

  @override
  State<PostItem> createState() => _PostItemState();
}

class _PostItemState extends State<PostItem>
    with SingleTickerProviderStateMixin {

  final PageController _pageController = PageController();

  int currentPage = 0;

  bool _showHeart = false;

  late AnimationController _heartController;
  late Animation<double> _heartScale;
  late Animation<double> _heartOpacity;

  @override
  void initState() {
    super.initState();

    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _heartScale = Tween(begin: 0.7, end: 1.25).animate(
      CurvedAnimation(
        parent: _heartController,
        curve: Curves.easeOutBack,
      ),
    );

    _heartOpacity = Tween(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _heartController,
        curve: const Interval(0.4, 1),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _heartController.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    if (!widget.post.isLiked) {
      context.read<FeedBloc>().add(
        ToggleLike(widget.post.id),
      );
    }

    setState(() {
      _showHeart = true;
    });

    _heartController.forward(from: 0).then((_) {
      if (mounted) {
        setState(() {
          _showHeart = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        _buildHeader(),

        _buildCarousel(),

        _buildIndicator(),

        _buildActions(),

        _buildCaption(),

        const SizedBox(height: 18),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      child: Row(
        children: [

          CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage(widget.post.userImage),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              widget.post.userName,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),

          const Icon(Icons.more_vert),
        ],
      ),
    );
  }

  Widget _buildCarousel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 420,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.post.images.length,
            physics: const PageScrollPhysics(),
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return GestureDetector(
                onDoubleTap: _onDoubleTap,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ZoomableImage(
                        url: widget.post.images[index]),

                    if (_showHeart)
                      FadeTransition(
                        opacity: _heartOpacity,
                        child: ScaleTransition(
                          scale: _heartScale,
                          child: const Icon(
                            Icons.favorite,
                            color: Colors.redAccent,
                            size: 110,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          widget.post.images.length,
              (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: currentPage == index ? 18 : 6,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? Colors.blue
                    : Colors.black12,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: [

          IconButton(
            icon: Icon(
              widget.post.isLiked
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: widget.post.isLiked
                  ? Colors.red
                  : Colors.black87,
            ),
            onPressed: () {
              context.read<FeedBloc>()
                  .add(ToggleLike(widget.post.id));
            },
          ),

          IconButton(
            icon: const FaIcon(
              FontAwesomeIcons.comment,
              size: 22,
              color: Colors.black87,
            ),
            onPressed: () => _showSnack(context),
          ),

          IconButton(
            icon: const FaIcon(
              FontAwesomeIcons.paperPlane,
              size: 21,
              color: Colors.black87,
            ),
            onPressed: () => _showSnack(context),
          ),

          const Spacer(),

          IconButton(
            icon: Icon(
              widget.post.isSaved
                  ? Icons.bookmark
                  : Icons.bookmark_border,
              color: Colors.black87,
            ),
            onPressed: () {
              context.read<FeedBloc>()
                  .add(ToggleSave(widget.post.id));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCaption() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "${widget.post.userName} ",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            TextSpan(
              text: widget.post.caption,
              style: const TextStyle(
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Instagram-style subtle toast
  void _showSnack(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          backgroundColor: Colors.black.withOpacity(.9),
          margin: const EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: 30,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration: const Duration(milliseconds: 1600),
          content: const Text(
            "Feature not implemented",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              letterSpacing: .2,
            ),

          ),
        ),
      );
  }
}