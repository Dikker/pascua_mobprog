import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
    this.isNetworkImage = true,
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          (atProfiles)
              ? print('Navigating to profile of $name')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: avatarImage ?? '',
                      isNetworkImage: isNetworkImage,
                    ),
                  ),
                );
        },
        child: Row(
          children: [
            (avatarImage != null && avatarImage!.isNotEmpty)
                ? CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    backgroundImage: isNetworkImage
                        ? NetworkImage(avatarImage!) as ImageProvider
                        : AssetImage(avatarImage!),
                  )
                : const Icon(Icons.person),
            SizedBox(width: ScreenUtil().setSp(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: fbDarkPrimary,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: fbDarkPrimary,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                  fontStyle: FontStyle.italic,
                ),
                if (date.isNotEmpty)
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}