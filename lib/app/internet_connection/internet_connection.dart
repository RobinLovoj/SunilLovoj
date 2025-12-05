import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

mixin NoInterNetMixin<T extends StatefulWidget> on State<T> {
  bool isInternetAlertOn = false;
  late StreamSubscription streamSubscription;
  @override
  void initState() {
    streamSubscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      if (result == ConnectionState.none) {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return Text('No iNternet');
          },
        );
        isInternetAlertOn = true;
      } else {
        if (isInternetAlertOn) {
          isInternetAlertOn = false;
          Navigator.pop(context);
        }
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    streamSubscription.cancel();
    super.dispose();
  }
}
