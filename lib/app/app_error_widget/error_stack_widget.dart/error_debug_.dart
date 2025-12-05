import 'package:flutter/foundation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_error_widget/error_stack.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' show Platform;

class ErrorStackDebugWidget extends StatefulWidget {
  final FlutterErrorDetails errorDetails;

  const ErrorStackDebugWidget({super.key, required this.errorDetails});

  @override
  createState() => _ErrorStackDebugWidget();
}

class _ErrorStackDebugWidget extends State<ErrorStackDebugWidget> {
  String? _themeMode;

  @override
  initState() {
    super.initState();
    _init();
  }

  _init() {
    _themeMode = ErrorStack.instance.themeMode == 'dark' ? 'dark' : 'light';
    setState(() {});
  }

  /// Try to match a regex in the stack trace
  String? _tryMatchRegexInStack(RegExp regExp, String stack, {int group = 0}) {
    Iterable<RegExpMatch> regMatches = regExp.allMatches(stack);

    if (regMatches.isEmpty) {
      return "";
    }
    return regMatches.first.group(group);
  }

  String className() {
    String stack = widget.errorDetails.stack.toString();
    RegExp regExp = RegExp(r'(\(package:([A-z/.:0-9]+)\))');
    RegExp webRegExp = RegExp(r'packages/[A-z_]+(/([A-z/.:0-9]+)\s[0-9:]+)');

    String? className = _tryMatchRegexInStack(regExp, stack);
    if (className == null || className == "") {
      className = _tryMatchRegexInStack(webRegExp, stack, group: 1);
    }

    if (className == null || className == "") {
      return "File not found";
    }

    RegExp pattern = RegExp(r'^\(.*?/');
    String result = className.replaceAll(pattern, "/").replaceAll("(", "").replaceAll(")", "");

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _themeMode == "light" ? Colors.white : _hexColor("#282c34"),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned.fill(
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
                    'Error Occurred!',
                    style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: _themeMode == "light" ? Colors.black : Colors.white),
                  ),
                  SizedBox(height: 16.h),
                  Divider(),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 8.w),
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: _themeMode == "light" ? Colors.grey.shade100 : _hexColor("#13151a"),
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 30.h,
                          padding: EdgeInsets.symmetric(horizontal: 8.r),
                          width: double.infinity,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.only(bottom: 8.h),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Text(
                                    className(),
                                    textAlign: TextAlign.left,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey.shade600,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  Icons.copy,
                                  size: 15.sp,
                                  color: _themeMode == 'light' ? Colors.black : Colors.white,
                                ),
                                onPressed: () async {
                                  await Clipboard.setData(ClipboardData(text: "${className()}"));
                                  _showCopiedSnackBar();
                                },
                              )
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          margin: EdgeInsets.symmetric(horizontal: 8.w),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            color: _themeMode == 'light'
                                ? _hexColor("#282c34")
                                : Colors.white.withAlpha((255.0 * 0.2).round()),
                          ),
                          child: Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Text(
                                  widget.errorDetails.exceptionAsString(),
                                  textAlign: TextAlign.center,
                                  maxLines: 5,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: _hexColor("#d8b576"),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: -10.w,
                                bottom: -15.h,
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: Icon(
                                    Icons.copy,
                                    size: 15.sp,
                                    color: _themeMode == 'light' ? Colors.white : Colors.black,
                                  ),
                                  onPressed: () async {
                                    await Clipboard.setData(
                                        ClipboardData(text: "${widget.errorDetails.exceptionAsString()}"));
                                    _showCopiedSnackBar();
                                  },
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  if (!kIsWeb)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Operating System Version",
                            style: TextStyle(
                              color: _themeMode == "light" ? Colors.black54 : Colors.grey,
                              fontSize: 14.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            Platform.operatingSystemVersion,
                            style: TextStyle(
                              color: _themeMode == "light" ? Colors.black : Colors.white,
                              fontSize: 14.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            "Operating System",
                            style: TextStyle(
                              color: _themeMode == "light" ? Colors.black54 : Colors.grey,
                              fontSize: 14.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            Platform.operatingSystem,
                            style: TextStyle(
                              color: _themeMode == "light" ? Colors.black : Colors.white,
                              fontSize: 14.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: 20.h),
                  Container(
                    decoration: BoxDecoration(
                        color:
                            _themeMode == "light" ? Colors.grey.shade50 : Colors.white.withAlpha((255.0 * 0.2).round()),
                        borderRadius: BorderRadius.circular(8.r)),
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search),
                        CupertinoButton(
                          onPressed: () {
                            String exception = "${widget.errorDetails.exceptionAsString()}%20flutter";
                            String encodedQuery = Uri.encodeQueryComponent(exception);

                            launchUrl(Uri.parse("https://www.google.com/search?q=$encodedQuery"));
                          },
                          child: Text(
                            "Search Google for this error",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: _themeMode == "light" ? _hexColor("#0045a0") : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      String initialRoute = ErrorStack.instance.initialRoute;
                      context.replace(initialRoute);
                    },
                    child: Text(
                      "Restart app",
                      style: TextStyle(
                        color: _themeMode == "light" ? Colors.grey : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: IconButton(
                  // dark mode / light mode
                  icon: Icon(
                    _themeMode == "light" ? Icons.brightness_4 : Icons.brightness_7,
                    color: _themeMode == "light" ? Colors.black : Colors.white,
                  ),
                  onPressed: () async {
                    _themeMode == 'light' ? _themeMode = 'dark' : _themeMode = 'light';
                    await ErrorStack.instance.storage.setString('${ErrorStack.storageKey}_theme_mode', _themeMode!);
                    ErrorStack.instance.themeMode = _themeMode!;
                    setState(() {});
                  }),
            ),
          ],
        ),
      ),
    );
  }

  _showCopiedSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
      'Copied to your clipboard!',
      style: TextStyle(fontWeight: FontWeight.w600),
    )));
  }

  Color _hexColor(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return Color(int.parse(hexColor, radix: 16));
  }
}
