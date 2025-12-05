import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/one_signal/one_signal_init.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/event/login_event.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/presentation/password/presentation/forget_password_page.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/worker/login/event/worker_login_event.dart';
import 'package:lovoj/worker/login/state/worker_login_state.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';

class AuthenticationBox extends HookWidget with ValidationMixin {
  final String label;
  final String storeName;
  final String storeType;
  final VoidCallback? onTap;
  final bool isTablet;

  AuthenticationBox({
    super.key,
    required this.label,
    required this.storeType,
    required this.storeName,
    this.isTablet = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // All hooks declared at the top level
    final animationController = useAnimationController(
      duration: 500.ms,
      initialValue: 1.0,
      lowerBound: 0.5,
      upperBound: 1.0,
    );

    final storeIdController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final showPassword = useState<bool>(false);
    final signInWithOtpEnabled = useState<bool>(false);
    final passwordFocus = useFocusNode();
    final emailFocus = useFocusNode();
    final storeFocus = useFocusNode();
    final formKey = useFormKey();

    // Initialize animation
    useEffect(() {
      animationController.repeat(reverse: true);
      return null;
    }, []);

    String _getInitialRole() {
      return storeType.toLowerCase() == 'fabric' ? 'Supplier/Manufacturer' : 'Designer/Tailors';
    }

    final role = useState<String>(_getInitialRole());

    bool _isAdminRole() {
      return role.value == 'Designer/Tailors' || role.value == 'Supplier/Manufacturer';
    }

    List<String> _getRoleOptions() {
      return storeType.toLowerCase() == 'fabric'
          ? [
              'Supplier/Manufacturer',
              'Manager',
              'PO',
              'Cutter',
              'QC/Packaging',
              'Delivery',
            ]
          : [
              'Designer/Tailors',
              'Cutter',
              'Dyeing',
              'Master Tailor',
              'Embroidery',
              'Stitching',
              'Trims',
              'Quality Control',
              'Delivery',
            ];
    }

    void _handleRoleChange(String newRole) {
      role.value = newRole;
      if (_isAdminRole()) {
        emailFocus.requestFocus();
      } else {
        signInWithOtpEnabled.value = false;
        storeFocus.requestFocus();
      }
    }

    void _navigateWorkerBasedOnRole(String role) {
      switch (role) {
        case 'cutter':
          context.go(AppRouteName.cutterHomePage);
          break;
        case 'mastertailor':
          // context.go(AppRouteName.masterTailorPage);
          context.go(AppRouteName.masterTailorMainHomePage);
          break;
        case 'helper':
        case 'dyeing':
        case 'embroidery':
        case 'trims':
          // Use the same screen/flow as Cutter as requested
          context.go(AppRouteName.cutterHomePage);
          break;
        case 'manager':
        case 'sales':
          context.go('${AppRouteName.homeRouteName}/Designer');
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
      // context.go("${AppRouteName.workerHomePage}/$role");
    }

    Future<void> _handleDeepLinkNavigation(BuildContext context, String deepHistory, String userType) async {
      final link = Uri.parse(deepHistory);
      final path = link.queryParameters;

      if (path['deffer']?.startsWith('VSTR') ?? false) {
        context.go('${AppRouteName.homeRouteName}/$userType');
        await context.push(
          "${AppRouteName.visitStoreRouteName}?id=${path['deffer']!.replaceAll('VSTR', "")}",
        );
        deep_history.value = null;
      } else if (path['deffer']?.startsWith('SPPR') ?? false) {
        final pId = path['deffer']!.replaceAll('SPPR', '');
        final dashNumber = path['dN']!;
        final storeNumber = path['sN']!;

        context.go('${AppRouteName.homeRouteName}/$userType');
        await context.push(
          '${AppRouteName.shopProductRoute}?dashNumber=$dashNumber&storeNumber=$storeNumber&id=$pId',
        );
        deep_history.value = null;
      }
    }

    Future<void> _handleRegularNavigation(BuildContext context, User user) async {
      final userType = user.storeType;
      if (userType == 'Designer') {
        final profileSkipValue = await SecureStorage().readSecureData(key: StorageKey.PROFILE_SKIP);
        if (!(user.personalProfileStatus || user.businessProfileStatus)) {
          if (profileSkipValue != null && DateTime.now().difference(DateTime.parse(profileSkipValue)).inDays < 7) {
            context.go('${AppRouteName.homeRouteName}/$userType');
          } else {
            context.push(AppRouteName.areYouPage);
          }
        } else if (!user.productStatus ||
            !user.measurmentStatus ||
            !user.fabricStatus ||
            user.specialist.isEmpty ||
            !user.websitePermission) {
          final profession = "${context.read<GlobalDataCubit>().profession ?? 'Both Ladies & Gents'}";
          context.push("${AppRouteName.onboardingWizardPage}?job=$profession");
        } else {
          context.go('${AppRouteName.homeRouteName}/$userType');
        }
      } else if (userType == 'Factory') {
        context.go(AppRouteName.factoryHomeRouteName);
      } else if (userType == 'Fabric') {
        // Check if role is cutter and redirect to cutter home page
        final role = user.role?.toLowerCase();
        if (role == 'cutter') {
          context.go(AppRouteName.cutterHomePage);
        } else {
          context.go('${AppRouteName.homeRouteName}/$userType');
        }
      } else {
        context.go(AppRouteName.aboutUsPage);
      }
    }

    Future<void> _handleUserLoginSuccess(LoginState state, String? playerId) async {
      // Only proceed if login is actually authorized and we have valid user data
      // Also check that the state's loginModel has success == true to avoid stale data
      if ((state.isAuthorized ?? false) && 
          state.loginModel != null && 
          state.loginModel!.user != null &&
          state.loginModel!.success == true) {
        final loginModel = state.loginModel!;
        final user = loginModel.user!;
        final userType = user.storeType;

        // Join store room on login
        try {
          final s = LovojSocket();
          s.onConnect(() {
            s.emit('join-store', {
              'storeId': user.storeId,
              'role': user.role,
            });
            debugPrint('[SOCKET][LOGIN] join-store sent: storeId=${user.storeId} role=${user.role}');
          });
          if (!s.isConnected()) s.connect();
        } catch (e) {
          debugPrint('[SOCKET][LOGIN] join-store error: $e');
        }

        OneSignalNoti().Login(
          userId: user.id,
          role: userType,
          username: user.name,
        );
        OneSignalNoti().addEmailandPhone(
          email: user.email,
          phone: user.mobileNumber,
        );

        final deepHistory = deep_history.value;
        if (deepHistory != null) {
          await _handleDeepLinkNavigation(context, deepHistory, user.storeType ?? 'designer');
        } else {
          await _handleRegularNavigation(context, user);
        }
      } else {
        ReusableSnackbar(message: "Error Logging the user", isError: true, isDefault: false).showSnackMessage();
      }
    }

    Future<void> _handleSignIn() async {
      if (!(formKey.currentState?.validate() ?? false)) return;

      final playerId = await SecureStorage().readSecureData(key: StorageKey.ONE_SIGNAL_PLAYER_ID);

      if (_isAdminRole()) {
        context.read<AuthBlocBloc>().add(LoginEvent(
              email: emailController.text.toLowerCase(),
              storeType: storeType,
              password: passwordController.text,
              storeId: storeIdController.text.toUpperCase(),
              role: 'admin',
              context: context,
              withOtp: signInWithOtpEnabled.value,
              fcmToken: playerId ?? 'not found',
            ));
      } else {
        context.read<AuthBlocBloc>().add(WorkerLoginEvent(
              email: emailController.text.toLowerCase(),
              password: passwordController.text,
              storeNumber: storeIdController.text.toUpperCase(),
              role: (() {
                final normalized = role.value.toLowerCase().replaceAll(" ", "");
                if (normalized == "qualitycontrol" || normalized == "qc/packaging") return "QC";
                if (normalized == "mastertailor") return "mastertailor";
                if (normalized == "designer/tailors") return "admin";
                if (normalized == "dyeing") return "helper";
                return normalized; // includes cutter, stitching, helper, embroidery, delivery
              })(),
              token: '',
              context: context,
              fcmToken: playerId ?? 'not found',
            ));
      }
    }

    Future<void> _handleWorkerLoginSuccess(WorkerLoginState state, String? playerId) async {
      final worker = state.workerLoginModel!;

      // Join store room on worker login
      try {
        final s = LovojSocket();
        final w = worker.worker!;
        s.onConnect(() {
          s.emit('join-store', {
            'storeId': w.storeId,
            'role': w.role,
          });
          debugPrint('[SOCKET][LOGIN] join-store sent (worker): storeId=${w.storeId} role=${w.role}');
        });
        if (!s.isConnected()) s.connect();
      } catch (e) {
        debugPrint('[SOCKET][LOGIN] join-store error (worker): $e');
      }

      OneSignalNoti().Login(
        userId: worker.user?.id,
        role: worker.user?.role,
        username: worker.user?.name,
      );
      OneSignalNoti().addEmailandPhone(
        email: worker.user?.email,
        phone: worker.user?.mobileNumber,
      );

      // Navigation is handled in auth_bloc_bloc.dart to avoid duplicate navigation
      // This function only handles socket connection and OneSignal setup
    }

    Future<void> _handleLoginSuccess(AuthBlocState state) async {
      // Early return if state is not a success state or is an error state
      if (state is LoginState && state.apiStatusEnum == ApiStatusEnum.error) {
        // Login failed - don't navigate, stay on login page
        debugPrint('[LOGIN] Login failed - staying on login page. Current storeType: $storeType');
        return;
      }
      
      // Also return early if isAuthorized is false
      if (state is LoginState && (state.isAuthorized ?? false) == false) {
        debugPrint('[LOGIN] Login not authorized - staying on login page. Current storeType: $storeType');
        return;
      }
      
      final playerId = await SecureStorage().readSecureData(key: StorageKey.ONE_SIGNAL_PLAYER_ID);

      if (state is WorkerLoginState && 
          state.workerLoginModel?.worker != null && 
          (state.isAuthorized ?? false) &&
          state.apiStatusEnum == ApiStatusEnum.success) {
        await _handleWorkerLoginSuccess(state, playerId);
      } else if (state is LoginState && 
                 state.apiStatusEnum == ApiStatusEnum.success && 
                 (state.isAuthorized ?? false) &&
                 state.loginModel != null &&
                 state.loginModel!.success == true) {
        await _handleUserLoginSuccess(state, playerId);
      }
      // If login failed (isAuthorized is false or apiStatusEnum is error), don't navigate - stay on login page
    }

    Widget _buildHeaderSection(BuildContext context, bool isTablet) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: isTablet ? 80.h : 50.h,
            width: double.maxFinite,
            child: FittedBox(
              child: ReusableText(
                text: getTranslated(storeType.toLowerCase(), context),
                color: AppColor.black,
                fontWeight: FontWeight.w500,
                fontSize: 40.sp,
                fontFamily: AppFont.poppins,
              ),
            ),
          ),
          SizedBox(
            height: isTablet ? 40.h : 30.h,
            width: double.maxFinite,
            child: FittedBox(
              child: ReusableText(
                textAlign: TextAlign.center,
                text: getTranslated(label, context),
                fontWeight: FontWeight.w500,
                fontSize: 24.sp,
                fontFamily: AppFont.poppins,
              ),
            ),
          ),
        ],
      );
    }

    Widget _buildRoleDropdown(BuildContext context, ValueNotifier<String> role, bool isTablet) {
      return PopOverDropDown(
        itemHeight: isTablet ? 52.h : 47.h,
        itemMenuWidth: isTablet ? 460.w : 302.w,
        height: isTablet ? 52.h : 47.h,
        borderDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          border: Border.all(width: 1.w, color: Colors.black.withAlpha(70)),
        ),
        horizontalMargin: 0,
        textFontSize: isTablet ? 18.sp : 14.sp,
        items: _getRoleOptions()
            .map(
              (e) => PopOverMenuItem(
                value: e,
                subTitle: '',
                title: getTranslated(e.toLowerCase().replaceAll(" ", ""), context),
              ),
            )
            .toList(),
        selectedColor: AppColor.pinkButton,
        selectedTextColor: Colors.white,
        value: role.value,
        onChange: _handleRoleChange,
      );
    }

    Widget _buildStoreIdField(
        BuildContext context, TextEditingController controller, FocusNode focusNode, bool isTablet) {
      return ReusableTextField(
        controller: controller,
        textFormFiledHeight: 47.h,
        focusNode: focusNode,
        hintText: 'Enter Store Id',
        textStyle: TextStyle(
          color: AppColor.black,
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
        ),
        onFieldSubmitted: (_) => focusNode.nextFocus(),
        validator: (value) => isEmptyText(text: value),
        suffixIcon: Icon(
          MaterialCommunityIcons.storefront_outline,
          color: AppColor.greyText,
          size: isTablet ? 24.sp : 20.sp,
        ),
      );
    }

    Widget _buildEmailField(
        BuildContext context, TextEditingController controller, FocusNode focusNode, bool isTablet) {
      return ReusableTextField(
        controller: controller,
        textFormFiledHeight: 47.h,
        focusNode: focusNode,
        textStyle: TextStyle(
          color: AppColor.black,
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
        ),
        suffixIcon: Icon(
          Fontisto.email,
          color: focusNode.hasFocus ? AppColor.pinkButton : AppColor.greyText,
          size: isTablet ? 24.sp : 20.sp,
        ),
        hintText: getTranslated('enter_your_email', context),
        onFieldSubmitted: (_) => focusNode.nextFocus(),
        validationType: TextFormFieldInputValidationType.Email,
        keyboard: TextInputType.emailAddress,
        validator: (value) => isEmailValid(email: value),
      );
    }

    Widget _buildPasswordField(
      BuildContext context,
      TextEditingController controller,
      FocusNode focusNode,
      ValueNotifier<bool> showPassword,
      bool isTablet,
    ) {
      return ReusableTextField(
        textFormFiledHeight: 47.h,
        keyboard: TextInputType.text,
        controller: controller,
        obscureText: !showPassword.value,
        textStyle: TextStyle(
          color: AppColor.black,
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
        ),
        suffixIcon: InkWell(
          onTap: () => showPassword.value = !showPassword.value,
          child: Icon(
            showPassword.value ? Feather.eye : Feather.eye_off,
            color: focusNode.hasFocus ? AppColor.pinkButton : AppColor.greyText,
            size: isTablet ? 24.sp : 20.sp,
          ),
        ),
        focusNode: focusNode,
        hintText: getTranslated('enter_your_password', context),
        validator: (value) => isEmptyText(text: value),
      );
    }

    Widget _buildOptionsRow(
      BuildContext context,
      ValueNotifier<bool> signInWithOtpEnabled,
      ValueNotifier<String> role,
      bool isTablet,
    ) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _isAdminRole()
              ? InkWell(
                  onTap: () => signInWithOtpEnabled.value = !signInWithOtpEnabled.value,
                  child: ReusableText(
                    text: !signInWithOtpEnabled.value ? "Sign-In With Otp" : "Sign-In With Password",
                    color: AppColor.pinkAuthBackground,
                    fontSize: isTablet ? 14.sp : 12.sp,
                  ),
                )
              : const SizedBox(),
          !signInWithOtpEnabled.value
              ? InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ForgetPasswordPage()),
                  ),
                  child: ReusableText(
                    text: getTranslated('forget_password', context),
                    color: AppColor.pinkAuthBackground,
                    fontSize: isTablet ? 14.sp : 12.sp,
                  ),
                )
              : const SizedBox(),
        ],
      );
    }

    Widget _buildSignInButton(BuildContext context, bool isTablet) {
      return BlocConsumer<AuthBlocBloc, AuthBlocState>(
        listener: (context, state) {
          if (state is LoginState) {
            debugPrint('[LOGIN] State received: LoginState, isAuthorized: ${state.isAuthorized}, apiStatus: ${state.apiStatusEnum}, storeType: $storeType');
          } else {
            debugPrint('[LOGIN] State received: ${state.runtimeType}, storeType: $storeType');
          }
          _handleLoginSuccess(state);
        },
        builder: (context, state) {
          return ReusableButton(
            text: getTranslated('signin', context),
            isLoading: state is AuthLoadinState,
            width: double.maxFinite,
            hight: 47.h,
            borderRadius: isTablet ? 10.r : 12.r,
            loadingColorLeftDot: AppColor.white,
            loadingColorRightDot: AppColor.white,
            fontSize: isTablet ? 20.sp : 14.sp,
            onPressed: _handleSignIn,
          );
        },
      );
    }

    Widget _buildSignUpPrompt(BuildContext context, bool isTablet) {
      return GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ReusableText(
              text: getTranslated('dont_have_an', context),
              fontSize: isTablet ? 16.sp : 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColor.black,
            ),
            SizedBox(width: 10.w),
            Animate(
              effects: [ShimmerEffect(delay: 1.seconds, duration: 600.ms)],
              onPlay: (controller) => controller.repeat(),
              child: ReusableButton(
                width: isTablet ? 160.w : 120.w,
                hight: isTablet ? 40.h : 30.h,
                isBoxDecoration: true,
                boxShadowColor: AppColor.pinkButton.withAlpha(51),
                blurRadius: 60,
                spreadRadius: 0,
                borderRadius: 12.r,
                fontSize: isTablet ? 16.sp : 12.sp,
                fontWeight: FontWeight.w500,
                onPressed: onTap,
                text: '${getTranslated('sign_up_now', context)}',
              ),
            ),
          ],
        ),
      );
    }

    Widget _buildPrivacyPolicyText(BuildContext context, bool isTablet) {
      return Row(
        children: [
          SizedBox(
            width: isTablet ? 400.w : 300.w,
            child: RichText(
              text: TextSpan(
                text: getTranslated('bycreating', context),
                style: TextStyle(
                  color: const Color(0xff000000),
                  fontSize: isTablet ? 14.sp : 12.sp,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    recognizer: TapGestureRecognizer()..onTap = () => context.push(AppRouteName.html_viewer),
                    text: ' ${getTranslated('privacy_policy', context)}.',
                    style: TextStyle(
                      color: const Color(0xffEE03C9),
                      fontSize: isTablet ? 16.sp : 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffD9D9D9), width: 2.w),
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(blurRadius: 10.r, color: Colors.white)],
      ),
      margin: EdgeInsets.symmetric(horizontal: isTablet ? 64.w : 24.w),
      child: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              _buildHeaderSection(context, isTablet),
              SizedBox(height: 10.h),
              _buildRoleDropdown(context, role, isTablet),
              if (!_isAdminRole()) ...[
                SizedBox(height: 20.h),
                _buildStoreIdField(context, storeIdController, storeFocus, isTablet),
              ],
              SizedBox(height: 20.h),
              _buildEmailField(context, emailController, emailFocus, isTablet),
              if (!signInWithOtpEnabled.value) SizedBox(height: 20.h),
              if (!signInWithOtpEnabled.value)
                _buildPasswordField(context, passwordController, passwordFocus, showPassword, isTablet),
              SizedBox(height: 10.h),
              _buildOptionsRow(context, signInWithOtpEnabled, role, isTablet),
              SizedBox(height: 20.h),
              _buildSignInButton(context, isTablet),
              SizedBox(height: 25.h),
              _buildSignUpPrompt(context, isTablet),
              SizedBox(height: 40.h),
              _buildPrivacyPolicyText(context, isTablet),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('label', label))
      ..add(StringProperty('storeName', storeName))
      ..add(StringProperty('storeType', storeType));
  }
}
