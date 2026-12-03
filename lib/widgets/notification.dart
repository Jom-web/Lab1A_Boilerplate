import 'package:material_ui/material_ui.dart' hide Notification;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// Notification widget displaying a single notification with name, Posted: Post, and description.

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.name,
    required this.posted,
    required this.description,
    this.avatarAsset,
    this.time,
  });

  final String name;
  final String posted;
  final String description;
  final String? avatarAsset;
  final String? time;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.lightGrey,
              backgroundImage:
                  avatarAsset != null ? AssetImage(avatarAsset!) : null,
              child: avatarAsset == null
                  ? const Icon(Icons.notifications, color: AppColors.facebookBlue)
                  : null,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: 2.h),
                  CustomText(
                    text: posted,
                    color: AppColors.facebookBlue,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 4.h),
                  CustomText(
                    text: description,
                    color: AppColors.black,
                  ),
                  if (time != null) ...[
                    SizedBox(height: 4.h),
                    CustomText(
                      text: time!,
                      fontSize: 12,
                      color: AppColors.grey,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.more_horiz, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}

class Notification extends NotificationCard {
  const Notification({
    super.key,
    required super.name,
    required super.posted,
    required super.description,
    super.avatarAsset,
    super.time,
  });
}

typedef NotificationItem = NotificationCard;
typedef NotificationWidget = NotificationCard;
typedef NotificationTile = NotificationCard;
