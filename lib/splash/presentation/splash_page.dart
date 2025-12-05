import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/csc_list/bloc/csc_bloc.dart';
import 'package:lovoj/app/csc_list/bloc/csc_event.dart';
import 'package:lovoj/app/one_signal/one_signal_init.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/event/auth_bloc_event.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/splash/bloc/splash_bloc.dart';
import 'package:lovoj/worker/login/state/worker_login_state.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';

class SplashPage extends HookWidget {
  const SplashPage({Key? key}) : super(key: key);

  Future<void> _handleLoginState(BuildContext context, LoginState state) async {
    final cubit = context.read<GlobalDataCubit>();
    final currentState = cubit.state;
    if ((state.isAuthorized ?? false) && currentState.loginModel != null && currentState.loginModel!.user != null) {
      final loginModel = currentState.loginModel!;
      final user = loginModel.user!;
      final userType = user.storeType;
      final role = user.role!;

      OneSignalNoti().Login(userId: user.id, role: user.storeType, username: user.name);
      OneSignalNoti().addEmailandPhone(email: user.email, phone: user.mobileNumber);
      if (userType == 'Factory') {
        context.go(AppRouteName.factoryHomeRouteName);
      } else if (userType == 'Designer') {
        await _handleDesignerFlow(context, user);
      } else if (role == 'stylish') {
        _handleStylistFlow(context, user);
      } else if (userType == 'Fabric') {
        // Check if role is cutter and redirect to cutter home page
        if (role.toLowerCase() == 'cutter') {
          context.go(AppRouteName.cutterHomePage);
        } else {
          context.go('${AppRouteName.homeRouteName}/$userType');
        }
      } else {
        context.go(AppRouteName.aboutUsPage);
      }
    } else {
      await _handleUnauthorizedFlow(context);
    }
  }

  Future<void> _handleDesignerFlow(BuildContext context, User user) async {
    final profileSkipValue = await SecureStorage().readSecureData(key: StorageKey.PROFILE_SKIP);

    if (!(user.personalProfileStatus || user.businessProfileStatus)) {
      if (profileSkipValue != null && DateTime.now().difference(DateTime.parse(profileSkipValue)).inDays < 7) {
        context.go('${AppRouteName.homeRouteName}/Designer');
      } else {
        context.go(AppRouteName.areYouPage);
      }
    } else if (!user.productStatus ||
        !user.measurmentStatus ||
        !user.fabricStatus ||
        user.specialist.isEmpty ||
        !user.websitePermission) {
      final profession = context.read<GlobalDataCubit>().profession ?? 'Both Ladies & Gents';
      context.go("${AppRouteName.onboardingWizardPage}?job=$profession");
    } else {
      context.go('${AppRouteName.homeRouteName}/Designer');
    }
  }

  void _handleStylistFlow(BuildContext context, User user) {
    if (user.typeOfStylist == 'FreelancerStylish') {
      if (user.websitePermission == false || user.superAdminPermission == false) {
        context.go(AppRouteName.stylistQuestionneir);
      } else {
        context.go(AppRouteName.stylistHomePage);
      }
    } else {
      context.go(AppRouteName.stylistHomePage);
    }
  }

  Future<void> _handleUnauthorizedFlow(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    try {
      final isFirst = await SecureStorage().readSecureData(key: StorageKey.ONBOARDING);
      final navCtx = sl<NavigationService>().navigatorKey.currentContext;
      if (navCtx == null) return;
      Future.microtask(() {
        if (!navCtx.mounted) return;
        if (isFirst == null || isFirst != "false") {
          navCtx.go(AppRouteName.onBording);
        } else {
          navCtx.go(AppRouteName.categorySectionRouteName);
        }
      });
    } catch (e) {
      debugPrint("Error Reading Data: $e");
      final navCtx = sl<NavigationService>().navigatorKey.currentContext;
      if (navCtx != null && navCtx.mounted) {
        navCtx.go(AppRouteName.onBording);
      }
    }
  }

  Future<void> _handleWorkerLoginState(BuildContext context, WorkerLoginState state) async {
    if ((state.isAuthorized ?? false) && (state.workerLoginModel?.user != null)) {
      final workerLoginModel = state.workerLoginModel!;
      final user = workerLoginModel.user!;
      final userType = user.storeType;
      final role = user.role;

      OneSignalNoti().Login(userId: user.id, role: role, username: user.name);
      OneSignalNoti().addEmailandPhone(email: user.email, phone: user.mobileNumber);

      _navigateWorkerBasedOnRole(context, userType ?? 'admin', role);
    }
  }

  void _navigateWorkerBasedOnRole(BuildContext context, String userType, String? role) {
    switch (userType) {
      case 'Designer':
        switch (role) {
          case 'helper':
          case 'embroidery':
          case 'cutter':
            context.go(AppRouteName.cutterHomePage);
            break;
          case 'mastertailor':
            // context.go(AppRouteName.masterTailorPage);
            context.go(AppRouteName.masterTailorMainHomePage);
            break;
          case 'manager':
          case 'sales':
            context.go('${AppRouteName.homeRouteName}/$role');
            break;
          case 'stitching':
            context.go(AppRouteName.stitchingPage);
            break;
          case 'QC':
            context.go(AppRouteName.qualityControlPage);
            break;
          case 'delivery':
            context.go(AppRouteName.deliveryPage);
            break;
        }
        break;
      case 'Fabric':
        if (role?.toLowerCase() == 'cutter') {
          context.go(AppRouteName.cutterHomePage);
        } else {
          context.go('${AppRouteName.homeRouteName}/Fabric');
        }
        break;
    }
    // context.go("${AppRouteName.workerHomePage}/$role");
  }

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: Duration(seconds: 1),
    );

    final tablet = useListenable(isTablet);

    useEffect(() {
      Future<void> checkSession() async {
        final token = await SecureStorage().readSecureData(key: StorageKey.TOKEN) ?? '';
        final userType = await SecureStorage().readSecureData(key: StorageKey.USER_TYPE) ?? 'admin';
        await Future.wait([
          Future(() => BlocProvider.of<SplashBloc>(context).add(SplashGetPrivacyEvent(context: context))),
          Future(() => BlocProvider.of<CscBloc>(context).add(CscListEvent())),
        ]);
        animationController.forward().then((_) async {
          // Only check session if token exists, otherwise navigate to login
          if (token.isNotEmpty) {
            BlocProvider.of<AuthBlocBloc>(context)
                .add(UserSessionEvent(context: context, token: token, userType: userType));
          } else {
            // No token, navigate to login/category page
            await _handleUnauthorizedFlow(context);
          }
        });
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        checkSession();
        // Removed auto Bluetooth connect from splash. Connection handled on-demand from print flow.
      });

      return () {};
    }, []);

    return Scaffold(
      backgroundColor: AppColor.black,
      body: BlocConsumer<AuthBlocBloc, AuthBlocState>(
        listener: (context, state) async {
          if (state is LoginState) {
            await _handleLoginState(context, state);
          } else if (state is WorkerLoginState) {
            await _handleWorkerLoginState(context, state);
          }
        },
        builder: (context, state) {
          return Center(
            child: AnimatedBuilder(
              animation: animationController,
              builder: (context, child) {
                // Use Tween for smoother animation
                final animation = CurvedAnimation(
                  parent: animationController,
                  curve: Curves.easeInOut,
                );

                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.5, end: tablet.value ? 2.0 : 1.0).animate(animation),
                    child: ReusableSvg(
                      imageName: SvgImages.appLogoWhite,
                      fit: BoxFit.contain,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
