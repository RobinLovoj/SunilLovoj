import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_roll_step.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_signup_worker_event.dart';
import 'package:lovoj/worker/add_worker/state_management/state/worker_sign_up_worker_state.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';
import 'package:lovoj/worker/state/worker_state.dart';

final _formkey = GlobalKey<FormState>();

class AdduserPopup with ValidationMixin {
  final Workers? worker;

  AdduserPopup({this.worker});
  void showAddUserPop({required BuildContext context}) {
    final ValueNotifier<String?> _role = ValueNotifier<String?>(null);
    final ValueNotifier<String?> _location = ValueNotifier<String?>(null);

    final ValueNotifier<String> _imagePath = ValueNotifier<String>('NO');
    final ValueNotifier<String> storeType = ValueNotifier<String>('designer');

    TextEditingController _email = TextEditingController();

    final TextEditingController _name = TextEditingController();
    Debounced _debounce = Debounced();
    final TextEditingController _password = TextEditingController();

    showModalBottomSheet(
      isDismissible: false,
      isScrollControlled: false,
      context: context,
      useSafeArea: true,
      useRootNavigator: true,
      scrollControlDisabledMaxHeightRatio: 220,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (_) {
        return HookBuilder(builder: (context) {
          final profileBloc = useMemoized(() => sl<WorkerBloc>());
          final tablet = useListenable(isTablet);
          return BlocProvider.value(
            value: context.read<ProfileBloc>(),
            child: Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: tablet.value ? 34.w : 20.w, vertical: 20.h),
              // height: 680.h,
              // fix tablet height
              constraints: BoxConstraints(
                minWidth: (MediaQuery.of(_).size.width * 0.75).h,
                maxHeight: (MediaQuery.of(_).size.height * 0.55).h,
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Add User",
                        fontFamily: AppFont.poppins,
                        fontSize: tablet.value ? 24.sp : 18.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff242424),
                      ),
                      SizedBox(
                        height: 35.h,
                        width: 35.w,
                        child: ReusableCloseIcon(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          size: tablet.value ? 28.sp : 24.sp,
                          iconColor: AppColor.pinkButton,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: tablet.value ? 16.h : 5.h,
                  ),
                  HookBuilder(builder: (context) {
                    var storetype = useListenable(storeType);
                    useEffect(() {
                      Future.microtask(() {
                        storetype.value = context.read<GlobalDataCubit>().loginModel!.user != null
                            ? context.read<GlobalDataCubit>().loginModel!.user?.storeType?.trim().toLowerCase() ??
                                'designer'
                            : context.read<GlobalDataCubit>().loginModel!.worker?.storeType?.trim().toLowerCase() ??
                                'designer';
                      });
                      return null;
                    }, []);
                    return Form(
                      key: _formkey,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                                text: getTranslated('fullname', context),
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff000000),
                                fontSize: tablet.value ? 16.sp : 12.sp),
                            SizedBox(height: 7.h),
                            ReusableTextField(
                              boderRadius: 15,
                              color: AppColor.pinkButton,
                              controller: _name,
                              hintText: getTranslated('fullname', context),
                              validator: (p0) => isEmptyText(text: p0),
                              textFormFiledHeight: tablet.value ? 56.h : 52.h,
                            ),
                            SizedBox(
                              height: tablet.value ? 16.h : 8.h,
                            ),
                            ReusableText(
                                text: getTranslated('email', context),
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff000000),
                                fontSize: tablet.value ? 16.sp : 12.sp),
                            SizedBox(height: 7.h),
                            ReusableTextField(
                              textFormFiledHeight: tablet.value ? 56.h : 52.h,
                              boderRadius: 15,
                              color: AppColor.pinkButton,
                              controller: _email,
                              onChanged: (p0) {
                                _debounce.run(() {
                                  saveEmailCache(p0, 1);
                                });
                              },
                              hintText: getTranslated('enter_your_email', context),
                            ),
                            SizedBox(
                              height: tablet.value ? 16.h : 8.h,
                            ),
                            ReusableText(
                                text: getTranslated('Password', context),
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff000000),
                                fontSize: tablet.value ? 16.sp : 12.sp),
                            SizedBox(height: 7.h),
                            ReusableTextField(
                              textFormFiledHeight: tablet.value ? 56.h : 52.h,
                              validator: (p0) => isEmptyText(text: p0),
                              controller: _password,
                              boderRadius: 15,
                              color: AppColor.pinkButton,
                              cursorColor: AppColor.pinkButton,
                              obscureText: false,
                              hintText: getTranslated('password', context),
                              inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                            ),
                            SizedBox(
                              height: tablet.value ? 16.h : 8.h,
                            ),
                            ReusableText(
                                text: getTranslated('role', context),
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff000000),
                                fontSize: tablet.value ? 16.sp : 12.sp),
                            SizedBox(height: 7.h),
                            ValueListenableBuilder(
                                valueListenable: _role,
                                builder: (context, value, child) {
                                  return PopOverDropDown(
                                    // width: 342.w,
                                    height: tablet.value ? 62.h : 48.h,
                                    itemMenuHeight: storeType.value == 'fabric' ? 45.h * 5 : 45.h * 6,
                                    itemHeight: 45.h,
                                    items: (storeType.value == 'fabric'
                                            ? <String>['Manager', 'PO', 'Cutter', 'QC/Packaging', 'Delivery']
                                            : <String>[
                                                'Cutter',
                                                'Dyeing',
                                                'Master Tailor',
                                                'Embroidery',
                                                'Stitching',
                                                'Trims',
                                                'Quality Control',
                                                'Delivery',
                                              ])
                                        .map((e) => PopOverMenuItem(value: e, title: e))
                                        .toList(),
                                    selectedColor: AppColor.pinkButton,
                                    selectedTextColor: Colors.white,
                                    value: _role.value ?? 'Select Role',
                                    onChange: (value) {
                                      _role.value = value;
                                      _role.notifyListeners();
                                    },
                                  );
                                }),
                            SizedBox(
                              height: storeType.value == 'fabric' ? 10.h : 0,
                            ),
                            storeType.value == 'fabric'
                                ? Padding(
                                    padding: EdgeInsets.only(left: 4.w),
                                    child: ReusableText(
                                        text: getTranslated('Location', context),
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff000000),
                                        fontSize: 12.sp),
                                  )
                                : SizedBox.shrink(),
                            SizedBox(height: storeType.value == 'fabric' ? 7.h : 0),
                            storeType.value == 'fabric'
                                ? ValueListenableBuilder(
                                    valueListenable: _location,
                                    builder: (context, value, child) {
                                      return PopOverDropDown(
                                        width: 342.w,
                                        itemHeight: 45.h,
                                        items:
                                            wareHouseLocations.map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                                        selectedColor: AppColor.pinkButton,
                                        selectedTextColor: Colors.white,
                                        value: _location.value ?? 'Select Location',
                                        onChange: (value) {
                                          _location.value = value;
                                          _location.notifyListeners();
                                        },
                                      );
                                    },
                                  )
                                : SizedBox.shrink(),
                            SizedBox(
                              height: tablet.value ? 35.h : 15.h,
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 0.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ReusableButton(
                                    elevation: WidgetStatePropertyAll(0),
                                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                                    buttonBackgroundColor: Color(0xffD9D9D9),
                                    borderRadius: 12.w,
                                    width: tablet.value ? 192.w : 160.w,
                                    hight: tablet.value ? 58.h : 47.h,
                                    isBoxDecoration: false,
                                    fontSize: tablet.value ? 16.sp : 14.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                    textColor: Color(0xff4D4D4D),
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    text: getTranslated("cancel", context),
                                    style: TextStyle(
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xff4D4D4D)),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  BlocBuilder<WorkerBloc, WorkerState>(
                                    bloc: profileBloc,
                                    builder: (context, state) {
                                      return ReusableButton(
                                        width: tablet.value ? 192.w : 160.w,
                                        hight: tablet.value ? 58.h : 47.h,
                                        borderRadius: 12.r,
                                        isLoading: state is WorkerSignUpLoadingState,
                                        onPressed: () async {
                                          if ((_formkey.currentState?.validate() ?? false) &&
                                              _role.value != null &&
                                              _name.text.isNotEmpty &&
                                              _email.text.isNotEmpty &&
                                              _password.text.isNotEmpty) {
                                            if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_email.text)) {
                                              ReusableSnackbar(
                                                      message: "Enter Valid Email ID", isDefault: false, isError: true)
                                                  .showSnackMessage();
                                              return;
                                            }
                                            if (storeType.value == 'fabric' && _location.value == null) {
                                              ReusableSnackbar(
                                                      message: "Location is Required", isDefault: false, isError: true)
                                                  .showSnackMessage();
                                              return;
                                            }
                                            profileBloc.add(
                                              WorkerSignUpWorkerEvent().copyWith(
                                                context: context,
                                                email: _email.text,
                                                name: _name.text,
                                                password: _password.text,
                                                imagePath: _imagePath.value.toString(),
                                                location: _location.value,
                                                role: _role.value != null
                                                    ? (() {
                                                        final normalized = _role.value!.toLowerCase().replaceAll(" ", "");
                                                        if (normalized == 'qualitycontrol' || normalized == 'qc/packaging') return 'QC';
                                                        if (normalized == 'dyeing') return 'helper';
                                                        return normalized;
                                                      })()
                                                    : null,
                                                token: context.read<GlobalDataCubit>().token,
                                              ),
                                            );
                                          } else {
                                            ReusableSnackbar(
                                              message: "Email, Name, Password, Role is Required",
                                            ).showSnackMessage();
                                          }
                                        },
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        loadingColorLeftDot: AppColor.white,
                                        loadingColorRightDot: AppColor.white,
                                        text: getTranslated('save', context),
                                        style: TextStyle(fontFamily: AppFont.poppins, fontWeight: FontWeight.w700),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  saveEmailCache(
    String email,
    int id,
  ) async {
    if (email.isNotEmpty) {}
  }
}
