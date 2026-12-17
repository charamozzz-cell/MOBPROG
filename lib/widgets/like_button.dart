import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ramos_mobprog/constants.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';

class LikeButton extends StatelessWidget {
  final int numberOfLikes;
  final VoidCallback? onPressed;

  const LikeButton({
    super.key,
    required this.numberOfLikes,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const Icon(
        Icons.thumb_up,
        color: fbPrimary,
      ),
      label: CustomText(
        text: numberOfLikes.toString(),
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}