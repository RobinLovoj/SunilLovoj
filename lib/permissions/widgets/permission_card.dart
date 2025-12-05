// permission_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/permissions/model/permission_model.dart';

class PermissionCard extends StatelessWidget {
  final PermissionItem permission;
  final bool isGranted;
  final bool isTablet;
  final VoidCallback onTap;

  const PermissionCard({
    super.key,
    this.isTablet = false,
    required this.permission,
    required this.isGranted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: isTablet ? 68.w : 48.w,
              height: isTablet ? 68.w : 48.w,
              decoration: BoxDecoration(
                color: AppColor.pinkButton.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                permission.icon,
                size: isTablet ? 34.sp : 24.sp,
                color: AppColor.pinkButton,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    permission.title,
                    style: TextStyle(
                      fontSize: isTablet ? 20.sp : 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    permission.description,
                    style: TextStyle(
                      fontSize: isTablet ? 16.sp : 14.sp,
                      color: AppColor.greyText,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 16.w),
            Container(
              width: isTablet ? 34.w : 24.w,
              height: isTablet ? 34.w : 24.w,
              decoration: BoxDecoration(
                color: isGranted ? Colors.green.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isGranted ? Icons.check : Icons.close,
                size: isTablet ? 16.sp : 14.sp,
                color: isGranted ? Colors.green : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
