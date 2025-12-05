part of '../../presentation/3d_order_page.dart';

class ThreeDProductPage extends HookWidget {
  final Function(InAppWebViewController controller, String view) onViewChange;
  
  const ThreeDProductPage({
    super.key,
    required this.onViewChange,
  });

  @override
  Widget build(BuildContext context) {
    final isLoading = useState<bool>(false);
    final shareImageText = useState<String?>(null);
    final webViewUrl = useState<String>("");
    final progress = useState<int>(0);
    final downloading = useState<int>(0);
    final isShareLoading = useState<bool>(false);
    var currentView = useState<String>("/product/list");

    // References for webView controllers
    final webViewController = useRef<InAppWebViewController?>(null);
    final headlessWebView = useRef<HeadlessInAppWebView?>(null);
    final pullToRefreshController = useRef<PullToRefreshController?>(null);

    // Generate URL for WebView with user credentials
    final webViewLoadUrl = useMemoized(() {
      final Map<String, dynamic> urlData = {
        "customerId": QuickOrderFormState().order.value.orderCustomer?.id,
        "token": context.read<GlobalDataCubit>().token
      };
      if (QuickOrderFormState().order.value.orderCustomer != null &&
          QuickOrderFormState().order.value.orderCustomer!.id != null &&
          QuickOrderFormState().order.value.orderCustomer!.id!.isNotEmpty) {
        final String jsonString = json.encode(urlData);

        final String paramas = '?device=${Platform.operatingSystem}' + '&encoded';

        String webUri = ApiUrls.three_d_base_url + ApiUrls.three_d_model_endpoint;

        debugPrint("WebView Url: ${webUri + paramas + '=' + Uri.encodeQueryComponent(jsonString)}");

        return webUri + paramas + '=' + Uri.encodeQueryComponent(jsonString);
      }
      return '';
    }, [QuickOrderFormState().order.value.orderCustomer?.id, context.read<GlobalDataCubit>().token]);

    // Setup web view settings once
    final webViewSettings = useMemoized(
        () => InAppWebViewSettings(
              isInspectable: kDebugMode,
              mediaPlaybackRequiresUserGesture: false,
              useHybridComposition: true,
              allowFileAccess: true,
              allowsBackForwardNavigationGestures: true,
              allowsLinkPreview: false,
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
        []);
            

           final handleScanFabric = useCallback(() {
      Future.microtask(() async {
        try {
          Barcode? scanedData = await GoRouter.maybeOf(context)?.push(AppRouteName.qRCodePage);
          debugPrint("Scan Fabric $scanedData");
          if (scanedData != null && scanedData.rawValue != null && scanedData.rawValue!.isNotEmpty) {
            final String fabricId = scanedData.rawValue!.split('/').last;
            debugPrint("Scan Fabric Id $fabricId");
            webViewController.value?.evaluateJavascript(source: '''setScanFabric("$fabricId");''');
          } else {
            debugPrint("Scaned Data is null");
          }
        } catch (e) {
          debugPrint("Error handling image upload: $e");
        }
      });
    }, []);

    // Initialize pull-to-refresh controller
    useEffect(() {
      if (kIsWeb || ![TargetPlatform.iOS, TargetPlatform.android].contains(defaultTargetPlatform)) {
        pullToRefreshController.value = null;
        return;
      }

      pullToRefreshController.value = PullToRefreshController(
        settings: PullToRefreshSettings(color: AppColor.pinkButton),
        onRefresh: () async {
          if (defaultTargetPlatform == TargetPlatform.android) {
            webViewController.value?.reload();
          } else if (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS) {
            final currentUrl = await webViewController.value?.getUrl();
            webViewController.value?.loadUrl(urlRequest: URLRequest(url: currentUrl));
          }
        },
      );

      return null;
    }, [QuickOrderFormState().order.value.orderCustomer?.id]);

    useEffect(() {
      // Clean up previous headless webview
      final cleanup = headlessWebView.value?.dispose;

      if (QuickOrderFormState().order.value.orderCustomer?.id == null || webViewLoadUrl.isEmpty) {
        headlessWebView.value = null;
        return cleanup;
      }

      try {
        isLoading.value = true;
      } catch (e) {
        debugPrint("Error updating notifier Staus $e");
      }

      headlessWebView.value = HeadlessInAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(webViewLoadUrl)),
        initialSettings: webViewSettings,
        pullToRefreshController: pullToRefreshController.value,
        onWebViewCreated: (controller) {
          webViewController.value = controller;
        },
        
        onLoadStart: (controller, url) {
          try {
            webViewUrl.value = url?.toString() ?? '';
          } catch (e) {
            debugPrint("Error updating notifier Staus $e");
          }
        },
        onProgressChanged: (controller, p) {
          try {
            progress.value = p;
          } catch (e) {
            debugPrint("Error updating notifier Staus $e");
          }
        },
        onLoadStop: (controller, url) {
          try {
            webViewUrl.value = url?.toString() ?? '';
            isLoading.value = false;
          } catch (e) {
            debugPrint("Error updating notifier Staus $e");
          }
        },
      );

      // Run the headless webview
      Future.microtask(() async {
        if (headlessWebView.value != null && !headlessWebView.value!.isRunning()) {
          await headlessWebView.value!.run();
        }
      });
      return cleanup;
    }, [QuickOrderFormState().order.value.orderCustomer?.id]);

    // Handle image sharing
    useEffect(() {
      if (shareImageText.value == null) return null;

      Future.microtask(() async {
        try {
          isShareLoading.value = true;
        } catch (e) {
          debugPrint("Error updating notifier Staus $e");
        }
        final String imageUrl = shareImageText.value!.replaceAll("Check out this product! ", "");
        final Dio dio = Dio();

        try {
          final directory = await getTemporaryDirectory();
          final filePath = '${directory.path}/model_image_${DateTime.now().microsecondsSinceEpoch}.png';

          await dio.download(
            imageUrl,
            filePath,
            onReceiveProgress: (received, total) {
              if (total != -1) {
                try {
                  downloading.value = (received / total * 100).round();
                } catch (e) {
                  debugPrint("Error updating notifier Staus $e");
                }
              }
            },
          );

          try {
            isShareLoading.value = false;
          } catch (e) {
            debugPrint("Error updating notifier Staus $e");
          }
          await Share.shareXFiles([XFile(filePath)],
              subject: shareImageText.value ?? 'NA', text: shareImageText.value ?? 'NA');
        } catch (e) {
          try {
            isShareLoading.value = false;
          } catch (e) {
            debugPrint("Error updating notifier Staus $e");
          }
          await Share.share(shareImageText.value ?? 'NA');
          debugPrint("Network image error $e");
        }
      });

      return null;
    }, [shareImageText.value]);

    // Image upload handler function
    final handleImageUpload = useCallback(() {
      Future.microtask(() async {
        try {
          final ctx = sl<NavigationService>().navigatorKey.currentContext;
          final file = await ReusableImagePicker().imagePicker(context: ctx ?? context, isFabric: true);
          if (file == null) return;

          final String? imageUrl = await sl<AddFabricRepo>().uploadImage(file);
          if (imageUrl == null) {
            debugPrint("Error Uploading File to Server");
            return;
          }

          webViewController.value?.evaluateJavascript(source: '''setUploadedFabric("$imageUrl");''');
        } catch (e) {
          debugPrint("Error handling image upload: $e");
        }
      });
    }, []);

    return _buildWebViewContent(
      isLoading: isLoading.value,
      isShareLoading: isShareLoading.value,
      downloading: downloading.value,
      progress: progress,
      handleImageUpload: handleImageUpload,
      handleScanFabric: handleScanFabric,
      shareImageText: (text) => shareImageText.value = text,
      webViewSettings: webViewSettings,
      headlessWebView: headlessWebView.value,
      webViewController: webViewController,
      webViewUrl: webViewUrl,
      currentView: currentView,
      onViewChange: onViewChange,
    );
  }

  // Extracted WebView content builder for better readability
  Widget _buildWebViewContent({
    required bool isLoading,
    required bool isShareLoading,
    required int downloading,
    required ValueNotifier<int> progress,
    required Function() handleImageUpload,
    required Function() handleScanFabric,
    required Function(String) shareImageText,
    required InAppWebViewSettings webViewSettings,
    required HeadlessInAppWebView? headlessWebView,
    required ObjectRef<InAppWebViewController?> webViewController,
    required ValueNotifier<String> webViewUrl,
    required ValueNotifier<String> currentView,
    required Function(InAppWebViewController controller, String view) onViewChange,
  }) {
    if (isLoading) {
      return WebViewLoaderWidget(progress: progress);
    }

    return Stack(
      children: [
        InAppWebView(
          headlessWebView: headlessWebView,
          onPermissionRequest: (controller, request) async {
            return PermissionResponse(
              resources: request.resources,
              action: PermissionResponseAction.GRANT,
            );
          },
          initialSettings: webViewSettings,
          preventGestureDelay: true,
          onWebViewCreated: (controller) {
            webViewController.value = controller;
            
             controller.addJavaScriptHandler(
                handlerName: "scanFabric",
                callback: (args) {
                  debugPrint("Scan Fabric");
                  handleScanFabric.call();
                  return true;
                });

            controller.addJavaScriptHandler(
              handlerName: "changeStep",
              callback: (arguments) {
                if (arguments.isNotEmpty) {
                  try {
                    currentView.value = arguments.first;
                    onViewChange(controller, arguments.first);
                  } catch (e) {
                    debugPrint("Error updating notifier $e");
                  }
                }
                return true;
              },
            );
            controller.addJavaScriptHandler(
              handlerName: "saveContinue",
              callback: (arguments) {
                try {
                  onViewChange(controller, "saveContinue");
                } catch (e) {
                  debugPrint("Error updating notifier $e");
                }

                return true;
              },
            );

            // Add JavaScript handlers
            controller.addJavaScriptHandler(
                handlerName: "share",
                callback: (args) {
                  debugPrint("Share $args");
                  if (args.isNotEmpty) {
                    shareImageText(args.first.toString());
                  }
                  return true;
                });

            controller.addJavaScriptHandler(
                handlerName: "uploadImage",
                callback: (args) {
                  handleImageUpload();
                  return true;
                });
          },
          onLoadStart: (controller, url) {
            webViewUrl.value = url?.toString() ?? "";
          },
          onProgressChanged: (controller, p) {
            try {
              progress.value = p;
            } catch (e) {
              debugPrint("Error updating notifier Staus $e");
            }
          },
          onConsoleMessage: (controller, message) {
            debugPrint("Console Message--> ${message.message}");
          },
          onLoadStop: (controller, url) {
            try {
              webViewUrl.value = url?.toString() ?? "";
            } catch (e) {
              debugPrint("Error updating notifier Staus $e");
            }
          },
        ),
        if (isShareLoading)
          Container(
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
                  text: 'Preparing to share... $downloading%',
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.white,
                )
              ],
            ),
          ),
      ],
    );
  }
}