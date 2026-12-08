import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Alonzo Torres',
          postContent: 'Kapalit palit ba ako?',
          numOfLikes: 999,
          hasImage: true,
          date: '2 hrs ago',
          userAvatar: 'assets/images/formal_picture.jpg',
          postImage: 'assets/images/post1.webp',
        ),
        PostCard(
          userName: 'Shaquille O Neal',
          postContent: 'Shout out Elijah Dacanay 1v1 Tayo, papawis lang!',
          numOfLikes: 1000,
          hasImage: true,
          date: '3 hrs ago',
          userAvatar: 'assets/images/shaq.webp',
          postImage: 'assets/images/shaq1.webp',
        ),
        PostCard(
          userName: 'Marie Faith Ferrer',
          postContent: 'Enjoying another beautiful day!',
          numOfLikes: 245,
          date: '4 hrs ago',
        ),
        PostCard(
          userName: 'Justine Flores',
          postContent: 'Small progress is still progress. Keep going!',
          numOfLikes: 189,
          date: '5 hrs ago',
          hasImage: true,
          postImage: 'assets/images/formal_picture.jpg',
        ),
        PostCard(
          userName: 'Princess Francisco',
          postContent: 'Good memories with good people.',
          numOfLikes: 356,
          date: '6 hrs ago',
        ),
        PostCard(
          userName: 'Sven Rain Gamarcha',
          postContent: 'A little break from a busy week.',
          numOfLikes: 120,
          date: 'Yesterday',
          hasImage: true,
          postImage: 'assets/images/shaq1.webp',
        ),
        PostCard(
          userName: 'Ian Dale Garces',
          postContent: 'Keep learning and keep improving!',
          numOfLikes: 98,
          date: 'Yesterday',
        ),
        PostCard(
          userName: 'Gelliren Garcia',
          postContent: 'Here is a little update from today.',
          numOfLikes: 432,
          date: 'Yesterday',
          userAvatar: 'assets/images/shaq.webp',
        ),
        PostCard(
          userName: 'Princess Aizel Gaboy',
          postContent: 'Choose happiness and enjoy the moment.',
          numOfLikes: 276,
          date: '2 days ago',
          hasImage: true,
          postImage: 'assets/images/formal_picture.jpg',
        ),
        PostCard(
          userName: 'Alonzo Torres',
          postContent: 'Another day, another opportunity to create something.',
          numOfLikes: 567,
          date: '2 days ago',
          userAvatar: 'assets/images/formal_picture.jpg',
        ),
      ],
    );
  }
}