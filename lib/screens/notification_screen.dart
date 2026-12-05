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
      'name': 'Benedict Pascua',
      'post': 'Flutter Activity 4A',
      'description': 'Liked your post',
      'date': 'December 5, 2026',
      'numOfLikes': 2000,
      'imageUrl': 'https://picsum.photos/seed/notif1/600/400',
      'avatarImage': 'assets/images/Pascua_Avatar.jpg',
      'isNetworkImage': true,
    },
    {
      'name': 'Test User',
      'post': 'Test Post',
      'description': 'Description',
      'date': 'December 2024',
      'numOfLikes': 15,
      'imageUrl': '',
      'avatarImage': '',
      'isNetworkImage': true,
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
            date: item['date'] as String,
            numOfLikes: item['numOfLikes'] as int,
            imageUrl: item['imageUrl'] as String,
            avatarImage: item['avatarImage'] as String?,
            isNetworkImage: item['isNetworkImage'] as bool,
          );
        },
      ),
    );
  }
}