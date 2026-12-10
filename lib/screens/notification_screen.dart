import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';

const List<CustomInformation> _notifications = [
  CustomInformation(name: 'Lara Whitmore', post: 'elo <3', description: 'liked your post', imageUrl: 'assets/images/lara.webp'),
  CustomInformation(name: 'Paolo Garcia', post: 'elo <3', description: 'commented: elo!', imageUrl: 'assets/images/paolo.jpg'),
  CustomInformation(name: 'Miguel Sterling', post: 'sily yellow dragon', description: 'commented: haha ang cute', imageUrl: 'assets/images/miguel.jpg'),
  CustomInformation(name: 'Chimping', post: 'sily yellow dragon', description: 'shared your post', imageUrl: 'assets/images/chimping.jpg'),
  CustomInformation(name: 'Cianne Dominguez', post: 'such a cutie', description: 'reacted to your post', imageUrl: 'assets/images/cianne.jpg'),
  CustomInformation(name: 'Anna Blackwood', post: 'Hello, Outside World!', description: 'liked your post', imageUrl: 'assets/images/anna.webp'),
  CustomInformation(name: 'Miguel Sterling', post: 'Hello, Outside World!', description: 'commented: haha', imageUrl: 'assets/images/miguel.jpg'),
  CustomInformation(name: 'Lara Whitmore', post: 'Enroll Now!', description: 'shared your post', imageUrl: 'assets/images/lara.webp'),
  CustomInformation(name: 'Paolo Garcia', post: 'Enroll Now!', description: 'liked your post', imageUrl: 'assets/images/paolo.jpg'),
  CustomInformation(name: 'Campus Food Finds', post: 'New silog place...', description: 'mentioned you in a comment', imageUrl: 'assets/images/ftfinds.webp'),
  CustomInformation(name: 'Chimping', post: '"hala ang seryoso nya naman...', description: 'liked your post', imageUrl: 'assets/images/chimping.jpg'),
  CustomInformation(name: 'Cianne Dominguez', post: 'Weekend na, finally!', description: 'commented: yea', imageUrl: 'assets/images/cianne.jpg'),
  CustomInformation(name: 'Anna Blackwood', post: 'Bakit hindi mo pa nilalaro?...', description: 'reacted to your post', imageUrl: 'assets/images/anna.webp'),
  CustomInformation(name: 'Miguel Sterling', post: 'Bakit hindi mo pa nilalaro?...', description: 'commented: Scam. dont click the link', imageUrl: 'assets/images/miguel.jpg'),
  CustomInformation(name: 'NU Manila', post: 'Holiday Advisory | Please...', description: 'liked your post', imageUrl: 'assets/images/nu.webp'),
  CustomInformation(name: 'Lara Whitmore', post: 'Weekend na, finally!', description: 'liked your post', imageUrl: 'assets/images/lara.webp'),
  CustomInformation(name: 'Paolo Garcia', post: '"hala ang seryoso nya naman', description: 'shared your post', imageUrl: 'assets/images/paolo.jpg'),
  CustomInformation(name: 'Campus Food Finds', post: 'Hello, Outside World!', description: 'liked your post', imageUrl: 'assets/images/ftfinds.webp'),
  CustomInformation(name: 'Chimping', post: 'Bakit hindi mo pa nilalaro?...', description: 'commented: Good job!', imageUrl: 'assets/images/chimping.jpg'),
  CustomInformation(name: 'Cianne Dominguez', post: 'Enroll Now!', description: 'reacted to your post', imageUrl: 'assets/images/cianne.jpg'),
  CustomInformation(name: 'Anna Blackwood', post: 'Holiday Advisory | Please...', description: 'mentioned you in a comment', imageUrl: 'assets/images/anna.webp'),
  CustomInformation(name: 'Miguel Sterling', post: '"hala ang seryoso nya naman...', description: 'liked your post', imageUrl: 'assets/images/miguel.jpg'),
  CustomInformation(name: 'Lara Whitmore', post: 'New silog place...', description: 'commented: Where is this?', imageUrl: 'assets/images/lara.webp'),
  CustomInformation(name: 'Paolo Garcia', post: 'Winter feels yarn?', description: 'shared your post', imageUrl: 'assets/images/paolo.jpg'),
  CustomInformation(name: 'NU Manila', post: 'New silog place...', description: 'liked your post', imageUrl: 'assets/images/nu.webp'),
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appBackground,
      child: ListView.separated(
        itemCount: _notifications.length,
        itemBuilder: (context, index) => _notifications[index],
        separatorBuilder: (context, index) => const Divider(height: 1),
      ),
    );
  }
}
