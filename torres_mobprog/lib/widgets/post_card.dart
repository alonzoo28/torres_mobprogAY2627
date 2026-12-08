import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'profile_image.dart';
import 'post_action_button.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? userAvatar;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasImage = false,
    this.userAvatar,
    this.postImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 8.h,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // USER INFORMATION
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: FB_LIGHT_PRIMARY,
                  child: ClipOval(
                    child: SizedBox(width: 40, height: 40, child: ProfileImage(source: widget.userAvatar)),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Text(
                        widget.date,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 12.h),

            // POST CONTENT
            CustomText(
              text: widget.postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),

            // OPTIONAL POST IMAGE
            if (widget.hasImage && (widget.postImage?.trim().isNotEmpty ?? false)) ...[
              SizedBox(height: 12.h),
              ClipRRect(
  borderRadius: BorderRadius.circular(8.r),
  child: SizedBox(
    width: double.infinity,
    height: 200.h,
    child: ProfileImage(source: widget.postImage),
  ),
),
            ],

            SizedBox(height: 12.h),

            // LIKE COUNT
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  color: FB_PRIMARY,
                  size: 18.sp,
                ),
                SizedBox(width: 6.w),
                Text('$likes'),
              ],
            ),

            const Divider(),

            // POST ACTION BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                PostActionButton(
                  icon: isLiked
                      ? Icons.thumb_up
                      : Icons.thumb_up_outlined,
                  label: 'Like',
                  iconColor: isLiked ? FB_PRIMARY : Colors.grey,
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                      likes += isLiked ? 1 : -1;
                    });
                  },
                ),

                PostActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  iconColor: Colors.grey,
                  onPressed: () {},
                ),

                PostActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  iconColor: Colors.grey,
                  onPressed: () {},
                ),
              ],
            ),

            // COMMENT FIELD
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 10.h,
              ),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.person,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 10.w),
                  const Text(
                    'Write a comment...',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8.h),

            const Text(
              'View comments',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}