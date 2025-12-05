import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/splash/bloc/splash_bloc.dart';

enum HtmlType { PRIVACY_POLICY, TERMS_OF_USE }

class HtmlViewerPage extends HookWidget {
  final HtmlType htmlType;
  final bool showNextButton;

  const HtmlViewerPage({
    super.key,
    this.htmlType = HtmlType.PRIVACY_POLICY,
    this.showNextButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final isLoading = useState<bool>(true);
    final errorOccurred = useState<bool>(false);
    final webViewController = useRef<InAppWebViewController?>(null);

    String sanitizeContent(String html) {
      // Remove any script tags to avoid executing unknown JS inside the policy/terms content
      return html.replaceAll(RegExp(r'<script[\s\S]*?<\/script>', caseSensitive: false), '');
    }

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
        javaScriptEnabled: false,
        cacheEnabled: false,
        clearCache: true,
        clearSessionCache: true,
        cacheMode: CacheMode.LOAD_NO_CACHE,
        loadsImagesAutomatically: true,
        hardwareAcceleration: true,
      ),
    );

    String getPageTitle() {
      return htmlType == HtmlType.PRIVACY_POLICY ? 'Privacy Policy' : 'Terms of Use';
    }

    String? getContent() {
      return htmlType == HtmlType.PRIVACY_POLICY
          ? context.read<GlobalDataCubit>().privacy_policy
          : context.read<GlobalDataCubit>().terms_of_use;
    }

    void fetchContent() {
      isLoading.value = true;
      errorOccurred.value = false;
      BlocProvider.of<SplashBloc>(context).add(SplashGetPrivacyEvent(context: context));
    }

    // Fetch content on first load
    useEffect(() {
      final content = getContent();
      if (content == null || content.isEmpty) {
        fetchContent();
      } else {
        isLoading.value = false;
      }
      return null;
    }, [context.watch<GlobalDataCubit>().privacy_policy, context.watch<GlobalDataCubit>().terms_of_use]);

    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashError) {
          isLoading.value = false;
          errorOccurred.value = true;
        }
        if (state is SplashPrivacySuccess) {
          final content = getContent();
          if (content != null && content.isNotEmpty) {
            errorOccurred.value = false;
            webViewController.value?.loadData(data: sanitizeContent(content));
          } else {
            errorOccurred.value = true;
          }
        }
      },
      child: Scaffold(
        appBar: ReusableAppBar(
          leading: ReusablebackButton(
            onPress: () => context.pop(true),
          ),
          title: ReusableText(
            text: getPageTitle(),
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: AppColor.black,
          ),
          centerTitle: true,
        ),
        body: HookBuilder(
          builder: (context) {
            if (isLoading.value) {
              return Center(
                child: ReusableCircularProgress.dotProgressIndicator(),
              );
            }

            if (errorOccurred.value) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ReusableText(
                    text: 'Failed to load content',
                    fontSize: 16.sp,
                    color: Colors.red,
                  ),
                  SizedBox(height: 16.h),
                  ReusableButton(
                    onPressed: fetchContent,
                    buttonBackgroundColor: AppColor.primaryColor,
                    text: 'Retry',
                    textColor: Colors.white,
                    hight: 40.h,
                    width: 120.w,
                  ),
                ],
              );
            }

            return InAppWebView(
              initialData: InAppWebViewInitialData(data: sanitizeContent(getContent() ?? "")),
              initialSettings: webViewSettings,
              onWebViewCreated: (controller) {
                webViewController.value = controller;
              },
              onReceivedError: (controller, request, error) {
                isLoading.value = false;
                errorOccurred.value = true;
              },
            );
          },
        ),
      ),
    );
  }
}
