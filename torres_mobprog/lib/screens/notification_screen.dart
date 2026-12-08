import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../custom_info.dart';
import '../widgets/profile_image.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<CustomInfo> notifications = [
    CustomInfo(
      userName: 'Shaquille O Neal',
      message: 'liked your recent post.',
      time: '2 minutes ago',
      userAvatar: 'assets/images/shaq.webp',
    ),
    CustomInfo(
      userName: 'Marie Faith Ferrer',
      message: 'commented on your post.',
      time: '10 minutes ago',
    ),
    CustomInfo(
      userName: 'Justine Flores',
      message: 'mentioned you in a comment.',
      time: '25 minutes ago',
    ),
    CustomInfo(
      userName: 'Princess Francisco',
      message: 'liked your photo.',
      time: '1 hour ago',
    ),
    CustomInfo(
      userName: 'Ian Dale Garces',
      message: 'shared your post.',
      time: '2 hours ago',
    ),
    CustomInfo(
      userName: 'Gelliren Garcia',
      message: 'sent you a friend request.',
      time: '3 hours ago',
    ),
    CustomInfo(
      userName: 'Sven Rain Gamarcha',
      message: 'liked your recent post.',
      time: '4 hours ago',
    ),
    CustomInfo(
      userName: 'Princess Aizel Gaboy',
      message: 'commented: "Nice one!"',
      time: '5 hours ago',
    ),
    CustomInfo(
      userName: 'Marie Faith Ferrer',
      message: 'mentioned you in a post.',
      time: 'Yesterday',
    ),
    CustomInfo(
      userName: 'Justine Flores',
      message: 'liked your photo.',
      time: 'Yesterday',
    ),
    CustomInfo(
      userName: 'Ian Dale Garces',
      message: 'sent you a friend request.',
      time: 'Yesterday',
    ),
    CustomInfo(
      userName: 'Gelliren Garcia',
      message: 'commented on your post.',
      time: 'Yesterday',
    ),
    CustomInfo(
      userName: 'Shaquille O Neal',
      message: 'shared a memory with you.',
      time: 'Yesterday',
      userAvatar: 'assets/images/shaq.webp',
    ),
    CustomInfo(
      userName: 'Princess Francisco',
      message: 'liked your recent post.',
      time: '2 days ago',
    ),
    CustomInfo(
      userName: 'Sven Rain Gamarcha',
      message: 'mentioned you in a comment.',
      time: '2 days ago',
    ),
    CustomInfo(
      userName: 'Princess Aizel Gaboy',
      message: 'sent you a friend request.',
      time: '2 days ago',
    ),
    CustomInfo(
      userName: 'Marie Faith Ferrer',
      message: 'liked your post.',
      time: '3 days ago',
    ),
    CustomInfo(
      userName: 'Justine Flores',
      message: 'commented on your photo.',
      time: '3 days ago',
    ),
    CustomInfo(
      userName: 'Ian Dale Garces',
      message: 'shared your post.',
      time: '4 days ago',
    ),
    CustomInfo(
      userName: 'Gelliren Garcia',
      message: 'liked your recent post.',
      time: '5 days ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return Container(
          color: notification.isRead
              ? Colors.white
              : FB_LIGHT_PRIMARY.withValues(alpha: 0.12),
          padding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 12.h,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25.r,
                backgroundColor: FB_LIGHT_PRIMARY,
                child: ClipOval(
                  child: SizedBox(width: 50, height: 50, child: ProfileImage(source: notification.userAvatar)),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 13.sp,
                        ),
                        children: [
                          TextSpan(
                            text: notification.userName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' ${notification.message}',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      notification.time,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
              if (!notification.isRead)
                Icon(
                  Icons.circle,
                  color: FB_PRIMARY,
                  size: 9.sp,
                ),
            ],
          ),
        );
      },
    );
  }
}