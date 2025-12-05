import 'dart:convert';
import 'dart:collection';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lovoj/3dmodel/presentation/webiview_loader.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/mock_data/model_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

InAppWebViewController? webViewController;

class ThreeDProductView extends StatefulHookWidget {
  final OrderProduct product;
  ThreeDProductView({super.key, required this.product});

  @override
  State<ThreeDProductView> createState() => _ThreeDProductViewState();
}

class _ThreeDProductViewState extends State<ThreeDProductView> with AutomaticKeepAliveClientMixin {
  HeadlessInAppWebView? headlessWebView;
  PullToRefreshController? pullToRefreshController;
  InAppWebViewController? webViewController;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    var _isLoading = useState<bool>(true);
    var makingList = useState<List<String>>([]);
    var _shareImagetext = useState<String?>(null);
    var webViewurl = useState<String>("");
    var progress = useState<int>(0);
    var downloading = useState<int>(0);
    var isShareLoading = useState<bool>(false);

    String loaduserCred() {
      LoginModel? authData = context.read<GlobalDataCubit>().loginModel;
      if (authData != null) {
        String jsonString = json.encode({...authData.toJson(), 'token': sl<DioClient>().token});
        debugPrint("Customizing: ${widget.product.category}");

        final String fabricType = widget.product.category ?? 'Other';
        String paramName = '?fabric=${Uri.encodeComponent(fabricType)}';
        final String paramas = '&device=${Platform.operatingSystem}'
            '&storeId=${authData.user!.storeId}'
            '&encoded';

        paramName += "${fabricType == "Suits" || fabricType == "Women Suit" ? "&addOn=Pant" : ""}$paramas";
        String formBody = paramName + '=' + Uri.encodeQueryComponent(jsonString);
        debugPrint("Customizing ${ModelConstData.BASE_URL}$formBody", wrapWidth: 10000000000);
        return ModelConstData.BASE_URL + formBody;
      } else {
        return '';
      }
    }

    useEffect(() {
      Future.microtask(() {
        makingList.value = context.read<GlobalDataCubit>().loginModel!.user?.makingProductList ?? [];
      });
      return () {};
    }, []);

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
          initialUrlRequest: URLRequest(url: WebUri("${loaduserCred()}")),
          initialSettings: InAppWebViewSettings(
            isInspectable: kDebugMode,
            mediaPlaybackRequiresUserGesture: false,
            useHybridComposition: false,
            allowFileAccess: true,
            userAgent: null,
            allowContentAccess: true,
            allowFileAccessFromFileURLs: true,
            allowUniversalAccessFromFileURLs: true,
            allowsInlineMediaPlayback: true,
            javaScriptEnabled: true,
            cacheEnabled: false,
            clearCache: true,
            clearSessionCache: true,
            cacheMode: CacheMode.LOAD_NO_CACHE,
            loadsImagesAutomatically: true,
            hardwareAcceleration: true,
          ),
          initialUserScripts: UnmodifiableListView([
            UserScript(
              source: 'window.S = window.S || {};',
              injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
            ),
          ]),
          pullToRefreshController: pullToRefreshController,
          onWebViewCreated: (controller) {
            webViewController = controller;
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

    void sendProductData() {
      if (webViewController != null) {
        webViewController?.evaluateJavascript(source: "setProductData(${json.encode(widget.product.toJson())})");
      } else {
        debugPrint("Web View Controller is null");
      }
    }

    useEffect(() {
      Future.microtask(() async {
        if (_shareImagetext.value != null) {
          isShareLoading.value = true;
          String imageUrl = _shareImagetext.value!.replaceAll("Check out this product! ", "");
          Dio dio = Dio();

          try {
            final directory = await getTemporaryDirectory();
            final filePath = '${directory.path}/model_image_${DateTime.now().microsecondsSinceEpoch}.png';
            await dio.download(
              imageUrl,
              filePath,
              onReceiveProgress: (received, total) {
                if (total != -1) {
                  downloading.value = (received / total * 100).round();
                  debugPrint("Downloading: ${(received / total * 100).toStringAsFixed(0)}%");
                }
              },
            );
            isShareLoading.value = false;
            Share.shareXFiles([XFile(filePath)],
                subject: _shareImagetext.value ?? 'NA', text: _shareImagetext.value ?? 'NA');
          } catch (e) {
            isShareLoading.value = false;
            Share.share(_shareImagetext.value ?? 'NA');
            debugPrint("Network image error $e");
          }
        }
      });
      return null;
    }, [_shareImagetext.value]);

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(
          onPress: () {
            if (headlessWebView != null) {
              debugPrint("Disposing Web View");
              headlessWebView == null;
            }
            context.pop();
          },
        ),
        centerTitle: false,
        title: ReusableText(
          text: '${widget.product.category}',
          fontSize: 18.sp,
          fontFamily: AppFont.poppins,
        ),
      ),
      body: SafeArea(
        child: !_isLoading.value
            ? Stack(
                children: [
                  InAppWebView(
                    headlessWebView: headlessWebView,
                    initialUserScripts: UnmodifiableListView([
                      UserScript(
                        source: 'window.S = window.S || {};',
                        injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                      ),
                    ]),
                    onPermissionRequest: (controller, permissionRequest) async {
                      return PermissionResponse(
                        resources: permissionRequest.resources,
                        action: PermissionResponseAction.GRANT,
                      );
                    },
                    initialSettings: InAppWebViewSettings(
                      isInspectable: kDebugMode,
                      userAgent: null,
                      mediaPlaybackRequiresUserGesture: false,
                      useHybridComposition: false,
                      allowFileAccess: true,
                      allowContentAccess: true,
                      allowFileAccessFromFileURLs: true,
                      allowUniversalAccessFromFileURLs: true,
                      allowsInlineMediaPlayback: true,
                      javaScriptEnabled: true,
                      cacheEnabled: false,
                      clearCache: true,
                      clearSessionCache: true,
                      cacheMode: CacheMode.LOAD_NO_CACHE,
                      loadsImagesAutomatically: true,
                      hardwareAcceleration: true,
                    ),
                    preventGestureDelay: true,
                    // initialUrlRequest: URLRequest(url: WebUri(loaduserCred())),
                    onWebViewCreated: (controller) {
                      headlessWebView = null;
                      webViewController = controller;
                      if (webViewController != null) {
                        webViewController?.addJavaScriptHandler(
                            handlerName: "share",
                            callback: (args) {
                              debugPrint("${args}");
                              _shareImagetext.value = args.firstOrNull;

                              return true;
                            });

                        webViewController?.addJavaScriptHandler(
                            handlerName: "initiateData",
                            callback: (args) {
                              // ReusableSnackbar(message: "Method Called").showSnackMessage();
                              sendProductData();
                              return true;
                            });
                      }
                    },
                    onLoadStart: (controller, url) {
                      webViewurl.value = url?.toString() ?? "";
                    },
                    onProgressChanged: (controller, pG) {
                      if (progress == 100) {
                        pullToRefreshController?.endRefreshing();
                      }
                      try {
                        progress.value = pG;
                      } catch (e) {
                        debugPrint("$e");
                      }
                    },
                    onConsoleMessage: (controller, consoleMessage) {
                      debugPrint("Console Message--> ${consoleMessage.message}");
                    },
                    onReceivedError: (controller, request, error) {
                      pullToRefreshController?.endRefreshing();
                    },

                    onLoadStop: (controller, url) async {
                      pullToRefreshController?.endRefreshing();
                      webViewurl.value = url?.toString() ?? "";
                    },
                  ),
                  isShareLoading.value
                      ? Container(
                          width: double.maxFinite,
                          height: double.maxFinite,
                          color: Colors.black.withValues(alpha: 0.6),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 50.h,
                                child: LoadingAnimationWidget.newtonCradle(
                                  color: AppColor.pinkButton,
                                  size: 200.sp,
                                ),
                              ),
                              ReusableText(
                                text: 'Preparing to share... ${downloading.value}%',
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColor.white,
                              )
                            ],
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              )
            : WebViewLoaderWidget(
                progress: progress,
              ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
