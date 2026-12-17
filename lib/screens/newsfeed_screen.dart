import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ramos_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Big Show',
          postContent: 'Big Time',
          date: 'November 1',
          numOfLikes: 10,
          hasImage: false,
          avatarPath: 'assets/images/cap.jpg',
        ),
        NewsfeedCard(
          userName: 'John Cena',
          postContent: "you can't see me.",
          date: 'November 2',
          numOfLikes: 2450,
          hasImage: true,
          avatarPath: 'assets/images/avatar.jpg',
          postImagePath: 'assets/images/iron_man.jpg',
        ),
        NewsfeedCard(
          userName: 'Roman Reigns',
          postContent: 'No matter how many times i fall, i will still rise.',
          date: 'November 3',
          numOfLikes: 250,
          hasImage: false,
          avatarPath: 'assets/images/pete.jpg',
        ),
        NewsfeedCard(
          userName: 'Brock Lesnar',
          postContent: 'Whatever it takes.',
          date: 'November 4',
          numOfLikes: 500,
          hasImage: true,
          avatarPath: 'assets/images/bw-avatar.jpg',
          postImagePath: 'assets/images/black_widow.jpg',
        ),
        NewsfeedCard(
          userName: 'Edge',
          postContent: '#letsgowwe',
          date: 'November 5',
          numOfLikes: 750,
          hasImage: false,
          avatarPath: 'assets/images/thor-avatar.jpg',
        ),
        NewsfeedCard(
          userName: 'The Rock',
          postContent: 'it doesnt matter.',
          date: 'November 6',
          numOfLikes: 430,
          hasImage: true,
          avatarPath: 'assets/images/bb-avatar.jpg',
          postImagePath: 'assets/images/hulk.jpg',
        ),
        NewsfeedCard(
          userName: 'charlotte flair',
          postContent: 'The strongest girl champion in wwe.',
          date: 'November 18',
          numOfLikes: 920,
          hasImage: false,
          avatarPath: 'assets/images/sw-avatar.jpg',
        ),
        NewsfeedCard(
          userName: 'Rey Mysterio',
          postContent: '619.',
          date: 'November 8',
          numOfLikes: 180,
          hasImage: true,
          avatarPath: 'assets/images/hawk-avatar.jpg',
          postImagePath: 'assets/images/hawkeye.jpg',
        ),
        NewsfeedCard(
          userName: 'Aj Style',
          postContent: 'YOU CHASE HISTORY I MAKE HISTORY.',
          date: 'November 9',
          numOfLikes: 640,
          hasImage: false,
          avatarPath: 'assets/images/falcon-avatar.jpg',
        ),
        NewsfeedCard(
          userName: 'Undertaker',
          postContent: 'REST IN PEACE.',
          date: 'November 12',
          numOfLikes: 1200,
          hasImage: true,
          avatarPath: 'assets/images/strange-avatar.jpg',
          postImagePath: 'assets/images/strange.jpg',
        ),
      ],
    );
  }
}