import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

const List<PostCard> _posts = [
  PostCard(
    userName: 'Cianne Dominguez',
    postContent: 'Hello, Outside World!',
    numOfLikes: 255,
    date: 'November 21',
    profileImageUrl: 'assets/images/cianne.jpg',
  ),
  PostCard(
    userName: 'International State College of the Philippines',
    postContent: 'Enroll Now!',
    numOfLikes: 999,
    date: 'November 22',
    profileImageUrl: 'assets/images/iscp.png',
    imageUrl: 'assets/images/post1.jpg',
  ),
  PostCard(
    userName: 'Philippines News',
    postContent: 'PBBM, NAGING EMOSYONAL DAHIL SA NANGYAYARING KORAPSYON SA BANSA',
    numOfLikes: 67,
    date: 'November 23',
    profileImageUrl: 'assets/images/phnews.webp',
    imageUrl: 'assets/images/post2.jpg',
  ),
  PostCard(
    userName: 'Anna Blackwood',
    postContent: 'Bakit hindi mo pa nilalaro? Panalo ka na! \nActive pa ang 100 FREE SPINS mo sa Super Ace mula kagabi. \nClaim mo na dito. htpz://memalink',
    numOfLikes: 48,
    date: 'November 24',
    profileImageUrl: 'assets/images/anna.webp',
  ),
  PostCard(
    userName: 'Campus Food Finds',
    postContent: 'New silog place near the school, sulit!',
    numOfLikes: 130,
    date: 'November 25',
    profileImageUrl: 'assets/images/ftfinds.webp',
    imageUrl: 'assets/images/ft.webp',
  ),
  PostCard(
    userName: 'Miguel Sterling',
    postContent: '"hala ang seryoso nya naman, siguro nag aaral ngayon yan" \n*/nag rrblox ',
    numOfLikes: 12,
    date: 'November 26',
    profileImageUrl: 'assets/images/miguel.jpg',
  ),
  PostCard(
    userName: 'NU Manila',
    postContent: 'Holiday Advisory | Please be informed that there will be no classes and office operations on November 30, 2026 (Monday), in observance of Bonifacio Day, a regular national holiday. Regular classes and onsite transactions will resume on December 1, 2026, Tuesday.\n#NUMOA \n#NationalUniversity \n#EducationThatWorks',
    numOfLikes: 302,
    date: 'November 27',
    profileImageUrl: 'assets/images/nu.webp',
    imageUrl: 'assets/images/nu_update.jpg',
  ),
  PostCard(
    userName: 'Lara Whitmore',
    postContent: 'Weekend na, finally!',
    numOfLikes: 76,
    date: 'November 28',
    profileImageUrl: 'assets/images/lara.webp',
    imageUrl: 'assets/images/lara_post.jpg',
  ),
  PostCard(
    userName: 'Chimping',
    postContent: 'Winter feels yarn?',
    numOfLikes: 215,
    date: 'November 29',
    profileImageUrl: 'assets/images/chimping.jpg',
    imageUrl: 'assets/images/chimpeng.jpg',
  ),
  PostCard(
    userName: 'Paolo Garcia',
    postContent: 'yung nagpamusic ka na lang ng kanta ni uncle dags para hindi matuloy pag b-breakdown mo',
    numOfLikes: 67,
    date: 'December 1',
    profileImageUrl: 'assets/images/paolo.jpg',
  ),
  PostCard(
    userName: 'Maureen Quizon',
    postContent: 'elo <3',
    numOfLikes: 100,
    date: 'December 10',
    profileImageUrl: 'assets/images/profile.jpg',
  )
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 12),
          itemCount: _posts.length,
          itemBuilder: (context, index) => _posts[index],
        ),
      ),
    );
  }
}
