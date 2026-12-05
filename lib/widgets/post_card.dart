import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pascua_mobprog/constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'post_image.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? postImage;
  final String? avatarImage;
  final bool isNetworkImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.postImage,
    this.avatarImage,
    this.isNetworkImage = true,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
  }

  Widget _buildAvatar({double radius = 18}) {
    if (widget.avatarImage != null && widget.avatarImage!.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(radius),
        backgroundColor: fbLightPrimary,
        backgroundImage: widget.isNetworkImage
            ? NetworkImage(widget.avatarImage!) as ImageProvider
            : AssetImage(widget.avatarImage!),
      );
    }
    return CircleAvatar(
      radius: ScreenUtil().setSp(radius),
      backgroundColor: fbPrimary,
      child: Icon(
        Icons.person,
        color: Colors.white,
        size: ScreenUtil().setSp(radius),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    Color iconColor = fbDarkPrimary,
    Color textColor = fbDarkPrimary,
    required VoidCallback onPressed,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: iconColor,
        size: ScreenUtil().setSp(18),
      ),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: textColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: widget.userName,
                postContent: widget.postContent,
                date: widget.date,
                numOfLikes: _likesCount,
                imageUrl: widget.hasImage ? (widget.postImage ?? '') : '',
                profileImageUrl: widget.avatarImage ?? '',
                isNetworkImage: widget.isNetworkImage,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildAvatar(radius: 18),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              if (widget.hasImage)
                PostImage(
                  imagePath: widget.postImage ?? 'assets/images/iron_man.jpg',
                  isNetwork: widget.isNetworkImage,
                ),
              Divider(color: Colors.grey[300]),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionButton(
                    icon: Icons.thumb_up,
                    label: '$_likesCount',
                    iconColor: _isLiked ? fbPrimary : fbDarkPrimary,
                    textColor: _isLiked ? fbPrimary : fbDarkPrimary,
                    onPressed: _toggleLike,
                  ),
                  _buildActionButton(
                    icon: Icons.comment,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  _buildActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                children: [
                  _buildAvatar(radius: 14),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setWidth(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(28),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(14)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}