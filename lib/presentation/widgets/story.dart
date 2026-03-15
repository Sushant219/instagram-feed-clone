import 'package:flutter/material.dart';

class StoryList extends StatelessWidget {
  const StoryList({super.key});

  @override
  Widget build(BuildContext context) {

    final stories = List.generate(
      10,
          (index) => {
        "name": "user_$index",
        "image": "https://i.pravatar.cc/150?img=${index + 30}"
      },
    );

    return Container(
      height: 115,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: stories.length,
        itemBuilder: (context, index) {

          final story = stories[index];

          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 12 : 6,
              right: index == stories.length - 1 ? 12 : 6,
            ),
            child: _StoryItem(
              username: story["name"]!,
              imageUrl: story["image"]!,
              isYourStory: index == 0,
            ),
          );
        },
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {

  final String username;
  final String imageUrl;
  final bool isYourStory;

  const _StoryItem({
    required this.username,
    required this.imageUrl,
    required this.isYourStory,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        Stack(
          children: [

            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isYourStory
                    ? null
                    : const LinearGradient(
                  colors: [
                    Color(0xfffeda75),
                    Color(0xfffa7e1e),
                    Color(0xffd62976),
                    Color(0xff962fbf),
                    Color(0xff4f5bd5),
                  ],
                ),
              ),
              child: CircleAvatar(
                radius: 32,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 31,
                  backgroundImage: NetworkImage(imageUrl),
                ),
              ),
            ),

            if (isYourStory)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  height: 20,
                  width: 20,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue,
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              )
          ],
        ),

        const SizedBox(height: 5),

        SizedBox(
          width: 70,
          child: Text(
            isYourStory ? "Your story" : username,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        )
      ],
    );
  }
}