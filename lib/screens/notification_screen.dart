import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final notifications = [
    {
      'name': 'Captain America',
      'post': 'Language Tony!',
      'description': 'Liked your photo (Network Image)',
      'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=User1',
      'isNetworkImage': true,
    },
    {
      'name': 'Spider-Man',
      'post': 'Mr. Stark notice me!',
      'description': 'Commented on your post (Asset Image)',
      'avatarImage': 'assets/images/iron_man.jpg',
      'isNetworkImage': false,
    },
    {
      'name': 'Victor Von Doom',
      'post': 'I... Am... Doom!',
      'description': 'Shared your post (Empty Fallback)',
      'avatarImage': '',
      'isNetworkImage': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return CustomInfo(
            name: item['name'] as String,
            post: item['post'] as String,
            description: item['description'] as String,
            avatarImage: item['avatarImage'] as String,
            isNetworkImage: item['isNetworkImage'] as bool,
          );
        },
      ),
    );
  }
}