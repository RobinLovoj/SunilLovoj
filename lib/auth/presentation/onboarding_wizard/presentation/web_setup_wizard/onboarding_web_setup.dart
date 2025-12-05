import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_Setup_state.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_bloc.dart';
import 'package:lovoj/lovoj_setup/bloc/lovoj_setup_event.dart';
import 'package:lovoj/lovoj_setup/presentation/lovoj_setup_page.dart';
import 'package:lovoj/lovoj_setup/widget/apply_website_popup.dart';
import 'package:url_launcher/url_launcher.dart';

class OnBoardingLovojSetup extends HookWidget {
  const OnBoardingLovojSetup({super.key});

  @override
  Widget build(BuildContext context) {
    final socket = useMemoized(() => LovojSocket());

    final statusNotifier = useValueNotifier<LovojProcessState>(LovojProcessState.still);

    final socketStream = useStream(
      useMemoized(() => socket.listen('storeUpdatedforsuperadmin')),
      preserveState: false,
    );

    useEffect(() {
      final loginModel = context.read<GlobalDataCubit>().loginModel;
      final user = loginModel?.user;

      if (user != null) {
        if (user.websitePermission == true && user.superAdminPermission == true) {
          statusNotifier.value = LovojProcessState.done;
        } else if (user.websitePermission == true) {
          statusNotifier.value = LovojProcessState.processing;
        } else {
          statusNotifier.value = LovojProcessState.still;
        }
      }

      if (!socket.isConnected()) {
        socket.connect();
      }

      return () {
        if (socket.isConnected()) {
          socket.dispose();
        }
      };
    }, [socket]);

    useEffect(() {
      if (socketStream.data != null) {
        final user = User.fromJson(socketStream.data);
        if (user.websitePermission == true && user.superAdminPermission == true) {
          statusNotifier.value = LovojProcessState.done;
        } else if (user.websitePermission == true) {
          statusNotifier.value = LovojProcessState.processing;
        } else {
          statusNotifier.value = LovojProcessState.still;
        }
      }
      return null;
    }, [socketStream.data]);

    return SizedBox(
      width: double.maxFinite,
      height: 670.h,
      child: SingleChildScrollView(
        child: BlocConsumer<LovojSetupBloc, LovojSetupState>(
          listener: (context, state) {
            if (state is LovojSetupAppliedState && state.result.store != null) {
              final user = context.read<GlobalDataCubit>().loginModel?.user;
              if (user != null) {
                user.websitePermission = state.result.store?.websitePermission ?? false;
                user.superAdminPermission = state.result.store?.superAdminPermission ?? false;

                if (user.websitePermission && user.superAdminPermission) {
                  statusNotifier.value = LovojProcessState.done;
                } else if (user.websitePermission) {
                  statusNotifier.value = LovojProcessState.processing;
                } else {
                  statusNotifier.value = LovojProcessState.still;
                }
              }
            }
          },
          builder: (context, state) {
            return ValueListenableBuilder<LovojProcessState>(
              valueListenable: statusNotifier,
              builder: (context, status, _) {
                return Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildLottieAnimation(status),
                      SizedBox(height: 16.h),
                      _buildStatusText(status),
                      SizedBox(height: 20.h),
                      _buildActionButtons(context, status, state),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildLottieAnimation(LovojProcessState status) {
    switch (status) {
      case LovojProcessState.done:
        return Lottie.asset('assets/json/aproved.json');
      case LovojProcessState.processing:
        return Lottie.asset('assets/json/webPending.json');
      case LovojProcessState.still:
        return Lottie.asset('assets/json/websiteConnection.json');
    }
  }

  Widget _buildStatusText(LovojProcessState status) {
    String text;
    switch (status) {
      case LovojProcessState.done:
        text = "Your Request have been approved to link with Lovoj Website";
        break;
      case LovojProcessState.processing:
        text = "You have requested to link with Lovoj Website";
        break;
      case LovojProcessState.still:
        text = "Do you want to apply for Lovoj Website?";
    }

    return ReusableText(
      textAlign: TextAlign.center,
      text: text,
      maxLines: 3,
      fontSize: 18.sp,
      fontFamily: AppFont.roboto,
      fontWeight: FontWeight.w400,
      color: const Color(0xff000000),
    );
  }

  Widget _buildActionButtons(BuildContext context, LovojProcessState status, LovojSetupState state) {
    switch (status) {
      case LovojProcessState.done:
        return Column(
          children: [
            _buildAnimatedButton(
              context: context,
              text: "Pause Connection With Website",
              onPressed: () => _handlePauseConnection(context),
              isLoading: state is LovojSetupLoadingState,
            ),
            SizedBox(height: 20.h),
            _buildAnimatedButton(
              context: context,
              text: "Store Setup For Website",
              onPressed: () => _launchWebsiteSetup(context),
              isLoading: state is LovojSetupLoadingState,
            ),
          ],
        );
      case LovojProcessState.processing:
        return _buildAnimatedButton(
          context: context,
          text: "View Status",
          onPressed: () => adminPermissionPop(context: context),
          isLoading: state is LovojSetupLoadingState,
        );
      case LovojProcessState.still:
        return _buildAnimatedButton(
          context: context,
          text: "Connect With Lovoj Website",
          onPressed: () => _handleConnectWebsite(context),
          isLoading: state is LovojSetupLoadingState,
        );
    }
  }

  Widget _buildAnimatedButton({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
    required bool isLoading,
  }) {
    return Animate(
      effects: [
        ShakeEffect(
          hz: 2,
          rotation: 0,
          delay: 1.seconds,
          duration: 1.seconds,
          curve: Curves.easeIn,
          offset: const Offset(5, 0),
        ),
      ],
      autoPlay: true,
      onPlay: (controller) => controller.repeat(),
      child: ReusableButton(
        width: double.maxFinite,
        hight: 47.h,
        borderRadius: 12.r,
        isLoading: isLoading,
        isBoxDecoration: true,
        loadingColorLeftDot: AppColor.white,
        loadingColorRightDot: AppColor.white,
        fontSize: 14.sp,
        onPressed: onPressed,
        text: text,
        style: TextStyle(
          fontFamily: AppFont.poppins,
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  void _handlePauseConnection(BuildContext context) {
    websitePausePop(
      context: context,
      callback: () {
        final storeId = context.read<GlobalDataCubit>().loginModel?.user?.storeId;
        if (storeId != null) {
          BlocProvider.of<LovojSetupBloc>(context).add(
            LovojSetupApplyEvent(storeId: storeId),
          );
        }
      },
    );
  }

  void _launchWebsiteSetup(BuildContext context) {
    final token = context.read<GlobalDataCubit>().token;
    if (token != null) {
      launchUrl(Uri.parse(
        'https://vtushar.dta62vjv64w3s.amplifyapp.com/login?token=$token',
      ));
    }
  }

  void _handleConnectWebsite(BuildContext context) async {
    final isAgree = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HtmlViewerPage(htmlType: HtmlType.TERMS_OF_USE),
      ),
    );

    if (isAgree == true) {
      final storeId = context.read<GlobalDataCubit>().loginModel?.user?.storeId;
      if (storeId != null) {
        BlocProvider.of<LovojSetupBloc>(context).add(
          LovojSetupApplyEvent(storeId: storeId),
        );
      }
    }
  }
}
