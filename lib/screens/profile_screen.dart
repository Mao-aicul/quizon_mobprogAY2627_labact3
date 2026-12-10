import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

// Put your own photo here. It can be an asset path or a link.
const String _profileImage = 'assets/images/profile.jpg';
const String _coverImage = 'https://i.pinimg.com/736x/1a/d1/80/1ad180836448bcad8f17b1a550a53e54.jpg';

const String _followers = '67K';
const String _following = '67';

const List<String> _photos = [
  'https://i.pinimg.com/736x/eb/fa/e7/ebfae7bbf7f181f78c96796a2010ba5c.jpg',
  'assets/images/prof1.jpg',
  'https://i.pinimg.com/736x/a5/73/55/a573552616766a3baf42c12be8cbc5d2.jpg',
  'assets/images/prof2.jpg',
  'https://i.pinimg.com/1200x/6e/aa/4f/6eaa4fd39c882cb7237c30d04e15454b.jpg',
  'assets/images/prof3.jpg',
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _header()),
          SliverToBoxAdapter(
            child: TabBar(
              indicatorColor: appPrimary,
              tabs: [_tab('Posts'), _tab('About'), _tab('Photos')],
            ),
          ),
        ],
        body: TabBarView(children: [_posts(), _about(), _photosTab()]),
      ),
    );
  }

  Tab _tab(String label) {
    return Tab(
      child: CustomText(text: label, fontSize: 15.sp, color: appTextDark),
    );
  }

  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            buildImage(_coverImage, height: 200.h),
            Positioned(
              bottom: -50.sp,
              left: 20.w,
              child: Stack(
                children: [
                  buildAvatar(_profileImage, 50.sp),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 15.sp,
                      backgroundColor: appBlush,
                      child: Icon(
                        Icons.camera_alt,
                        size: 16.sp,
                        color: appTextDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 55.sp),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: profileName,
                fontSize: 20.sp,
                color: appTextDark,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: 5.h),
              Row(
                children: [
                  CustomText(
                    text: _followers,
                    fontSize: 15.sp,
                    color: appTextDark,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: 'followers',
                    fontSize: 15.sp,
                    color: appTextGrey,
                  ),
                  SizedBox(width: 5.w),
                  Icon(Icons.circle, size: 5.sp, color: appTextGrey),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: _following,
                    fontSize: 15.sp,
                    color: appTextDark,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 5.w),
                  CustomText(
                    text: 'following',
                    fontSize: 15.sp,
                    color: appTextGrey,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  CustomButton(buttonName: 'Follow', onPressed: () {}),
                  SizedBox(width: 10.w),
                  CustomButton(
                    buttonName: 'Message',
                    onPressed: () {},
                    buttonType: 'outlined',
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
      ],
    );
  }

  Widget _posts() {
    return ListView(
      children: const [
        PostCard(
          userName: profileName,
          profileImageUrl: _profileImage,
          postContent: 'elo <3',
          numOfLikes: 100,
          date: 'December 10',
        ),
        PostCard(
          userName: profileName,
          profileImageUrl: _profileImage,
          postContent: 'sily yellow dragon',
          numOfLikes: 64,
          date: 'December 9',
          imageUrl: 'https://i.pinimg.com/736x/ac/a0/2b/aca02b04d217ff52acb3c2f9cd442c36.jpg',
        ),
        PostCard(
          userName: profileName,
          profileImageUrl: _profileImage,
          postContent: 'such a cutie',
          numOfLikes: 38,
          date: 'December 8',
          imageUrl: 'assets/images/post67.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      children: [
        const CustomInformation(
          name: 'Studies at',
          post: 'National University Manila',
          description: 'BSIT, Mobile and Web Applications',
          imageUrl: 'assets/images/nu.webp',
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Manila',
          description: 'Philippines',
          icon: Icon(Icons.home, size: 35.sp, color: appPrimary),
        ),
      ],
    );
  }

  Widget _photosTab() {
    return GridView.count(
      padding: EdgeInsets.all(20.sp),
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      children: [for (final photo in _photos) buildImage(photo)],
    );
  }
}
