import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Icon? icon;

  Widget _leading() {
    final noImage = imageUrl == null || imageUrl!.isEmpty;
    if (noImage && icon != null) return icon!;
    return buildAvatar(imageUrl, 25.sp);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.sp),
      child: Row(
        children: [
          SizedBox(width: 50.sp, height: 50.sp, child: _leading()),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20.sp,
                  color: appTextDark,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(text: post, fontSize: 13.sp, color: appTextDark),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: appTextDark,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
