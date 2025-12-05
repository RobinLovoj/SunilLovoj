// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:lovoj/ready_made/model/ready_made_gallary.dart';

class ReadymadeSetupCallBack {
  final ReadymadeProduct readyMadeDetails;
  final VoidCallback onDelete;

  ReadymadeSetupCallBack({required this.readyMadeDetails, required this.onDelete});

  ReadymadeSetupCallBack copyWith({
    ReadymadeProduct? readyMadeDetails,
    VoidCallback? onDelete,
  }) {
    return ReadymadeSetupCallBack(
      readyMadeDetails: readyMadeDetails ?? this.readyMadeDetails,
      onDelete: onDelete ?? this.onDelete,
    );
  }
}
