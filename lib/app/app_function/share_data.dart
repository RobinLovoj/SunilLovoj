import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ShareData {
  void onShare(
      {required BuildContext context,
      required String text,
      String? subject}) async {
    await Share.share(text, subject: subject);
  }
}
