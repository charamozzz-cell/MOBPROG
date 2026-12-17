import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';
import 'package:ramos_mobprog/widgets/post_image.dart';
import 'package:ramos_mobprog/widgets/profile_avatar.dart';
import 'package:ramos_mobprog/widgets/like_button.dart';
import 'package:ramos_mobprog/widgets/comment_button.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.userName),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Card(
          margin: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Padding(
            padding: EdgeInsets.all(ScreenUtil().setSp(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ProfileAvatar(
                      radius: 22,
                      imagePath: widget.profileImageUrl,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: widget.date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(14),
                  color: Colors.black,
                ),
                if (widget.imageUrl.trim().isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  PostImage(imagePath: widget.imageUrl),
                ],
                SizedBox(height: ScreenUtil().setHeight(10)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    LikeButton(
                      numberOfLikes: _numOfLikes,
                      onPressed: () {
                        setState(() {
                          _numOfLikes++;
                        });
                      },
                    ),
                    CommentButton(
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}