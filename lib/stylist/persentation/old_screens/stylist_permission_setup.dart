// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_Setup_state.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_bloc.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_event.dart';
import 'package:lovoj/lovoj_setup/presentation/lovoj_setup_page.dart';
import 'package:lovoj/lovoj_setup/widget/apply_website_popup.dart';

class StylishPermissionSetupPage extends HookWidget {
  const StylishPermissionSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    LovojSocket socket = LovojSocket();
    var _status = useState<LovojProcessState>(LovojProcessState.still);
    var _socketStream = useStream(socket.listen('stylishShowReqAccepted'));

    useEffect(() {
      LoginModel log = context.read<GlobalDataCubit>().loginModel ?? LoginModel();
      if (log.user != null && log.user!.websitePermission == true && log.user!.superAdminPermission == true) {
        _status.value = LovojProcessState.done;
      } else if (log.user != null && log.user!.websitePermission == true && log.user!.superAdminPermission == false) {
        _status.value = LovojProcessState.processing;
      } else {
        _status.value = LovojProcessState.still;
      }
      // Socket Connected Successfully
      if (socket.isConnected() == false) {
        socket.connect();
      }
      return () {
        if (socket.isConnected()) {
          socket.dispose();
        }
      };
    }, []);

    useEffect(() {
      if (_socketStream.data != null) {
        User user = User.fromJson(_socketStream.data);
        if (user.websitePermission == true && user.superAdminPermission == true) {
          GoRouter.of(context).go(AppRouteName.stylistpermissionsetup);
          _status.value = LovojProcessState.done;
        } else if (user.websitePermission == true && user.superAdminPermission == false) {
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
          text: "Account Verification",
          fontSize: 18.sp,
          fontFamily: AppFont.roboto,
          fontWeight: FontWeight.w500,
          color: Color(0xff000000),
        ),
        actions: [
          InkWell(
            onTap: () {
              SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
              SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
              SecureStorage()
                  .deleteSecureData('token')
                  .then((value) => GoRouter.of(context).go(AppRouteName.categorySectionRouteName));
              context.read<HomeBloc>().stores?.clear();
              context.read<DrawerCubit>().isHome = true;
              context.read<DrawerCubit>().currentIndex = 0;
            },
            child: Icon(
              Feather.log_out,
              color: AppColor.pinkButton,
              size: 28.sp,
            ),
          ),
          SizedBox(
            width: 15.w,
          )
        ],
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
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ReusableImage(
                    assetsImageName: _status.value == LovojProcessState.done
                        ? PngImages.websiteConn
                        : _status.value == LovojProcessState.processing
                            ? PngImages.websiteReq
                            : PngImages.websiteImg,
                    reusableImageType: ReusableImageType.Assets,
                    boxFit: BoxFit.cover,
                    width: double.maxFinite,
                    height: 250.h,
                  ),
                  ReusableText(
                    textAlign: TextAlign.center,
                    text: _status.value == LovojProcessState.done
                        ? "Request for Account Verification"
                        : _status.value == LovojProcessState.processing
                            ? "Your account verification is under the process"
                            : "If you want to connect with us request for account verifiaction...",
                    maxLines: 3,
                    fontSize: 18.sp,
                    fontFamily: AppFont.roboto,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff000000),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableButton(
                    width: double.maxFinite,
                    hight: 47.h,
                    borderRadius: 12.r,
                    fontSize: 14.sp,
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
                        ? "View Account Status"
                        : "Request Account Verification",
                    style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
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
