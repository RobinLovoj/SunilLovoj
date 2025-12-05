import 'dart:convert';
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
import 'package:lovoj/3dmodel/mock_data/3d_mock_data.dart';
import 'package:lovoj/3dmodel/presentation/3d_category_widget.dart';
import 'package:lovoj/3dmodel/presentation/webiview_loader.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/fabric/repo/add_fabric_repo.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ThreeDModelViewer extends HookWidget {
  const ThreeDModelViewer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gender = useState<String>("Men");
    final productCategory = useState<String>("");
    final isLoading = useState<bool>(false);
    final shareImageText = useState<String?>(null);
    final webViewUrl = useState<String>("");
    final progress = useState<int>(0);
    final downloading = useState<int>(0);
    final isShareLoading = useState<bool>(false);
    final tempUrlController = useTextEditingController();

    final webViewController = useRef<InAppWebViewController?>(null);
    final headlessWebView = useRef<HeadlessInAppWebView?>(null);
    final pullToRefreshController = useRef<PullToRefreshController?>(null);

    final makingList = useMemoized(() {
      return context.read<GlobalDataCubit>().loginModel?.user?.makingProductList ?? [];
    }, []);

    final modelType = useMemoized(() {
      final String category = productCategory.value.replaceAll("\n", " ");
      if (gender.value == 'Men') {
        switch (category) {
          case 'Shirt':
            return FabricE.Shirt;
          case 'Suits':
            return FabricE.Suits;
          case 'Bandhgala Suit':
            return FabricE.Bandhgala_Suit;
          case 'Half Jacket':
            return FabricE.Half_Jacket;
          case 'Trench Coat':
            return FabricE.Trench_Coat;
          case 'Abayas':
            return FabricE.Abayas;
          case 'Polo T-Shirt':
            return FabricE.Polo_T_Shirt;
          case 'Hawaiian Shirt':
            return FabricE.Hawaiian_Shirt;
          case 'Field Jacket':
            return FabricE.Field_Jacket;
          case 'Waist Coat':
            return FabricE.Waist_Coat;
          case 'Sherwani':
            return FabricE.Sherwani;
          case 'Trousers':
            return FabricE.Trousers;
          case 'Casual Trousers':
            return FabricE.Casual_Trousers;
          // case 'Hoodie':
          //   return FabricE.Hoodie;
          case 'Joggers':
            return FabricE.Joggers;
          case 'Wool Coat':
            return FabricE.Wool_Coat;
          // case 'Sweatshirt':
          //   return FabricE.Sweatshirt;
          default:
            return FabricE.Shirt;
        }
      } else {
        switch (category) {
          case 'Kurti':
            return FabricE.Kurti;
          case 'Shirt':
            return FabricE.Women_Shirt;
          case 'Suits':
            return FabricE.Women_Suit;
          case 'Trench Coat':
            return FabricE.Women_Trench_Coat;
          case 'One Piece Dress':
            return FabricE.One_Piece_Dress;
          case 'Abayas':
            return FabricE.Women_Abayas;
          case 'Skirt':
            return FabricE.Skirt;
          
          case 'Women Anarkali Suit':
            return FabricE.Women_Anarkali_Suit;
          case 'Gown':
            return FabricE.Gown;
          case 'Top':
            return FabricE.Top;
          case 'Sarees':
            return FabricE.Sarees;
          case 'Palazzo':
            return FabricE.Palazzo;
          case 'Draped Top':
            return FabricE.Draped_Top;
          case 'Draped Dress':
            return FabricE.Draped_Dress;
          case 'Kaftan':
            return FabricE.Kaftan;
          case 'Lehenga':
            return FabricE.Lehenga;
          default:
            return FabricE.Women_Shirt;
        }
      }
    }, [gender.value, productCategory.value]);

    final webViewLoadUrl = useMemoized(() {
      final LoginModel? authData = context.read<GlobalDataCubit>().loginModel;
      if (authData == null || productCategory.value.isEmpty) return '';

      final String jsonString = json.encode({...authData.toJson(), 'token': sl<DioClient>().token});
      final String fabricType =
          modelType == FabricE.Polo_T_Shirt ? "Polo T-Shirt" : modelType.name.toString().replaceAll("_", " ");
      // final String fabricType = modelType.name.toString().replaceAll("_", " ");
      String paramName = '?fabric=${Uri.encodeComponent(fabricType)}';
      final String paramas = '&device=${Platform.operatingSystem}'
          '&storeId=${authData.user!.storeId}'
          '&encoded';

      paramName += "${modelType == FabricE.Suits || modelType == FabricE.Women_Suit ? "&addOn=Pant" : ""}$paramas";

      String webUri = tempUrlController.text.isNotEmpty ? tempUrlController.text : ApiUrls.Three_d_Viewurl;

      debugPrint("WebView Url: ${webUri + paramName + '=' + Uri.encodeQueryComponent(jsonString)}");
      return webUri + paramName + '=' + Uri.encodeQueryComponent(jsonString);
    }, [productCategory.value, modelType]);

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
    }, []);

    useEffect(() {
      final cleanup = headlessWebView.value?.dispose;

      if (productCategory.value.isEmpty || webViewLoadUrl.isEmpty) {
        headlessWebView.value = null;
        return cleanup;
      }

      isLoading.value = true;

      headlessWebView.value = HeadlessInAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(webViewLoadUrl)),
        initialSettings: webViewSettings,
        pullToRefreshController: pullToRefreshController.value,
        onWebViewCreated: (controller) {
          webViewController.value = controller;
        },
        onLoadStart: (controller, url) {
          webViewUrl.value = url?.toString() ?? '';
        },
        onProgressChanged: (controller, p) {
          progress.value = p;
        },
        onLoadStop: (controller, url) {
          webViewUrl.value = url?.toString() ?? '';
          isLoading.value = false;
        },
      );

      Future.microtask(() async {
        if (headlessWebView.value != null && !headlessWebView.value!.isRunning()) {
          await headlessWebView.value!.run();
        }
      });

      return cleanup;
    }, [productCategory.value, webViewLoadUrl]);

    useEffect(() {
      if (shareImageText.value == null) return null;

      Future.microtask(() async {
        isShareLoading.value = true;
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
                downloading.value = (received / total * 100).round();
              }
            },
          );

          isShareLoading.value = false;
          await Share.shareXFiles([XFile(filePath)],
              subject: shareImageText.value ?? 'NA', text: shareImageText.value ?? 'NA');
        } catch (e) {
          isShareLoading.value = false;
          await Share.share(shareImageText.value ?? 'NA');
          debugPrint("Network image error $e");
        }
      });

      return null;
    }, [shareImageText.value]);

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

    final handleBackPress = useCallback(() {
      if (productCategory.value.isNotEmpty) {
        productCategory.value = '';
      } else {
        context.pop();
      }
    }, [productCategory.value]);

    // Determine if we should show the category selection page
    final shouldShowCategoryPage = gender.value.trim().isEmpty || productCategory.value.trim().isEmpty;

    final tablet = useListenable(isTablet);

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(onPress: handleBackPress),
        title: ReusableText(
          text: '3D Model',
          fontSize: tablet.value ? 24.sp : 18.sp,
          fontFamily: AppFont.poppins,
        ),
      ),
      body: SafeArea(
        child: shouldShowCategoryPage
            ? Container(
                child: ThreeDCateogryPage(
                  gender: gender,
                  isLoading: isLoading,
                  productCategory: productCategory,
                  makingList: ValueNotifier(makingList),
                  controller: tempUrlController,
                ),
              )
            : _buildWebViewContent(
                isLoading: isLoading.value,
                isShareLoading: isShareLoading.value,
                downloading: downloading.value,
                progress: progress,
                handleImageUpload: handleImageUpload,
                shareImageText: (text) => shareImageText.value = text,
                scanFabric: handleScanFabric,
                webViewSettings: webViewSettings,
                headlessWebView: headlessWebView.value,
                webViewController: webViewController,
                webViewUrl: webViewUrl,
              ),
      ),
    );
  }

  Widget _buildWebViewContent({
    required bool isLoading,
    required bool isShareLoading,
    required int downloading,
    required ValueNotifier<int> progress,
    required Function() handleImageUpload,
    required Function(String) shareImageText,
    required VoidCallback scanFabric,
    required InAppWebViewSettings webViewSettings,
    required HeadlessInAppWebView? headlessWebView,
    required ObjectRef<InAppWebViewController?> webViewController,
    required ValueNotifier<String> webViewUrl,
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

            // Add JavaScript handlers
            controller.addJavaScriptHandler(
                handlerName: "share",
                callback: (args) {
                  if (args.isNotEmpty) {
                    shareImageText(args.first.toString());
                  }
                  return true;
                });

            controller.addJavaScriptHandler(
                handlerName: "scanFabric",
                callback: (args) {
                  debugPrint("Scan Fabric");
                  scanFabric.call();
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
            progress.value = p;
          },
          onConsoleMessage: (controller, message) {
            debugPrint("Console Message--> ${message.message}");
          },
          onLoadStop: (controller, url) {
            webViewUrl.value = url?.toString() ?? "";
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
