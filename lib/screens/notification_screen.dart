import 'package:flutter/material.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> _notifications = List.generate(20, (index) {
    final int num = index + 1;
    return {
      'name': 'User $num',
      'post': 'Post #$num Update',
      'description': 'Interacted with item #$num in your feed.',
      'timeAgo': '${num * 5}m ago',
      'isUnread': index < 4,
    };
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return NotificationItem(
            name: item['name'] as String,
            post: item['post'] as String,
            description: item['description'] as String,
            timeAgo: item['timeAgo'] as String,
            isUnread: item['isUnread'] as bool,
          );
        },
      ),
    );
  }
}