import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  final double radius;
  final String imagePath;

  const ProfileAvatar({
    super.key,
    this.radius = 20,
    this.imagePath = 'assets/images/avatar.jpg',
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: AssetImage(imagePath),
    );
  }
}
