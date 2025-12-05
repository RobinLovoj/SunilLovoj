import 'dart:convert';
import 'dart:collection';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lovoj/3dmodel/mock_data/3d_mock_data.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/fabric/repo/add_fabric_repo.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

InAppWebViewController? webViewController;

enum FabricE {
  // Men Clothes
  Shirt,
  Bandhgala_Suit,
  Suits,
  // Women Clothes
  Kurti,
  Women_Shirt,
}

class Stylist3DViewFragment extends StatefulHookWidget {
  Stylist3DViewFragment({super.key});

  @override
  State<Stylist3DViewFragment> createState() => _Stylist3DViewFragmentState();
}

class _Stylist3DViewFragmentState extends State<Stylist3DViewFragment> with AutomaticKeepAliveClientMixin {
  HeadlessInAppWebView? headlessWebView;
  PullToRefreshController? pullToRefreshController;
  InAppWebViewController? webViewController;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    var _isLoading = useState<bool>(false);
    var gender = useState<String>("Men");
    var productCategory = useState<String>("");
    var makingList = useState<List<String>>([]);
    var _shareImagetext = useState<String?>(null);
    var webViewurl = useState<String>("");
    var progress = useState<int>(0);
    var downloading = useState<int>(0);
    var isShareLoading = useState<bool>(false);

    var menAvailableModelList = [
      'Shirt',
      'Suits',
    ];
    var womenAvailableModelList = [
      'Kurti',
      'Shirt',
    ];
    String url = 'https://lovoj-stylist-model.dmjwd3wc0skzu.amplifyapp.com/fabric-form';
    // String url = 'http://192.168.1.16:3000/fabric-form';

    var modelType = useCallback(() {
      if (gender.value == 'Men') {
        switch (productCategory.value) {
          case 'Shirt':
            return FabricE.Shirt;
          case 'Suits':
            return FabricE.Suits;
          default:
            return FabricE.Shirt;
        }
      } else {
        switch (productCategory.value) {
          case 'Kurti':
            return FabricE.Kurti;
          case 'Shirt':
            return FabricE.Women_Shirt;
          default:
            return FabricE.Shirt;
        }
      }
    }, [productCategory.value]);

    String loaduserCred() {
      LoginModel? authData = context.read<GlobalDataCubit>().loginModel;
      if (authData != null) {
        String jsonString = json.encode({...authData.toJson(), 'token': sl<DioClient>().token});
        debugPrint("${jsonString}");
        debugPrint("Customizing: ${modelType().toString().replaceAll("_", " ")}");
        String paramName =
            '?fabric=${modelType().toString().replaceAll("_", " ").replaceAll("FabricE.", "")}&device=${Platform.operatingSystem}&encoded';
        String formBody = paramName + '=' + Uri.encodeQueryComponent(jsonString);
        debugPrint("Customizing $formBody", wrapWidth: 10000000000);
        return url + formBody;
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
        if (productCategory.value.isNotEmpty) {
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
            initialSettings: InAppWebViewSettings(isInspectable: kDebugMode),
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
              await Clipboard.setData(ClipboardData(text: "${url?.toString()}"));
            },
            onProgressChanged: (controller, pG) {
              progress.value = pG;
            },
            onLoadStop: (controller, url) async {
              webViewurl.value = url?.toString() ?? '';
              _isLoading.value = false;

              Future.delayed(Duration(seconds: 1), () {
                try {
                  webViewController?.evaluateJavascript(source: '''
             
                        if(document.getElementById("shareHandler")){
                                console.log("Setting Event Listener",document.getElementById("shareHandler").innerText);
                                var element = document.getElementById("shareHandler");

                 
                                element.addEventListener('click',()=>{
                                  console.log("Listner Set at","share");
                                  window.flutter_inappwebview.callHandler('share',document.getElementById("shareHandler").innerText);
                                });
                            }
                               if(document.getElementById("uploadFabricApp")){
                                console.log("Setting Event Listener",document.getElementById("uploadFabricApp").innerText);
                                var element = document.getElementById("uploadFabricApp");

                 
                                element.addEventListener('click',()=>{
                                  console.log("Listner Set at","Upload Image");
                                  window.flutter_inappwebview.callHandler('uploadImage',document.getElementById("uploadFabricApp").innerText);
                                });
                            }
                 
                     
                    ''');
                } catch (e) {
                  debugPrint("Error: $e");
                }
              });
            },
          );

          var headlessWebViewInstance = this.headlessWebView;
          if (headlessWebViewInstance != null && !headlessWebViewInstance.isRunning()) {
            await headlessWebViewInstance.run();
          }
        } else {
          if (headlessWebView != null) {
            headlessWebView = null;
          }
        }
      });
      return () {
        headlessWebView?.dispose();
      };
    }, [productCategory.value]);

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

    void imageUploadHandler() {
      ReusableImagePicker().imagePicker(context: context, isFabric: true).then((file) async {
        if (file != null) {
          String? imageUrl = await sl<AddFabricRepo>().uploadImage(file);
          if (imageUrl != null) {
            webViewController?.evaluateJavascript(source: '''

                 setUploadedFabric("$imageUrl");
                  ''');
          } else {
            debugPrint("Error Uploading File to Server");
          }
        }
      }).catchError((e) {
        debugPrint("Error Getting File");
      });
    }

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(
          onPress: () {
            if (productCategory.value.isNotEmpty) {
              productCategory.value = '';
              productCategory.notifyListeners();
            } else {
              context.pop();
            }
          },
        ),
        title: ReusableText(
          text: '3D View',
          fontSize: 18.sp,
          fontFamily: AppFont.poppins,
        ),
        actions: [
          SizedBox(
            width: 14.w,
          )
        ],
      ),
      body: SafeArea(
        child: gender.value.trim().isEmpty || productCategory.value.trim().isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 15.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ReusableButton(
                        onPressed: () {
                          gender.value = 'Men';
                          gender.notifyListeners();
                        },
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(right: 10.w),
                          child: ReusableSvg(
                            imageName: gender.value.toString() == 'Men' ? SvgImages.men_inactive : SvgImages.men_active,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                        width: 123.w,
                        hight: 45.h,
                        text: getTranslated('Men', context),
                        fontSize: 20.sp,
                        borderSideColor: AppColor.pinkButton,
                        boderWidth: 1.w,
                        buttonBackgroundColor: gender.value.toString() == 'Men' ? AppColor.pinkButton : AppColor.white,
                        borderRadius: 7.8.r,
                        textColor: gender.value.toString() == 'Men' ? AppColor.white : AppColor.pinkButton,
                        fontFamily: AppFont.jost,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(
                        width: 11.w,
                      ),
                      ReusableButton(
                        onPressed: () {
                          gender.value = 'Women';
                          gender.notifyListeners();
                        },
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(right: 10.w),
                          child: ReusableSvg(
                            imageName:
                                gender.value.toString() == 'Women' ? SvgImages.women_inactive : SvgImages.women_active,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                        text: getTranslated('Women', context),
                        width: 123.w,
                        hight: 45.h,
                        buttonBackgroundColor:
                            gender.value.toString() == 'Women' ? AppColor.pinkButton : AppColor.white,
                        boderWidth: 1.w,
                        borderSideColor: AppColor.pinkButton,
                        fontSize: 20.sp,
                        borderRadius: 7.8.r,
                        textColor: gender.value.toString() == 'Women' ? AppColor.white : AppColor.pinkButton,
                        fontFamily: AppFont.jost,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  gender.value.isNotEmpty
                      ? SizedBox(
                          width: MediaQuery.sizeOf(context).width - 40.w,
                          height:
                              ((gender.value == "Men" ? menCategories : womenCategories).length / 3).round() * 140.h,
                          child: GridView.builder(
                            padding: EdgeInsets.symmetric(
                              vertical: 10.h,
                            ),
                            shrinkWrap: true,
                            itemCount: (gender.value == "Men" ? menCategories : womenCategories).length,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 15.w,
                              crossAxisSpacing: 15.w,
                              mainAxisExtent: 115.w,
                            ),
                            itemBuilder: (context, index) {
                              var catItem = gender.value == "Men" ? menCategories[index] : womenCategories[index];
                              return GestureDetector(
                                onTap: () {
                                  if ((gender.value == 'Men' && menAvailableModelList.contains(catItem.name)) ||
                                      (gender.value == 'Women' && womenAvailableModelList.contains(catItem.name))) {
                                    productCategory.value = catItem.name;
                                    productCategory.notifyListeners();
                                    _isLoading.value = true;
                                    _isLoading.notifyListeners();
                                  } else {
                                    ReusableSnackbar(
                                      message: 'Coming Soon',
                                      backgroundColor: AppColor.pinkButton,
                                    ).showSnackMessage();
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 8.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColor.white,
                                    border: Border.all(
                                      width: productCategory.value == catItem.name ? 2.5.w : 1.w,
                                      color: (gender.value == 'Men' && menAvailableModelList.contains(catItem.name)) ||
                                              (gender.value == 'Women' &&
                                                  womenAvailableModelList.contains(catItem.name))
                                          ? Colors.green
                                          : Colors.grey[300]!,

                                      // productCategory.value == catItem.name ? AppColor.pinkText : Colors.grey[300]!,
                                    ),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          ReusableImage(
                                            assetsImageName: catItem.image,
                                            reusableImageType: ReusableImageType.Assets,
                                            boxFit: BoxFit.contain,
                                            height: 55.w,
                                            width: 55.w,
                                          ),
                                          ReusableText(
                                            text: catItem.name,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              )
            : !_isLoading.value
                ? Stack(
                    children: [
                      InAppWebView(
                        key: UniqueKey(),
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
                                handlerName: "uploadImage",
                                callback: (args) {
                                  debugPrint("Upload Image ${args}");
                                  imageUploadHandler();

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
                          progress.value = pG;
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

                          Future.delayed(Duration(seconds: 1), () {
                            try {
                              webViewController?.evaluateJavascript(source: '''
                                 
                            if(document.getElementById("shareHandler")){
                                    console.log("Setting Event Listener",document.getElementById("shareHandler").innerText);
                                    var element = document.getElementById("shareHandler");
                                  
                     
                                    element.addEventListener('click',()=>{
                                      console.log("Listner Set at","share");
                                      window.flutter_inappwebview.callHandler('share',document.getElementById("shareHandler").innerText);
                                    });
                                }
                    setAuthToken("${context.read<GlobalDataCubit>().token.toString()}");
                    setAuthToken("${context.read<GlobalDataCubit>().token.toString()}");
                    setAuthToken("${context.read<GlobalDataCubit>().token.toString()}");
                    setAuthToken("${context.read<GlobalDataCubit>().token.toString()}");
                    
                    
                      
                        
                                   
                         
                        ''');
                            } catch (e) {
                              debugPrint("Error: $e");
                            }
                          });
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
                : Container(
                    color: Colors.white.withValues(alpha: 0.6),
                    width: double.maxFinite,
                    height: 600.h,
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
                  ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
