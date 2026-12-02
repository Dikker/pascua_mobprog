import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
    this.isNetworkImage = false,
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          avatarImage.isNotEmpty
              ? CircleAvatar(
                  radius: ScreenUtil().setSp(20),
                  backgroundColor: fbLightPrimary,
                  backgroundImage: isNetworkImage
                      ? NetworkImage(avatarImage) as ImageProvider
                      : AssetImage(avatarImage),
                )
              : CircleAvatar(
                  radius: ScreenUtil().setSp(20),
                  backgroundColor: fbPrimary,
                  child: Icon(
                    Icons.person,
                    color: fbTextColorWhite,
                    size: ScreenUtil().setSp(20),
                  ),
                ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}