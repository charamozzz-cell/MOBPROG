import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ramos_mobprog/constants.dart';
import 'package:ramos_mobprog/screens/newsfeed_screen.dart';
import 'package:ramos_mobprog/screens/profile_screen.dart';
import 'package:ramos_mobprog/widgets/custom_text.dart';
import 'package:ramos_mobprog/widgets/notification_widget.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: fbTextColorWhite,
        elevation: 2,
        title: CustomText(
          text: _selectedIndex == 0
              ? 'Facebook'
              : _selectedIndex == 1
                  ? 'Notifications'
                  : 'Profile',
          fontSize: ScreenUtil().setSp(25),
          color: fbPrimary,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.w700,
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: <Widget>[
          const NewsfeedScreen(),
          ListView(
            children: const [
              NotificationWidget(
                userName: 'Big Show',
                message: 'liked your post.',
                date: 'Today',
                profile: 'assets/images/cap.jpg',
              ),
              NotificationWidget(
                userName: 'John Cena',
                message: 'commented on your post.',
                date: 'Today',
                profile: 'assets/images/avatar.jpg',
              ),
              NotificationWidget(
                userName: 'Roman Reigns',
                message: 'liked your photo.',
                date: 'Today',
                profile: 'assets/images/pete.jpg',
              ),
              NotificationWidget(
                userName: 'Brock Lesnar',
                message: 'shared your post.',
                date: 'Today',
                profile: 'assets/images/bw-avatar.jpg',
              ),
              NotificationWidget(
                userName: 'Edge',
                message: 'liked your post.',
                date: 'Today',
                profile: 'assets/images/thor-avatar.jpg',
              ),
              NotificationWidget(
                userName: 'The Rock',
                message: 'commented on your post.',
                date: 'Yesterday',
                profile: 'assets/images/bb-avatar.jpg',
              ),
            ],
          ),
          const ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        selectedItemColor: fbPrimary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });

    _pageController.jumpToPage(value);
  }
}