import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/auth/event/auth_bloc_event.dart';
import 'package:lovoj/auth/presentation/login/event/login_event.dart';
import 'package:lovoj/auth/presentation/login/login_repo/login_repo.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/presentation/otp/event/resend_otp_event.dart';
import 'package:lovoj/auth/presentation/otp/state/check_mail_state.dart';
import 'package:lovoj/auth/presentation/password/event/forget_password_event.dart';
import 'package:lovoj/auth/presentation/password/event/update_password_event.dart';
import 'package:lovoj/auth/presentation/password/state/forget_password_state.dart';
import 'package:lovoj/auth/presentation/password/state/update_password_state.dart';
import 'package:lovoj/auth/presentation/sign_up/event/check_mail_event.dart';
import 'package:lovoj/auth/presentation/sign_up/event/sign_up_event.dart';
import 'package:lovoj/auth/presentation/sign_up/model/sign_up_model.dart';
import 'package:lovoj/auth/presentation/sign_up/sign_up_repo/sign_up_repo.dart';
import 'package:lovoj/auth/presentation/sign_up/state/sign_up_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/category_selection/bloc/category_event.dart';
import 'package:lovoj/category_selection/bloc/category_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/profile/repo/profile_repo.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_infrastructure/api_result/api_result.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/worker/login/event/worker_login_event.dart';
import 'package:lovoj/worker/login/state/worker_login_state.dart';

class AuthBlocBloc extends Bloc<AuthBlocEvent, AuthBlocState> {
  final LoginRepo loginRepo;
  final SignUpRepo signUpRepo;
  final ProfileRepo profileRepo;

  AuthBlocBloc({
    required this.loginRepo,
    required this.signUpRepo,
    required this.profileRepo,
  }) : super(AuthBlocInitial()) {
    on<LoginEvent>(_login);
    on<SignUpEvent>(_signUp);
    on<CheckMailEvent>(_checkMail);
    on<ForgetPasswordEvent>(_forgetPassword);
    on<UpdatePasswordEvent>(_updatePassword);
    on<ResendOtpEvent>(_resendOtp);
    on<UserSessionEvent>(_userSession);
    on<CategoryEvent>(_category);
    on<WorkerLoginEvent>(_workerLogin);
    on<RemoveAccountEvent>(_remove);
    on<LoginWithOtpEvent>(_loginWithOtp);
  }
  ApiResult<LoginModel?>? loginModel;
  ApiResult<SignUpModel?>? signUp;

  FutureOr<void> _login(LoginEvent event, Emitter<AuthBlocState> emit) async {
    emit(AuthLoadinState());
    if (event.withOtp == true) {
      final checkMail = await signUpRepo.checkMail(
        email: event.email ?? '',
        mobile: '',
        countryCode: '+91',
        type:"login",
        context: event.context!,
      );
      checkMail?.whenOrNull(
        failure: (error) {
          ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isError: true, isDefault: false)
              .showSnackMessage();
          emit(CheckMailState(apiStatusEnum: ApiStatusEnum.error));
        },
        success: (data) {
          emit.isDone;
          emit(const CheckMailState(apiStatusEnum: ApiStatusEnum.success));

          GoRouter.of(event.context!).push(
            '${AppRouteName.otpRouteName}?userEmail=${event.email}&type=Otp&storeType=${event.storeType}&role=${event.role}',
          );
        },
      );
    } else {
      loginModel = await loginRepo.login(
        storeType: event.storeType ?? '',
        email: event.email ?? '',
        password: event.password ?? '',
        role: event.role ?? '',
        context: event.context!,
        deviceToken: event.fcmToken ?? '',
      );

      loginModel?.whenOrNull(
        success: (data) {
          emit.isDone;
          // Only emit success if login was actually successful
          if (data?.success == true) {
            emit(LoginState(
                isAuthorized: true,
                apiStatusEnum: ApiStatusEnum.success,
                loginModel: data,
                user: data?.user));
          } else {
            // Login failed even though API returned success (shouldn't happen, but handle it)
            ReusableSnackbar(message: "Login failed. Please check your credentials.", isError: true, isDefault: false)
                .showSnackMessage();
            emit(LoginState(isAuthorized: false, apiStatusEnum: ApiStatusEnum.error));
          }
        },
        failure: (error) {
          emit.isDone;
          ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isError: true, isDefault: false)
              .showSnackMessage();
          emit(LoginState(isAuthorized: false, apiStatusEnum: ApiStatusEnum.error));
        },
      );
    }
  }

  FutureOr<void> _loginWithOtp(LoginWithOtpEvent event, Emitter<AuthBlocState> emit) async {
    emit(AuthLoadinState());
    final result = await loginRepo.loginWithOtp(
      email: event.email,
      otp: event.otp,
      role: event.role,
      context: event.context,
      storeType: event.storeType,
      stylistFullAddress: event.stylistFullAddress,
      stylistLocation: event.stylistLocation,
    );
    result?.whenOrNull(
      success: (data) {
        emit.isDone;
        emit(LoginState(
            isAuthorized: (data?.success ?? false),
            apiStatusEnum: ApiStatusEnum.success,
            loginModel: data,
            user: data?.user));
      },
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isError: true, isDefault: false)
            .showSnackMessage();
        emit(LoginState(apiStatusEnum: ApiStatusEnum.error));
      },
    );
  }

  FutureOr<void> _signUp(SignUpEvent event, Emitter<AuthBlocState> emit) async {
    emit(SingingLoadingState());
    signUp = await signUpRepo.signUp(
      otp: event.otp ?? '',
      email: event.email ?? '',
      context: event.context!,
      name: event.fullName ?? '',
      mobileNumber: event.number ?? '',
      password: event.password ?? '',
      storeType: event.storeType ?? '',
      countryCode: event.countryCode ?? '+91',
      stylishLocation: event.stylistLocation ?? '',
      stylishFulladdress: event.stylistFullAddress ?? '',
      stylishType: event.stylistType ?? '',
    );

    signUp?.whenOrNull(failure: (error) {
      emit.isDone;
      ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
          .showSnackMessage();
      emit(SignUpState(
        apiStatusEnum: ApiStatusEnum.error,
      ));
    }, success: (data) {
      emit.isDone;
      ReusableSnackbar(message: data!.message ?? '', isDefault: false, isError: false).showSnackMessage();
      emit(
        SignUpState(apiStatusEnum: ApiStatusEnum.success, loginModel: LoginModel.fromJson(data.toJson())),
      );
    });
  }

  FutureOr<void> _checkMail(
    CheckMailEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(CheckMailState(apiStatusEnum: ApiStatusEnum.loading));
    final checkMail = await signUpRepo.checkMail(
      email: event.email ?? '',
      mobile: event.number ?? '',
      countryCode: event.countryCode ?? '+91',
      context: event.context!,
      type: "signup",
    );

    checkMail?.whenOrNull(success: (data) {
      emit.isDone;
      emit(const CheckMailState(apiStatusEnum: ApiStatusEnum.success));
      if (!event.isResend) {
        GoRouter.of(event.context!).push(
          '${AppRouteName.otpRouteName}?userEmail=${event.email}&fullName=${event.fullName}&number=${event.number}&password=${event.password}&storeType=${event.storeType}&countryCode=${event.countryCode}&stylishLocation=${event.stylishLocation}&stylishFulladdress=${event.stylishFulladdress}&stylistType=${event.stylishType}',
        );
      }
    }, failure: (error) {
      emit.isDone;
      ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isError: true, isDefault: false)
          .showSnackMessage();
      emit(CheckMailState(apiStatusEnum: ApiStatusEnum.error));
    });
  }

  FutureOr<void> _forgetPassword(
    ForgetPasswordEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    emit(const ForgetPasswordState(apiStatusEnum: ApiStatusEnum.loading));
    await signUpRepo
        .forgetPassword(
          email: event.email ?? '',
          context: event.context!,
        )
        ?.whenComplete(() => emit(
              const ForgetPasswordState(apiStatusEnum: ApiStatusEnum.success),
            ));
  }

  FutureOr<void> _updatePassword(UpdatePasswordEvent event, Emitter<AuthBlocState> emit) async {
    emit(const UpdatePasswordState(apiStatusEnum: ApiStatusEnum.loading));
    await signUpRepo
        .updatePassword(
          otp: event.otp ?? '',
          password: event.password ?? '',
          context: event.context!,
        )
        ?.whenComplete(() => emit(
              const UpdatePasswordState(apiStatusEnum: ApiStatusEnum.success),
            ));
  }

  FutureOr<void> _resendOtp(
    ResendOtpEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    await loginRepo.resendOtp(
      email: event.email ?? '',
      context: event.context!,
    );
  }

  FutureOr<void> _userSession(
    UserSessionEvent event,
    Emitter<AuthBlocState> emit,
  ) async {
    final userData = await loginRepo.checkUser(
      context: event.context!,
      token: event.token,
      userType: event.userType,
    );
    emit.isDone;
    emit(AuthBlocState());
    userData?.whenOrNull(
      failure: (error) {
        log('Error auth $error');
        emit(const LoginState(isAuthorized: false));
      },
      success: (data) {
        debugPrint("Session is Checked");
        if (event.userType == 'admin' || event.userType == 'stylish') {
          debugPrint("User is Admin");
          emit.isDone;
          emit(LoginState(isAuthorized: (data?.success ?? false), loginModel: data, user: data?.user));
        } else {
          debugPrint("User is Worker");
          emit.isDone;
          emit(WorkerLoginState(
              isAuthorized: data?.success, apiStatusEnum: ApiStatusEnum.success, workerLoginModel: data));
        }
      },
    );
  }

  FutureOr<void> _category(CategoryEvent event, Emitter<AuthBlocState> emit) async {
    emit(CategoryLoadingState());
    final categoryData = await loginRepo.categoryImage();
    categoryData?.whenOrNull(
      success: (data) {
        emit.isDone;

        emit(CategoryState(categoryModel: data, apiStatusEnum: ApiStatusEnum.success));
      },
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isError: true, isDefault: false)
            .showSnackMessage();
        emit(CategoryState(apiStatusEnum: ApiStatusEnum.error));
      },
    );
  }

  FutureOr<void> _workerLogin(WorkerLoginEvent event, Emitter<AuthBlocState> emit) async {
    emit(AuthLoadinState());
    final workerLoginData = await loginRepo.workerLogin(
        workerLoginEvent: event.copyWith(
            context: event.context!,
            storeNumber: event.storeNumber ?? '',
            token: event.token!,
            email: event.email,
            password: event.password,
            role: event.role));
    workerLoginData?.whenOrNull(
      failure: (error) {
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(WorkerLoginState(apiStatusEnum: ApiStatusEnum.error, workerLoginModel: LoginModel()));
      },
      success: (data) {
        emit(WorkerLoginState(apiStatusEnum: ApiStatusEnum.success, workerLoginModel: data));
        // Navigate based on store type and role
        if (event.context != null) {
          final storeType = data?.worker?.storeType?.toLowerCase();
          final role = data?.worker?.role?.toLowerCase();
          
          debugPrint('[BLOC_WORKER_LOGIN] storeType: $storeType, role: $role');
          
          if (storeType == 'designer') {
            // Designer store - navigate based on role
            if (role == 'cutter' || role == 'helper' || role == 'embroidery' || role == 'trims') {
              event.context!.go(AppRouteName.cutterHomePage);
            } else if (role == 'mastertailor') {
              event.context!.go(AppRouteName.masterTailorMainHomePage);
            } else if (role == 'stitching') {
              event.context!.go(AppRouteName.stitchingPage);
            } else if (role == 'qc' || role == 'qualitycontrol') {
              event.context!.go(AppRouteName.qualityControlPage);
            } else if (role == 'delivery') {
              event.context!.go(AppRouteName.deliveryPage);
            } else {
              event.context!.go('${AppRouteName.homeRouteName}/designer');
            }
          } else if (storeType == 'fabric') {
            if (role == 'cutter') {
              // Fabric store with cutter role - go to cutter home
              debugPrint('[BLOC_WORKER_LOGIN] Redirecting to cutter home page');
              event.context!.go(AppRouteName.cutterHomePage);
            } else {
              // Default fabric home
              debugPrint('[BLOC_WORKER_LOGIN] Redirecting to fabric home page');
              event.context!.go('${AppRouteName.homeRouteName}/fabric');
            }
          } else {
            // Default fallback
            event.context!.go('${AppRouteName.homeRouteName}/fabric');
          }
        }
      },
    );
  }

  FutureOr<void> _remove(RemoveAccountEvent event, Emitter<AuthBlocState> emit) async {
    emit(AuthLoadinState());
    final result = await loginRepo.deleteAccount();
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(RemoveAccountState());
      },
      success: (data) {
        emit.isDone;
        if (data) {
          ReusableSnackbar(
            message: 'Your Account have been Deactivated Successfully',
            isDefault: false,
          ).showSnackMessage();
          GoRouter.of(event.context).pop();
          SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
          SecureStorage()
              .deleteSecureData('token')
              .then((value) => GoRouter.of(event.context).go(AppRouteName.categorySectionRouteName));
          event.context.read<HomeBloc>().stores?.clear();
          event.context.read<GlobalDataCubit>().update(storeImage: null, profileImage: null);
          event.context.read<DrawerCubit>().isHome = true;
          event.context.read<DrawerCubit>().currentIndex = 0;
        } else {
          ReusableSnackbar(
            message: 'Oopse! Something went wrong',
            isDefault: false,
          ).showSnackMessage();
        }
        emit(RemoveAccountState());
      },
    );
  }
}
