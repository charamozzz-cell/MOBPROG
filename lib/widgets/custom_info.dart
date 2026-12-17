import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const CustomInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.grey,
        size: ScreenUtil().setSp(24),
      ),
      title: CustomText(
        text: title,
        fontSize: ScreenUtil().setSp(13),
        color: Colors.grey,
      ),
      subtitle: CustomText(
        text: value,
        fontSize: ScreenUtil().setSp(15),
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}