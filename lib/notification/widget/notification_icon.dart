// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/notification/mockData/notification_type.dart';

class NotificationIcon extends HookWidget {
  NotificationIcon({
    required this.type,
    required this.isRead,
  });
  final NotificationType type;
  final bool isRead;

  String getSvg() {
    switch (type) {
      case NotificationType.flash:
        return "assets/new_svg/noti_flash.svg";
      case NotificationType.order:
        return "assets/new_svg/noti_delivery.svg";
      case NotificationType.payment:
        return "assets/new_svg/noti_paypal.svg";
      case NotificationType.review:
        return "assets/new_svg/noti_review.svg";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: isRead ? Color(0xfff1f1f1) : Colors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: ReusableSvg(
          imageName: getSvg(),
        ),
      ),
    );
  }
}
