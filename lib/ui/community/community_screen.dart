import 'package:flutter/material.dart';
import 'add_community_post_screen.dart';

class CommunityScreen extends StatelessWidget {
  static const routeName = '/community';
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eco Community'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CommunityPost(
            user: 'Afsar Azam',
            avatarColor: Colors.green,
            content: 'Just finished my first compost batch! 🌱 Anyone want to swap veggies?',
            image: 'assets/illustrations/compost.png',
            likes: 12,
            comments: 3,
          ),
          _CommunityPost(
            user: 'EcoHero15',
            avatarColor: Colors.teal,
            content: 'Tomato plants are thriving thanks to GreenLoop tips! 🍅',
            image: 'assets/illustrations/plants.png',
            likes: 8,
            comments: 1,
          ),
          // Add more posts or fetch from Firestore
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add_comment),
        tooltip: 'Share a post',
        onPressed: () {
          Navigator.pushNamed(context, AddCommunityPostScreen.routeName);
        },
      ),
    );
  }
}

class _CommunityPost extends StatelessWidget {
  final String user;
  final Color avatarColor;
  final String content;
  final String image;
  final int likes;
  final int comments;
  const _CommunityPost({
    required this.user,
    required this.avatarColor,
    required this.content,
    required this.image,
    required this.likes,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: avatarColor,
                  child: Text(user[0]),
                ),
                const SizedBox(width: 12),
                Text(user, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            Text(content, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(image, height: 120, fit: BoxFit.cover),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.thumb_up, color: Colors.green, size: 20),
                const SizedBox(width: 4),
                Text('$likes'),
                const SizedBox(width: 16),
                Icon(Icons.comment, color: Colors.teal, size: 20),
                const SizedBox(width: 4),
                Text('$comments'),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.bookmark_border),
                  onPressed: () {},
                  tooltip: 'Save',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
