import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_Setup_state.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_bloc.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_event.dart';
import 'package:lovoj/lovoj_setup/widget/apply_website_popup.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:url_launcher/url_launcher.dart';

enum LovojProcessState { still, processing, done }

class LovojSetupPage extends HookWidget {
  const LovojSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final socket = useMemoized(() => LovojSocket());
    var _status = useState<LovojProcessState>(LovojProcessState.still);
    var _socketStream = useStream(socket.listen('storeUpdatedforsuperadmin'));
    final tablet = useListenable(isTablet);
    useEffect(() {
      LoginModel log = context.read<GlobalDataCubit>().loginModel ?? LoginModel();
      if (log.user != null && log.user!.websitePermission == true && log.user!.superAdminPermission == true) {
        _status.value = LovojProcessState.done;
      } else if (log.user != null && log.user!.websitePermission == true && log.user!.superAdminPermission == false) {
        _status.value = LovojProcessState.processing;
      } else {
        _status.value = LovojProcessState.still;
      }

      return null;
    }, []);

    useEffect(() {
      if (_socketStream.data != null) {
        User user = User.fromJson(_socketStream.data);
        if (user.websitePermission == true && user.superAdminPermission == true) {
          _status.value = LovojProcessState.done;
          context.read<GlobalDataCubit>().loginModel!.user!.websitePermission = user.websitePermission;
          context.read<GlobalDataCubit>().loginModel!.user!.superAdminPermission = user.superAdminPermission;
        } else if (user.websitePermission == true && user.superAdminPermission == false) {
          context.read<GlobalDataCubit>().loginModel!.user!.websitePermission = user.websitePermission;
          context.read<GlobalDataCubit>().loginModel!.user!.superAdminPermission = user.superAdminPermission;
          _status.value = LovojProcessState.processing;
        } else {
          _status.value = LovojProcessState.still;
        } //
      }
      debugPrint("Socket Stream --> ${_socketStream.data}");
      return () {};
    }, [_socketStream.data]);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Lovoj Setup",
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontFamily: AppFont.roboto,
          fontWeight: FontWeight.w500,
          color: Color(0xff000000),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: BlocConsumer<LovojSetupBloc, LovojSetupState>(
          listener: (context, state) {
            if (state is LovojSetupAppliedState && state.result.store != null) {
              context.read<GlobalDataCubit>().loginModel!.user!.websitePermission =
                  state.result.store?.websitePermission ?? false;
              context.read<GlobalDataCubit>().loginModel!.user!.superAdminPermission =
                  state.result.store?.superAdminPermission ?? false;
              LoginModel log = context.read<GlobalDataCubit>().loginModel ?? LoginModel();
              if (log.user != null && log.user!.websitePermission == true && log.user!.superAdminPermission == true) {
                _status.value = LovojProcessState.done;
                _status.notifyListeners();
              } else if (log.user != null &&
                  log.user!.websitePermission == true &&
                  log.user!.superAdminPermission == false) {
                _status.value = LovojProcessState.processing;
                _status.notifyListeners();
              } else {
                _status.value = LovojProcessState.still;
                _status.notifyListeners();
              }
            }
          },
          builder: (context, state) {
            return Container(
              alignment: Alignment.center,
              padding:
                  EdgeInsets.symmetric(horizontal: tablet.value ? 34.w : 24.w, vertical: tablet.value ? 34.h : 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _status.value == LovojProcessState.done
                      ? Lottie.asset(
                          'assets/json/aproved.json',
                        )
                      : _status.value == LovojProcessState.processing
                          ? Lottie.asset(
                              'assets/json/webPending.json',
                            )
                          : Lottie.asset(
                              'assets/json/websiteConnection.json',
                            ),
                  // ReusableImage(
                  //   assetsImageName: _status.value == LovojProcessState.done
                  //       ? PngImages.websiteConn
                  //       : _status.value == LovojProcessState.processing
                  //           ? PngImages.websiteReq
                  //           : PngImages.websiteImg,
                  //   reusableImageType: ReusableImageType.Assets,
                  //   boxFit: BoxFit.cover,
                  //   width: double.maxFinite,
                  //   height: 250.h,
                  // ),
                  ReusableText(
                    textAlign: TextAlign.center,
                    text: _status.value == LovojProcessState.done
                        ? "Your Request have been approved to link with Lovoj Website"
                        : _status.value == LovojProcessState.processing
                            ? "You have requested to link with Lovoj Website"
                            : "Do you want to apply for Lovoj WebSite?",
                    maxLines: 3,
                    fontSize: tablet.value ? 20.sp : 18.sp,
                    fontFamily: AppFont.roboto,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff000000),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  _status.value == LovojProcessState.done
                      ? Column(
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          // mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Animate(
                              effects: [
                                ShakeEffect(
                                  hz: 2,
                                  rotation: 0,
                                  delay: Duration(seconds: 1),
                                  duration: Duration(seconds: 1),
                                  curve: Curves.easeIn,
                                  offset: Offset(5, 0),
                                ),
                              ],
                              autoPlay: true,
                              onPlay: (controller) => controller.repeat(),
                              child: ReusableButton(
                                width: double.maxFinite,
                                hight: tablet.value ? 52.h : 47.h,
                                borderRadius: 12.r,
                                isLoading: state is LovojSetupLoadingState,
                                isBoxDecoration: true,
                                buttonBackgroundColor: AppColor.white,
                                borderSideColor: AppColor.pinkButton,
                                textColor: AppColor.black,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                onPressed: () async {
                                  websitePausePop(
                                    context: context,
                                    callback: () {
                                      BlocProvider.of<LovojSetupBloc>(context).add(
                                        LovojSetupApplyEvent(
                                          storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                                        ),
                                      );
                                    },
                                  );
                                },
                                text: "Pause Connection With Website",
                                style: TextStyle(
                                    fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                              ),
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            Animate(
                              effects: [
                                ShakeEffect(
                                  hz: 2,
                                  rotation: 0,
                                  delay: Duration(seconds: 1),
                                  duration: Duration(seconds: 1),
                                  curve: Curves.easeIn,
                                  offset: Offset(5, 0),
                                ),
                              ],
                              autoPlay: true,
                              onPlay: (controller) => controller.repeat(),
                              child: ReusableButton(
                                width: double.maxFinite,
                                hight: tablet.value ? 52.h : 47.h,
                                borderRadius: 12.r,
                                isLoading: state is LovojSetupLoadingState,
                                isBoxDecoration: true,
                                loadingColorLeftDot: AppColor.white,
                                loadingColorRightDot: AppColor.white,
                                fontSize: 14.sp,
                                onPressed: () async {
                                  launchUrl(Uri.parse(
                                      'https://admin.lovoj.com/login?token=${context.read<GlobalDataCubit>().token}'));
                                },
                                text: "Store Setup For Website",
                                style: TextStyle(
                                    fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        )
                      : Animate(
                          effects: [
                            ShakeEffect(
                              hz: 2,
                              rotation: 0,
                              delay: Duration(seconds: 1),
                              duration: Duration(seconds: 1),
                              curve: Curves.easeIn,
                              offset: Offset(5, 0),
                            ),
                          ],
                          autoPlay: true,
                          onPlay: (controller) => controller.repeat(),
                          child: ReusableButton(
                            width: double.maxFinite,
                            // width: _status.value == LovojProcessState.processing ? 110.w : 100.w,
                            hight: 47.h,
                            borderRadius: 12.r,
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            isLoading: state is LovojSetupLoadingState,
                            isBoxDecoration: true,
                            loadingColorLeftDot: AppColor.white,
                            loadingColorRightDot: AppColor.white,
                            onPressed: () async {
                              if (_status.value == LovojProcessState.still) {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => HtmlViewerPage(
                                        htmlType: HtmlType.TERMS_OF_USE,
                                      ),
                                    )).then((isAgree) {
                                  if (isAgree) {
                                    BlocProvider.of<LovojSetupBloc>(context).add(
                                      LovojSetupApplyEvent(
                                        storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                                      ),
                                    );
                                  }
                                });
                              } else if (_status.value == LovojProcessState.processing) {
                                adminPermissionPop(context: context);
                              }
                            },
                            text: _status.value == LovojProcessState.processing
                                ? "View Status"
                                : "Connect With Lovoj Website",
                            style: TextStyle(
                                fontFamily: AppFont.poppins,
                                fontSize: tablet.value ? 18.sp : 16.sp,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
