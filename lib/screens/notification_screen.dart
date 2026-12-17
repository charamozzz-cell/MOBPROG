import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ramos_mobprog/constants.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  final String userName;
  final String message;
  final String date;
  final String profile;

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.message,
    required this.date,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: fbPrimary,
          backgroundImage: AssetImage(profile), // <-- Ginamit na dito ang profile picture
        ),
        title: CustomText(
          text: userName,
          fontSize: ScreenUtil().setSp(16),
          color: fbDarkPrimary,
          fontWeight: FontWeight.w700,
          fontFamily: 'Frutiger',
        ),
        subtitle: CustomText(
          text: '$message • $date',
          fontSize: ScreenUtil().setSp(13),
          color: fbDarkPrimary,
          fontFamily: 'Frutiger',
        ),
      ),
    );
  }
}