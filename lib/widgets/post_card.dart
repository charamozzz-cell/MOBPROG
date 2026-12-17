import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ramos_mobprog/constants.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';
import 'package:ramos_mobprog/widgets/post_image.dart';
import 'package:ramos_mobprog/widgets/profile_avatar.dart';
import 'package:ramos_mobprog/widgets/like_button.dart';
import 'package:ramos_mobprog/widgets/comment_button.dart';
import 'package:ramos_mobprog/screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String avatarPath;
  final String? postImagePath;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.avatarPath,
    this.postImagePath,
    this.numOfLikes,
    this.hasImage,
  });

  void _openDetailScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes ?? 0,
          imageUrl: hasImage == true ? postImagePath ?? '' : '',
          profileImageUrl: avatarPath,
        ),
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
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => _openDetailScreen(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ProfileAvatar(
                        radius: 20,
                        imagePath: avatarPath,
                      ),
                      SizedBox(width: screenUtilWidth),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: userName,
                            fontSize: screenUtilFontUserNameSize,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: date,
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
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: postContent,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  if (hasImage == true && postImagePath != null)
                    PostImage(imagePath: postImagePath),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LikeButton(
                  numberOfLikes: numOfLikes ?? 0,
                  onPressed: () {},
                ),
                CommentButton(
                  onPressed: () {},
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.redo,
                    color: fbDarkPrimary,
                  ),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                ProfileAvatar(
                  radius: 15,
                  imagePath: avatarPath,
                ),
                SizedBox(width: screenUtilWidth),
              ],
            ),
          ],
        ),
      ),
    );
  }
}