import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_bloc.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_event.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_state.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/model/user_fabric_get_model.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/buisiness_wizard/business_details_onboarding.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/buisiness_wizard/business_profile_address_onboarding.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/buisiness_wizard/business_profile_onboarding.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/fabric_wizard/fabric_setup_list_user.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/product_wizard/product_makinglist_step.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/product_wizard/product_setup_list.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/profile_wizard/personal_profile_address_onboarding.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/profile_wizard/personal_profile_onboarding.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/speciality_wizard/speaclist_toggle_list.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/success_onboarding_page.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/web_setup_wizard/onboarding_web_setup.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/presentation/stepper/profile_stepper.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/business_profile_event.dart';
import 'package:lovoj/profile/event/personal_profile_event.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class OnboardingWizardPage extends HookWidget with ValidationMixin {
  OnboardingWizardPage({
    required this.job,
  });
  final String job;

  static final List<Widget> _stepsChild = [
    PersonalProfileOnboarding(),
    PersonalProfileAddressOnboarding(),
    BusinessProfileOnboarding(),
    BusinessProfileAddressOnboarding(),
    BusinessDetailsOnboarding(),
    OnBoardingProductSetupList(),
    OnBoardingProductMaking(),
    FabricSetupList(),
    SpeacialistToggleList(),
    OnBoardingLovojSetup(),
    SuccessOnboarding(),
  ];

  @override
  Widget build(BuildContext context) {
    var toolTipKeyStore = useMemoized(() => GlobalKey());
    var _index = useState<int>(1);
    final _formKey = useFormKey();
    var isFormFilled = useState<bool>(false);
    final tablet = useListenable(isTablet);

    bool isFormFil() {
      switch (_index.value) {
        case 1:
          if (profileOnboardingForm.value.name != null &&
              profileOnboardingForm.value.name!.isNotEmpty &&
              context.read<GlobalDataCubit>().storeImage != null &&
              context.read<GlobalDataCubit>().storeImage!.isNotEmpty &&
              shopName.value != null &&
              shopName.value!.isNotEmpty) {
            return true;
          }
          return true;
        case 8:
          if (userFabric.value.length > 0 || context.read<GlobalDataCubit>().loginModel!.user!.fabricStatus) {
            return true;
          }
          return false;
        default:
          return true;
      }
    }

    getStoreDetailsEvent() {
      BlocProvider.of<ProfileBloc>(context).add(StoreDetailsEvent(context: context));
    }

    Future<void> saveFabricForuser() async {
      DioClient dio = sl<DioClient>();

      if (userFabric.value.isNotEmpty) {
        for (int i = 0; i < userFabric.value.length; i++) {
          Fabric item = userFabric.value[i];
          var data = json.encode({
            "fabNumber": "${context.read<GlobalDataCubit>().storeNumber}${item.fabDashNumber}",
            "fabDashNumber": "${context.read<GlobalDataCubit>().storeNumber}${item.fabDashNumber}",
            "fabName": "${item.fabName}",
            "tilex": item.tilex,
            "tiley": item.tiley,
            "rotation": item.rotation,
            "contrast": 54,
            "brightness": 6,
            "glossy": false,
            "createdBy": "Lovoj",
            "fabricCategory": "${item.fabricCategory?.first ?? ''}",
            "fabricBrand": "${item.fabricBrand?.first ?? ''}",
            "fabricColor": "${item.fabricColor?.first ?? ''}",
            "fabricQuantity": (item.rollInfo?.length ?? 0) *
                (item.rollInfo?.fold<int>(0, (int sum, RollInfo e) => sum + (e.rollLength ?? 0)) ?? 0),
            "fabricComposition": "",
            "fabricSubCategory": "${item.fabricSubCategory?.first ?? ''}",
            "fabricMaterial": "${item.fabricMaterial?.first ?? ''}",
            "fabricPattern": "${item.fabricPattern?.first ?? ''}",
            "fabricType": "${item.fabricType?.first ?? ''}",
            "fabricCharacteristics": "${item.fabricCharacteristics?.first ?? ''}",
            "fabricSeason": "${item.fabricSeason?.first ?? ''}",
            "shopType": "Lovoj",
            "fabricDiscount": item.fabricDiscount ?? 0,
            "perMeterPrice": item.perMeterPrice ?? 0,
            "totalRollsPrice": (item.perMeterPrice ?? 0) * (item.rollInfo?.length ?? 0),
            "fabImage": "${item.fabImage}",
            "description": "${item.fabDescription}",
            "rollInfo": item.rollInfo != null && item.rollInfo!.isNotEmpty
                ? item.rollInfo
                    ?.map((r) => {
                          "rollLength": 100,
                          "rollIdentity": "${r.rollIdentity}",
                          "rackNumber": "${r.rackNumber}",
                          "stockLocation": "${r.stockLocation}",
                          "warehouse_location": "${r.warehouse_location}",
                          "unit": "${r.unit}",
                        })
                    .toList()
                : [],
          });

          try {
            await dio.post(ApiUrls.userFabricAdd, bodyData: data).then((value) async {
              await dio
                  .put("${ApiUrls.storeProfile}${context.read<GlobalDataCubit>().loginModel!.user!.storeId}",
                      data: json.encode({'fabricStatus': true}))
                  .then((value) {
                ReusableSnackbar(
                  message: "Fabric Setup Completed",
                  isDefault: false,
                  snackBarDuration: Duration(seconds: 2),
                  margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 32.h),
                ).showSnackMessage();
              }).whenComplete(() {
                getStoreDetailsEvent();
              });
            }).catchError((e) {
              ReusableSnackbar(
                      message: NetworkExceptions.getErrorMessage(NetworkExceptions.getDioException(e)!),
                      isDefault: false,
                      isError: true)
                  .showSnackMessage();

              debugPrint("Error Uploading Fabric ${e}");
              return;
            });
          } catch (e) {
            debugPrint("Error Uploading Fabric ${e}");
            return;
          }
        }
      } else {
        ReusableSnackbar(message: "Select Some Fabric to Add to Store", isDefault: false, isError: true)
            .showSnackMessage();
      }
      context.read<GlobalDataCubit>().loginModel!.user!.fabricStatus = true;
      userFabric.value.clear();
      _index.value++;
      _index.notifyListeners();
    }

    void submitPersonalProfile() {
      BlocProvider.of<OnBoardingWizardBloc>(context).add(
        OnBoardindWizardPersonalUpdateEvent(
          profileEvent: PersonalProfileEvent(
            request: profileOnboardingForm.value,
            isForUpdate: context.read<GlobalDataCubit>().loginModel!.user!.personalProfileStatus,
            context: context,
          ),
          storeEvent: StoreProfileUpdateEvent(
            isImage: false,
            name: profileOnboardingForm.value.name,
            mobileNumber: profileOnboardingForm.value.phoneNumber,
            city: profileOnboardingForm.value.ownerCityName,
            experience: '',
            shopName: shopName.value ?? '',
            shopAdress:
                "${profileOnboardingForm.value.ownerCityName},${profileOnboardingForm.value.state},${profileOnboardingForm.value.country}",
            storeType: job.toString(),
            id: context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '',
            context: context,
          ),
        ),
      );
    }

    void submitBusinessProfile() {
      BlocProvider.of<OnBoardingWizardBloc>(context).add(
        OnBoardindWizardBusinessUpdateEvent(
          profileEvent: BusinessProfileEvent(
            context: context,
            request: businessProfileOnboardingForm.value,
            isForUpdate: context.read<GlobalDataCubit>().loginModel!.user!.businessProfileStatus,
          ),
        ),
      );
    }

    void onSubmithandler() {
      if (_formKey.currentState?.validate() ?? false) {
        switch (_index.value) {
          case 1:
            if (context.read<GlobalDataCubit>().storeImage != null) {
              _index.value++;
            } else {
              ReusableSnackbar(message: "Profile Picture is Required", isDefault: false, isError: true)
                  .showSnackMessage();
            }
          case 2:
            if (profileOnboardingForm.value.name != null && profileOnboardingForm.value.name!.isNotEmpty) {
              submitPersonalProfile();
            } else {
              _index.value++;
            }
            break;
          case 5:
            if (businessProfileOnboardingForm.value.businessName != null &&
                businessProfileOnboardingForm.value.businessName!.isNotEmpty) {
              submitBusinessProfile();
            } else {
              _index.value++;
            }
          case 6:
            if (context
                    .read<GlobalDataCubit>()
                    .loginModel!
                    .user!
                    .makingProductList
                    .where((e) => e.trim().isNotEmpty)
                    .length ==
                0) {
              ReusableSnackbar(
                      message: "Please Select Some Products from Library to Setup", isDefault: false, isError: true)
                  .showSnackMessage();
            } else {
              _index.value++;
            }
          case 7:
            if (context.read<GlobalDataCubit>().loginModel!.user!.productStatus == false) {
              ReusableSnackbar(message: "Please Complete Setup for Selected Product", isDefault: false, isError: true)
                  .showSnackMessage();
            } else {
              _index.value++;
            }
          case 8:
            if (context.read<GlobalDataCubit>().loginModel!.user!.fabricStatus == false) {
              saveFabricForuser();
            } else {
              if (userFabric.value.length > 0) {
                saveFabricForuser();
              }
              _index.value++;
            }
          case 10:
            SecureStorage().writeSecureData(key: StorageKey.SETUP_COMPLETED, value: 'true');
            _index.value++;

          default:
            if (_index.value < 11 && _index.value > 0) {
              _index.value++;
            }
        }
      }
    }

    void handleNavigation() {
      debugPrint("Login Model ${context.read<GlobalDataCubit>().loginModel?.toJson()}");
      final user = context.read<GlobalDataCubit>().loginModel!.user!;
      
      // If profile is already complete, navigate directly to home instead of showing Success screen
      if (user.personalProfileStatus == true &&
          user.businessProfileStatus == true &&
          user.productStatus == true &&
          user.measurmentStatus == true &&
          user.fabricStatus == true &&
          user.specialist.isNotEmpty &&
          user.websitePermission == true) {
        // Profile is complete - navigate directly to home
        Future.microtask(() {
          if (context.mounted) {
            context.replace('${AppRouteName.homeRouteName}/${user.storeType}');
          }
        });
        return;
      }
      
      // Otherwise, navigate to the appropriate incomplete step
      if (user.personalProfileStatus == false) {
        _index.value = 1;
        return;
      } else if (user.businessProfileStatus == false) {
        _index.value = 3;
        return;
      } else if (user.productStatus == false && user.measurmentStatus == false) {
        _index.value = 6;
        return;
      } else if (user.fabricStatus == false) {
        _index.value = 8;
        return;
      } else if (user.specialist.isEmpty) {
        _index.value = 9;
        return;
      } else if (user.websitePermission == false) {
        _index.value = 10;
        return;
      } else {
        // All steps complete - navigate to home instead of showing Success screen
        Future.microtask(() {
          if (context.mounted) {
            context.replace('${AppRouteName.homeRouteName}/${user.storeType}');
          }
        });
        return;
      }
    }

    useEffect(() {
      Future.microtask(() async {
        shopName.value = context.read<GlobalDataCubit>().shopName ?? shopName.value;
        handleNavigation();
      });

      return () {};
    }, []);

    useEffect(() {
      Future.microtask(() {
        isFormFilled.value = isFormFil();
        profileOnboardingForm.addListener(() {
          isFormFilled.value = isFormFil();
        });
        shopName.addListener(() {
          isFormFilled.value = isFormFil();
        });
        businessProfileOnboardingForm.addListener(() {
          isFormFilled.value = isFormFil();
        });
        userFabric.addListener(() {
          isFormFilled.value = isFormFil();
        });
      });
      return null;
    }, [_index.value]);

    return Scaffold(
      backgroundColor: AppColor.white,
      persistentFooterButtons: [
        _index.value == 11
            ? ReusableButton(
                isBoxDecoration: false,
                borderRadius: 10.r,
                hight: tablet.value ? 36.h : 30.h,
                width: 125.w,
                elevation: WidgetStatePropertyAll(0),
                shadowColor: WidgetStatePropertyAll(Colors.transparent),
                onPressed: () {
                  context.replace(
                      '${AppRouteName.homeRouteName}/${context.read<GlobalDataCubit>().loginModel!.user!.storeType}');
                },
                text: "Continue",
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 18.sp : 16.sp,
                fontWeight: FontWeight.w600)
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShrinkButton(
                    onPressed: () {
                      SecureStorage()
                          .writeSecureData(key: StorageKey.PROFILE_SKIP, value: DateTime.now().toIso8601String());
                      GoRouter.of(context).go(
                        '${AppRouteName.homeRouteName}/${context.read<GlobalDataCubit>().loginModel!.user!.storeType}',
                      );
                    },
                    child: ReusableText(
                        text: "Skip",
                        textStyle: TextStyle(
                          fontSize: tablet.value ? 16.sp : 14.sp,
                          color: Color(0xffF603D0),
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        )),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _index.value > 1
                          ? ShrinkButton(
                              child: Center(
                                child: Icon(
                                  Ionicons.arrow_back_circle_outline,
                                  size: 32.sp,
                                  color: AppColor.pinkButton,
                                ),
                              ),
                              onPressed: () {
                                if (_index.value < 11 && _index.value > 0) {
                                  _index.value--;
                                }
                              },
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        width: _index.value > 1 ? 5.w : 0,
                      ),
                      ReusableButton(
                        isBoxDecoration: false,
                        borderRadius: 10.r,
                        hight: tablet.value ? 40.h : 30.h,
                        width: tablet.value ? 110.w : 95.w,
                        elevation: WidgetStatePropertyAll(0),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        onPressed: () {
                          // onSubmithandler();
                          if (isFormFilled.value) {
                            onSubmithandler();
                          }
                          debugPrint("Index: ${_index.value}");
                        },
                        text: "Next",
                        buttonBackgroundColor: isFormFilled.value ? AppColor.pinkButton : AppColor.greyText,
                        fontFamily: AppFont.poppins,
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ],
              ),
      ],
      appBar: ReusableAppBar(
        centerTitle: true,
        title: _index.value == 11
            ? SizedBox.shrink()
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ReusableText(
                    text: "Set-up your ",
                    textStyle: TextStyle(
                      fontSize: 22.sp,
                      color: Color(0xff252836),
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ReusableText(
                    text: "Store!",
                    textStyle: TextStyle(
                      fontSize: 22.sp,
                      color: Color(0xffF603D0),
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
        leading: _index.value == 11
            ? null
            : ReusablebackButton(
                onPress: () async {
                  bool isSkip = await confirmationPopup(context, title: 'Are You Sure You Want to Skip Store Setup?');
                  if (isSkip) {
                    GoRouter.of(context).go(
                        '${AppRouteName.homeRouteName}/${context.read<GlobalDataCubit>().loginModel!.user?.storeType ?? 'Designer'}');
                  }
                },
              ),
        actions: [
          Tooltip(
            key: toolTipKeyStore,
            richMessage: TextSpan(
              children: [
                TextSpan(
                  text: 'For Any Queries Contact Support at ',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                    fontFamily: AppFont.poppins,
                    color: AppColor.white,
                  ),
                ),
                TextSpan(
                  text: '+91 8800325124',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                    fontFamily: AppFont.poppins,
                    color: AppColor.white,
                  ),
                ),
              ],
            ),
            decoration: BoxDecoration(
              color: AppColor.greyText.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(10.r),
            ),
            padding: EdgeInsets.all(8.r),
            child: GestureDetector(
              child: Icon(
                SimpleLineIcons.question,
                size: 20.sp,
                color: AppColor.pinkAuthBackground,
              ),
              onTap: () {
                final dynamic toolTipEmail = toolTipKeyStore.currentState;
                toolTipEmail?.ensureTooltipVisible();
              },
            ),
          ),

          // ReusableSvg(
          //   imageName: SvgImages.drawerHelp,
          // ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (_index.value < 11 && _index.value > 1) {
            _index.value--;
          } else {
            try {
              Future.microtask(() {
                showExitPopup(context);
              });
            } catch (e) {
              debugPrint("Error Calling exit Popup $e");
            }
          }
        },
        child: Form(
          key: _formKey,
          child: SafeArea(
            child: Column(
              children: [
                _index.value < 6
                    ? ProfileStepper(
                        totalSteps: 5,
                        width: MediaQuery.of(context).size.width,
                        curStep: _index.value,
                        stepCompleteColor: AppColor.pinkButton,
                        currentStepColor: Color(0xffEEEDED),
                        inactiveColor: Color(0xffEEEDED),
                        lineWidth: 3.5,
                      )
                    : SizedBox.shrink(),
                Expanded(
                  flex: 9,
                  child: BlocConsumer<OnBoardingWizardBloc, OnBoardingWizardState>(
                    listener: (context, state) {
                      if (state is OnBoardingWizardPersonalUpdatedState && state.isSuccess == true) {
                        if (_index.value < 6 && _index.value > 0) {
                          _index.value++;
                        }
                      }
                    },
                    builder: (context, state) => SingleChildScrollView(
                      child: _stepsChild[_index.value - 1],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
