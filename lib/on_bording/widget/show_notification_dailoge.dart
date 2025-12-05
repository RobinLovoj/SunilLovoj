import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/permissions/model/permission_model.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationDailog {
  static void showNotificationDialog() {
    final context = sl<NavigationService>().navigatorKey.currentContext;
    if (context == null) {
      return;
    }

    void _showPermissionDeniedDialog(BuildContext context, String permissionName) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.notifications_off_rounded,
                  size: 48.w,
                  color: AppColor.pinkButton,
                ),
                SizedBox(height: 16.h),
                Text(
                  'Permission Required',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  'To get the best experience, please enable $permissionName permissions in your device settings.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        child: Text(
                          'Later',
                          style: TextStyle(
                            color: AppColor.pinkButton,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          openAppSettings();
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          backgroundColor: AppColor.pinkButton,
                          elevation: 0,
                        ),
                        child: const Text('Open Settings'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    Future<void> _requestPermission(PermissionItem permission) async {
      final status = await permission.permission.request();

      if (status.isGranted) {
        debugPrint("Notification Permission granted");
      } else if (status.isPermanentlyDenied) {
        // Show dialog to guide user to app settings
        _showPermissionDeniedDialog(context, permission.title);
      }
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReusableSvg(
                imageName: "assets/svg/noti_icon.svg",
                width: 60.w,
                height: 60.w,
                fit: BoxFit.fill,
              ),
              SizedBox(height: 20.h),
              ReusableText(
                text: 'Turn on notifications',
                textStyle: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              ReusableText(
                text: 'Enable push notifications so you don’t miss important updates.',
                maxLines: 5,
                textAlign: TextAlign.center,
                textStyle: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 25.h),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 47.h,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Not Now'),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 47.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _requestPermission(PermissionItem(
                              description: '',
                              icon: Icons.abc,
                              permission: Permission.notification,
                              permissionType: PermissionType.notification,
                              title: ''));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.pinkButton,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        child: Text('Turn On'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
