import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerPost extends StatelessWidget {
  const ShimmerPost({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              child: Row(
                children: [
                  const CircleAvatar(radius: 16),
                  const SizedBox(width: 10),
                  Container(
                    height: 10,
                    width: 120,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            /// IMAGE
            Container(
              height: 420,
              color: Colors.white,
            ),

            const SizedBox(height: 10),

            /// ACTION ROW
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Container(height: 24, width: 24, color: Colors.white),
                  const SizedBox(width: 14),
                  Container(height: 24, width: 24, color: Colors.white),
                  const SizedBox(width: 14),
                  Container(height: 24, width: 24, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// CAPTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 10, width: 200, color: Colors.white),
                  const SizedBox(height: 6),
                  Container(height: 10, width: 260, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}