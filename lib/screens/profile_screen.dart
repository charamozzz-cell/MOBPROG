import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ramos_mobprog/constants.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';
import 'package:ramos_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0; // 0 = Posts, 1 = About, 2 = Photos

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Cover Photo at Profile Avatar
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                width: double.infinity,
                height: ScreenUtil().setHeight(150),
                color: fbDarkPrimary,
                child: const Center(
                  child: Icon(
                    Icons.camera_alt,
                    color: fbTextColorWhite,
                    size: 30,
                  ),
                ),
              ),
              Positioned(
                bottom: -ScreenUtil().setHeight(45),
                child: CircleAvatar(
                  radius: ScreenUtil().setWidth(50),
                  backgroundColor: fbTextColorWhite,
                  child: CircleAvatar(
                    radius: ScreenUtil().setWidth(46),
                    backgroundImage: const AssetImage(
                      'assets/images/avatar.jpg',
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(55)),

          // Pangalan at Followers
          CustomText(
            text: 'Charles Ramos',
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(4)),
          CustomText(
            text: '1,250 followers • 350 following',
            fontSize: ScreenUtil().setSp(12),
            color: Colors.grey,
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),

          // Edit Profile & Add Story Buttons
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(15)),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.edit, size: 16, color: fbPrimary),
                    label: CustomText(
                      text: 'Edit Profile',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbPrimary,
                    ),
                  ),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_a_photo, size: 16, color: fbPrimary),
                    label: CustomText(
                      text: 'Add Story',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenUtil().setHeight(15)),

          // Custom Tabs (Walang TabBar = Walang MaterialLocalizations error)
          Row(
            children: [
              _buildTabItem('Posts', 0),
              _buildTabItem('About', 1),
              _buildTabItem('Photos', 2),
            ],
          ),
          const Divider(height: 1),

          // Tab Content
          if (_selectedTab == 0)
            const PostCard(
              userName: 'Charles Ramos',
              postContent: 'Welcome to my profile!',
              date: 'December 5',
              avatarPath: 'assets/images/avatar.jpg',
              postImagePath: 'assets/images/iron_man.jpg',
              hasImage: true,
              numOfLikes: 120,
            )
          else if (_selectedTab == 1)
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setWidth(20)),
              child: CustomText(
                text: 'Information Technology Student',
                fontSize: ScreenUtil().setSp(14),
                color: Colors.black,
              ),
            )
          else
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setWidth(20)),
              child: Image.asset(
                'assets/images/iron_man.jpg',
                height: ScreenUtil().setHeight(150),
                fit: BoxFit.cover,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(10)),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? fbPrimary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Center(
            child: CustomText(
              text: title,
              fontSize: ScreenUtil().setSp(14),
              color: isSelected ? fbPrimary : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}