import 'package:flutter/material.dart';
import 'category_tag.dart';

class VideoCard extends StatelessWidget {
  final String? imageUrl;
  final String duration;
  final String category;
  final String title;
  final String? youtubeUrl;
  final Color categoryBackgroundColor;
  final Color categoryTextColor;
  final VoidCallback? onTap;

  const VideoCard({
    Key? key,
    this.imageUrl,
    required this.duration,
    required this.category,
    required this.title,
    this.youtubeUrl,
    this.categoryBackgroundColor = const Color(0xFFEFEFFF),
    this.categoryTextColor = const Color(0xFF635BFF),
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 260, // Fixed width for horizontal scrolling
        margin: const EdgeInsets.only(right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail
            Stack(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B), // Dark fallback color
                    borderRadius: BorderRadius.circular(16.0),
                    image: imageUrl != null
                        ? DecorationImage(
                            image: NetworkImage(imageUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                ),
                // Duration Badge
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                    child: Text(
                      duration,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Category
            CategoryTag(
              text: category,
              backgroundColor: categoryBackgroundColor,
              textColor: categoryTextColor,
            ),
            const SizedBox(height: 8),
            // Title
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
