import 'package:flutter/material.dart';
import 'package:lovoj/permissions/model/permission_model.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionDataSource {
  static List<PermissionItem> getIosPermissions() {
    return [
      PermissionItem(
        icon: Icons.camera_alt_rounded,
        title: 'Camera',
        description: 'Allow access to your camera to take photos',
        permissionType: PermissionType.camera,
        permission: Permission.camera,
      ),
      PermissionItem(
        icon: Icons.mic_rounded,
        title: 'Microphone',
        description: 'Allow access to your microphone for audio',
        permissionType: PermissionType.microphone,
        permission: Permission.microphone,
      ),
      PermissionItem(
        icon: Icons.location_on_rounded,
        title: 'Location',
        description: 'Allow access to your location',
        permissionType: PermissionType.location,
        permission: Permission.location,
      ),
      PermissionItem(
        icon: Icons.photo_library_rounded,
        title: 'Photos',
        description: 'Allow access to your photo library',
        permissionType: PermissionType.photos,
        permission: Permission.photos,
      ),
      PermissionItem(
        icon: Icons.notifications_rounded,
        title: 'Notifications',
        description: 'Allow sending you notifications',
        permissionType: PermissionType.notification,
        permission: Permission.notification,
      ),
    ];
  }

  static List<PermissionItem> getAndroidPermissions() {
    return [
      PermissionItem(
        icon: Icons.camera_alt_rounded,
        title: 'Camera',
        description: 'Allow access to your camera to take photos',
        permissionType: PermissionType.camera,
        permission: Permission.camera,
      ),
      PermissionItem(
        icon: Icons.mic_rounded,
        title: 'Microphone',
        description: 'Allow access to your microphone for audio',
        permissionType: PermissionType.microphone,
        permission: Permission.microphone,
      ),
      PermissionItem(
        icon: Icons.location_on_rounded,
        title: 'Location',
        description: 'Allow access to your location',
        permissionType: PermissionType.location,
        permission: Permission.location,
      ),
      PermissionItem(
        icon: Icons.storage_rounded,
        title: 'Storage',
        description: 'Allow access to your device storage',
        permissionType: PermissionType.storage,
        permission: Permission.storage,
      ),
      PermissionItem(
        icon: Icons.notifications_rounded,
        title: 'Notifications',
        description: 'Allow sending you notifications',
        permissionType: PermissionType.notification,
        permission: Permission.notification,
      ),
    ];
  }

  static List<PermissionItem> getAndroid13PlusPermissions() {
    return [
      PermissionItem(
        icon: Icons.camera_alt_rounded,
        title: 'Camera',
        description: 'Allow access to your camera to take photos',
        permissionType: PermissionType.camera,
        permission: Permission.camera,
      ),
      PermissionItem(
        icon: Icons.mic_rounded,
        title: 'Microphone',
        description: 'Allow access to your microphone for audio',
        permissionType: PermissionType.microphone,
        permission: Permission.microphone,
      ),
      PermissionItem(
        icon: Icons.location_on_rounded,
        title: 'Location',
        description: 'Allow access to your location',
        permissionType: PermissionType.location,
        permission: Permission.location,
      ),
      PermissionItem(
        icon: Icons.photo_library_rounded,
        title: 'Photos',
        description: 'Allow access to your photos',
        permissionType: PermissionType.photos,
        permission: Permission.photos,
      ),
      PermissionItem(
        icon: Icons.video_library_rounded,
        title: 'Videos',
        description: 'Allow access to your videos',
        permissionType: PermissionType.videos,
        permission: Permission.videos,
      ),
      PermissionItem(
        icon: Icons.notifications_rounded,
        title: 'Notifications',
        description: 'Allow sending you notifications',
        permissionType: PermissionType.notification,
        permission: Permission.notification,
      ),
    ];
  }
}
