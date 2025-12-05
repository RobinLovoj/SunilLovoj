// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class ModalTexileView extends StatefulHookWidget {
  const ModalTexileView({
    super.key,
    this.onLoadFinished,
    this.onWebViewCreated,
    required this.imageUrl,
    this.width,
    this.height,
  });
  final double? width;
  final double? height;
  final String imageUrl;
  final Function(InAppWebViewController ctrl)? onLoadFinished;
  final Function(InAppWebViewController ctrl)? onWebViewCreated;

  @override
  State<ModalTexileView> createState() => _ModalTexileViewState();
}

class _ModalTexileViewState extends State<ModalTexileView> with AutomaticKeepAliveClientMixin {
  HeadlessInAppWebView? headlessWebView;
  PullToRefreshController? pullToRefreshController;
  InAppWebViewController? webViewController;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    var _isLoading = useState<bool>(true);
    String baseUrl = 'https://testing.d1xttfd83tsh70.amplifyapp.com/';
    var webViewurl = useState<String>("");
    var progress = useState<int>(0);

    useEffect(() {
      Future.microtask(() async {
        pullToRefreshController =
            kIsWeb || ![TargetPlatform.iOS, TargetPlatform.android].contains(defaultTargetPlatform)
                ? null
                : PullToRefreshController(
                    settings: PullToRefreshSettings(
                      color: AppColor.pinkButton,
                    ),
                    onRefresh: () async {
                      if (defaultTargetPlatform == TargetPlatform.android) {
                        webViewController?.reload();
                      } else if (defaultTargetPlatform == TargetPlatform.iOS ||
                          defaultTargetPlatform == TargetPlatform.macOS) {
                        webViewController?.loadUrl(urlRequest: URLRequest(url: await webViewController?.getUrl()));
                      }
                    },
                  );

        headlessWebView = HeadlessInAppWebView(
          onPermissionRequest: (controller, permissionRequest) async {
            return PermissionResponse(resources: permissionRequest.resources, action: PermissionResponseAction.GRANT);
          },
          initialSettings: InAppWebViewSettings(
            mediaPlaybackRequiresUserGesture: false,
            useHybridComposition: false,
            allowFileAccess: true,
            allowContentAccess: true,
            allowFileAccessFromFileURLs: true,
            allowUniversalAccessFromFileURLs: true,
            javaScriptEnabled: true,
            cacheEnabled: false,
            clearCache: true,
            clearSessionCache: true,
            cacheMode: CacheMode.LOAD_NO_CACHE,
            loadsImagesAutomatically: true,
            hardwareAcceleration: true,
            isInspectable: kDebugMode,
          ),
          initialUrlRequest: URLRequest(url: WebUri("${"${baseUrl}?imgUrl=${widget.imageUrl}"}")),
          pullToRefreshController: pullToRefreshController,
          onWebViewCreated: (controller) {
            webViewController = controller;
            if (widget.onWebViewCreated != null) {
              widget.onWebViewCreated!(controller);
            }
          },
          onLoadStart: (controller, url) async {
            webViewurl.value = url?.toString() ?? '';
          },
          onProgressChanged: (controller, pG) {
            progress.value = pG;
          },
          onLoadStop: (controller, url) async {
            webViewurl.value = url?.toString() ?? '';
            _isLoading.value = false;
            Future.delayed(Duration(seconds: 1), () {
              controller.injectCSSCode(source: '''
                    div#closeButton {
                      display: none !important;
                            }
                    canvas {
                    margin-top: -40px;
                    }
                    label.group.relative.max-w-fit.inline-flex.items-center.justify-start.cursor-pointer.touch-none.tap-highlight-transparent {
                    display: none;
                    }
                    label.font-bold{
                      display:none;
                    }
                      ''');
              if (widget.onLoadFinished != null) {
                widget.onLoadFinished!(controller);
              }
            });
          },
        );
        var headlessWebViewInstance = this.headlessWebView;
        if (headlessWebViewInstance != null && !headlessWebViewInstance.isRunning()) {
          await headlessWebViewInstance.run();
        }
      });
      return () {
        headlessWebView?.dispose();
      };
    }, []);

    return Container(
      width: widget.width ?? 360.w,
      height: widget.height ?? 340.h,
      color: Colors.white,
      child: Stack(
        children: [
          _isLoading.value
              ? SizedBox(
                  width: widget.width ?? 340.w,
                  height: widget.height ?? 340.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoadingAnimationWidget.inkDrop(
                        color: AppColor.pinkButton,
                        size: 60.sp,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      ReusableText(
                        text: 'Loading... ${progress.value}%',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                )
              : InAppWebView(
                  headlessWebView: headlessWebView,
                  onPermissionRequest: (controller, permissionRequest) async {
                    return PermissionResponse(
                        resources: permissionRequest.resources, action: PermissionResponseAction.GRANT);
                  },
                  initialSettings: InAppWebViewSettings(
                    mediaPlaybackRequiresUserGesture: false,
                    useHybridComposition: false,
                    allowFileAccess: true,
                    allowContentAccess: true,
                    allowFileAccessFromFileURLs: true,
                    allowUniversalAccessFromFileURLs: true,
                    javaScriptEnabled: true,
                    cacheEnabled: false,
                    clearCache: true,
                    clearSessionCache: true,
                    cacheMode: CacheMode.LOAD_NO_CACHE,
                    loadsImagesAutomatically: true,
                    hardwareAcceleration: true,
                  ),
                  initialUrlRequest: URLRequest(url: WebUri("${baseUrl}?imgUrl=${widget.imageUrl}")),
                  // initialUrlRequest: URLRequest(url: WebUri("http://192.168.1.39:3000/?imgUrl=${imageUrl}")),
                  onWebViewCreated: (ctrl) async {
                    debugPrint("WebView created");
                    webViewController = ctrl;
                    if (widget.onWebViewCreated != null) {
                      widget.onWebViewCreated!(ctrl);
                    }
                  },
                  onLoadStart: (controller, url) {
                    debugPrint("---> loading page");
                  },
                  onConsoleMessage: (controller, consoleMessage) {
                    debugPrint("Console Logs: ${consoleMessage.message}");
                  },
                  onLoadStop: (controller, url) async {
                    webViewurl.value = url?.toString() ?? '';
                    _isLoading.value = false;
                    Future.delayed(Duration(microseconds: 500), () {
                      controller.injectCSSCode(source: '''
                    div#closeButton {
                      display: none !important;
                            }
                    canvas {
                    margin-top: -40px;
                    }
                    label.group.relative.max-w-fit.inline-flex.items-center.justify-start.cursor-pointer.touch-none.tap-highlight-transparent {
                    display: none;
                    }
                    label.font-bold{
                      display:none;
                    }
                      ''');
                      if (widget.onLoadFinished != null) {
                        widget.onLoadFinished!(controller);
                      }
                    });
                  },
                ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
