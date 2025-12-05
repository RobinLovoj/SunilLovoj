// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';

class AccessoriesSetupCallBack {
  final FoundAccessory details;
  final VoidCallback onDelete;

  AccessoriesSetupCallBack({required this.details, required this.onDelete});

  AccessoriesSetupCallBack copyWith({
    FoundAccessory? details,
    VoidCallback? onDelete,
  }) {
    return AccessoriesSetupCallBack(
      details: details ?? this.details,
      onDelete: onDelete ?? this.onDelete,
    );
  }
}
