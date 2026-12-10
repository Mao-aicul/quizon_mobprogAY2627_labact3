import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes, 
    required this.date, 
    this.avatarPath,
    this.hasImage = false, 
    this.imagePath,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? avatarPath;
  final bool hasImage;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appBackground,
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      child: Padding(
        padding: EdgeInsets.all(12.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                avatarPath != null
                    ? CircleAvatar(
                        radius: 20.sp,
                        backgroundImage: AssetImage(avatarPath!),
                      )
                    : Icon(Icons.person, size: 40.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 16.sp,
                        color: appTextDark,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: date,
                        fontSize: 12.sp,
                        color: appTextGrey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: postContent, fontSize: 14.sp, color: appTextDark),
            if (hasImage) ...[
              SizedBox(height: 10.h),
              imagePath != null
                  ? Image.asset(
                      imagePath!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : const Placeholder(),
            ],
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _action(Icons.thumb_up, '$numOfLikes'),
                _action(Icons.comment, 'Comment'),
                _action(Icons.share, 'Share'),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Icon(Icons.person, size: 30.sp),
                SizedBox(width: 8.w),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      isDense: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: 'View comments',
              fontSize: 13.sp,
              color: appTextDark,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _action(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: appPrimary, size: 22.sp),
        SizedBox(width: 6.w),
        CustomText(text: label, fontSize: 13.sp, color: appTextDark),
      ],
    );
  }
}
