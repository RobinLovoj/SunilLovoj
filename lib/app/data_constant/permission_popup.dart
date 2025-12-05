import 'package:flutter/cupertino.dart';
import 'package:permission_handler/permission_handler.dart';

void permissionPopup(BuildContext context, String title, {required List<String> permisionName}) {
  showCupertinoDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => CupertinoAlertDialog(
      title: Text(title),
      content: Text('Allow access to ${permisionName.join(' and ')}'),
      actions: <CupertinoDialogAction>[
        CupertinoDialogAction(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel'),
        ),
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () {
            openAppSettings();
            Navigator.of(context).pop();
          },
          child: Text('Settings'),
        ),
      ],
    ),
  );
}
