import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ramos_mobprog/constants.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  final String userName;
  final String message;
  final String date;

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.message,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: fbPrimary,
        child: const Icon(
          Icons.notifications,
          color: fbTextColorWhite,
        ),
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
    );
  }
}