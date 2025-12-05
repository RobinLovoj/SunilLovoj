import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorStackReleaseWidget extends StatefulWidget {
  final FlutterErrorDetails errorDetails;

  const ErrorStackReleaseWidget({super.key, required this.errorDetails});

  @override
  createState() => _ErrorStackReleaseWidget();
}

class _ErrorStackReleaseWidget extends State<ErrorStackReleaseWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            children: [
              SizedBox(
                height: 450.h,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 50.sp,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              'Oops, something went wrong! ${widget.errorDetails.exceptionAsString()}',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Divider(),
                            Text("An error occurred."),
                            Text("Please restart the app or report this issue."),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
