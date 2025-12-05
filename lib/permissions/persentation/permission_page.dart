import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/permissions/data_source/permission_data_source.dart';
import 'package:lovoj/permissions/model/permission_model.dart';
import 'package:lovoj/permissions/widgets/permission_card.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionPage extends HookWidget {
  const PermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final grantedPermissions = useState<List<PermissionType>>([]);
    final isAndroid13OrAbove = useState<bool>(false);
    final tablet = useListenable(isTablet);

    List<PermissionItem> _getCurrentPermissions() {
      if (Platform.isIOS) {
        return PermissionDataSource.getIosPermissions();
      } else if (Platform.isAndroid) {
        return isAndroid13OrAbove.value
            ? PermissionDataSource.getAndroid13PlusPermissions()
            : PermissionDataSource.getAndroidPermissions();
      }
      return [];
    }

    Future<void> _checkInitialPermissions() async {
      final permissions = _getCurrentPermissions();
      final newGranted = <PermissionType>[];

      for (final permission in permissions) {
        final status = await permission.permission.status;
        if (status.isGranted) {
          newGranted.add(permission.permissionType);
        }
      }

      grantedPermissions.value = newGranted;
    }

    void _showPermissionDeniedDialog(BuildContext context, String permissionName) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('$permissionName Permission Denied'),
          content: Text(
            'Please enable $permissionName permission in app settings',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                openAppSettings();
                Navigator.pop(context);
              },
              child: const Text('Open Settings'),
            ),
          ],
        ),
      );
    }

    Future<void> _requestPermission(PermissionItem permission) async {
      final status = await permission.permission.request();

      if (status.isGranted) {
        grantedPermissions.value = [...grantedPermissions.value, permission.permissionType];
      } else if (status.isPermanentlyDenied) {
        // Show dialog to guide user to app settings
        _showPermissionDeniedDialog(context, permission.title);
      }
    }

    final permissions = useMemoized(
      _getCurrentPermissions,
      [isAndroid13OrAbove.value],
    );

    useEffect(() {
      Future.microtask(() async {
        if (Platform.isAndroid) {
          final androidInfo = await DeviceInfoPlugin().androidInfo;
          isAndroid13OrAbove.value = androidInfo.version.sdkInt >= 33;
        }

        // Check initial permission statuses
        await _checkInitialPermissions();
      });
      return null;
    }, []);

    return Scaffold(
      backgroundColor: AppColor.white,
      extendBodyBehindAppBar: true,
      extendBody: true,
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        ReusableButton(
          width: tablet.value ? 280.w : 250.w,
          hight: tablet.value ? 50.h : 47.h,
          onPressed: () => context.pop(),
          fontSize: tablet.value ? 18.sp : 14.sp,
          text: "Ok, Got it",
        )
      ],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableText(
                text: 'Enable Permissions',
                fontSize: tablet.value ? 36.sp : 22.sp,
                fontWeight: FontWeight.bold,
                color: AppColor.black,
              ),
              SizedBox(height: 8.h),
              ReusableText(
                text: 'To provide you with the best experience, we need the following permissions:',
                fontSize: tablet.value ? 16.sp : 14.sp,
                maxLines: 5,
                fontWeight: FontWeight.w500,
                color: AppColor.greyText,
              ),
              SizedBox(height: 24.h),
              Expanded(
                child: ListView.builder(
                  itemCount: permissions.length,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final permission = permissions[index];
                    final isGranted = grantedPermissions.value.contains(permission.permissionType);

                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: PermissionCard(
                        permission: permission,
                        isGranted: isGranted,
                        isTablet:tablet.value,
                        onTap: () => _requestPermission(permission),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
