import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instacolone/presentation/feed/bloc/feed_event.dart';
import 'package:instacolone/presentation/feed/screens/feed_screen.dart';

import '../feed/bloc/feed_bloc.dart';

class InstaBottomBar extends StatelessWidget {
  const InstaBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      decoration: BoxDecoration(
        //color: Colors.black,
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(.15),
            width: .4,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            /// HOME
            IconButton(
              onPressed: (){
                context.read<FeedBloc>().add(LoadMoreFeed());
              },
              icon: const FaIcon(
                FontAwesomeIcons.house,
                size: 24,
              ),
            ),

            /// REELS
            IconButton(
              splashRadius: 22,
              onPressed: () => _showSnack(context),
              icon: const FaIcon(
                FontAwesomeIcons.youtube,
                size: 26,
              ),
            ),

            /// SHARE
            IconButton(
              splashRadius: 22,
              onPressed: () => _showSnack(context),
              icon: const FaIcon(
                FontAwesomeIcons.paperPlane,
                size: 24,
              ),
            ),

            /// SEARCH
            IconButton(
              splashRadius: 22,
              onPressed: () => _showSnack(context),
              icon: const FaIcon(
                FontAwesomeIcons.magnifyingGlass,
                size: 26,
              ),
            ),

            /// PROFILE
            const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/150?img=12",
              ),
            ),
          ],
        ),
      ),
    );
  }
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