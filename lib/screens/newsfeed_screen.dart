import 'package:flutter/material.dart';

class PostItem {
  final String author;
  final String date;
  final String content;
  final int likes;
  final int comments;
  final bool hasPlaceholder;

  const PostItem({
    required this.author,
    required this.date,
    required this.content,
    required this.likes,
    required this.comments,
    required this.hasPlaceholder,
  });
}

class NewsfeedScreen extends StatelessWidget {
  NewsfeedScreen({super.key});

  final List<PostItem> _posts = List.generate(10, (index) {
    final int num = index + 1;
    return PostItem(
      author: 'Member $num',
      date: 'Nov ${10 + num}, 2026',
      content: 'Sharing progress and updates for post #$num.',
      likes: num * 12,
      comments: num * 3,
      hasPlaceholder: num.isEven, // Even posts show a placeholder; odd posts don't
    );
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.author,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          post.date,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  post.content,
                  style: const TextStyle(fontSize: 14),
                ),
                if (post.hasPlaceholder) ...[
                  const SizedBox(height: 10),
                  Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Icon(Icons.image, size: 48, color: Colors.grey),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${post.likes} Likes'),
                    Text('${post.comments} Comments'),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}