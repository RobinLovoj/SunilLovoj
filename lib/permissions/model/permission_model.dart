// permission_model.dart
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

enum PermissionType {
  camera,
  microphone,
  location,
  photos,
  videos,
  storage,
  notification,
  mediaLibrary,
  accessMediaLocation,
}

class PermissionItem {
  final IconData icon;
  final String title;
  final String description;
  final PermissionType permissionType;
  final Permission permission;

  const PermissionItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.permissionType,
    required this.permission,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PermissionItem && runtimeType == other.runtimeType && permissionType == other.permissionType;

  @override
  int get hashCode => permissionType.hashCode;
}
