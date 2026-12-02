import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = [
      {
        'userName': 'Steve Rogers',
        'postContent': 'I can do this all day! #AvengersAssemble',
        'date': '2 hours ago',
        'numOfLikes': 10,
        'hasImage': false,
        'postImage': '',
        'avatarImage': 'https://api.dicebear.com/9.x/avataaars/png?seed=Steve',
        'isNetworkImage': true,
      },
      {
        'userName': 'Tony Stark',
        'postContent': 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
        'date': 'December 1, 2023',
        'numOfLikes': 3000,
        'hasImage': true,
        'postImage': 'assets/images/iron_man.jpg',
        'avatarImage': 'assets/images/iron_man.jpg',
        'isNetworkImage': false,
      },
      {
        'userName': 'Benedict Pascua',
        'postContent': 'Testing empty avatar fallback on newsfeed!',
        'date': '5 hours ago',
        'numOfLikes': 45,
        'hasImage': true,
        'postImage': 'https://picsum.photos/seed/flutterpost/600/400',
        'avatarImage': '',
        'isNetworkImage': true,
      },
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          date: post['date'] as String,
          numOfLikes: post['numOfLikes'] as int,
          hasImage: post['hasImage'] as bool,
          postImage: post['postImage'] as String,
          avatarImage: post['avatarImage'] as String,
          isNetworkImage: post['isNetworkImage'] as bool,
        );
      },
    );
  }
}