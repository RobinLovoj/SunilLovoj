import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_radiobutton/reusable_radio_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/event/login_event.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/my_order_delivery_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/worker/login/event/worker_login_event.dart';
import 'package:lovoj/worker/login/state/worker_login_state.dart';

class OrderMethods {
  final BuildContext context;
  final OfflineCustomer item;
  ValueNotifier<List<int>> orderStatus;
  final String orderType;
  final bool isDelete;
  final VoidCallback onDeliveryChange;

  OrderMethods(
    this.context, {
    required this.item,
    required this.orderStatus,
    required this.orderType,
    required this.isDelete,
    required this.onDeliveryChange,
  });

  int currentStatus(String productId, int pIndex) {
    int _status = 0;
    if (item.quickOrderStatus != null &&
        item.quickOrderStatus!.cutterStatus != null &&
        item.quickOrderStatus!.cutterStatus!.isNotEmpty &&
        item.quickOrderStatus!.cutterStatus!
                .where((e) => e.productId == productId)
                .firstOrNull
                ?.status ==
            'Completed') {
      _status = 1;
    }
    if (item.quickOrderStatus != null &&
        item.quickOrderStatus!.masterStatus != null &&
        item.quickOrderStatus!.masterStatus!.isNotEmpty &&
        item.quickOrderStatus!.masterStatus!
                .where((e) => e.productId == productId)
                .firstOrNull
                ?.status ==
            'Completed') {
      _status = 2;
    }
    if (item.quickOrderStatus != null &&
        item.quickOrderStatus!.stichingStatus != null &&
        item.quickOrderStatus!.stichingStatus!.isNotEmpty &&
        item.quickOrderStatus!.stichingStatus!
                .where((e) => e.productId == productId)
                .firstOrNull
                ?.status ==
            'Completed') {
      _status = 3;
    }
    if (item.quickOrderStatus != null &&
        item.quickOrderStatus!.qcStatus != null &&
        item.quickOrderStatus!.qcStatus!.isNotEmpty &&
        item.quickOrderStatus!.qcStatus!
                .where((e) => e.productId == productId)
                .firstOrNull
                ?.status ==
            'Completed') {
      _status = 4;
    }
    if (item.quickOrderStatus != null &&
        item.quickOrderStatus!.deliveryStatus != null &&
        item.quickOrderStatus!.deliveryStatus!.isNotEmpty &&
        item.quickOrderStatus!.deliveryStatus!
                .where((e) => e.productId == productId)
                .firstOrNull
                ?.status ==
            'Completed') {
      _status = 5;
    }

    return _status;
  }

  void updateOrderStatus() {
    if (item.productData != null &&
        item.productData!.isNotEmpty &&
        item.productData![0].product != null &&
        item.productData![0].product!.isNotEmpty) {
      orderStatus.value =
          List.generate((item.productData![0].product!.length), (index) {
        return (item.quickOrderStatus!.markedStatus.toString().toLowerCase() ==
                    "incomplete" ||
                (item.quickOrderStatus?.status ?? false) == false)
            ? -1
            : currentStatus(item.productData![0].product![index].id!, index);
      });
      orderStatus.notifyListeners();
    }
    if (item.producAltreationtData != null &&
        item.producAltreationtData!.isNotEmpty &&
        item.producAltreationtData![0].alteration != null &&
        item.producAltreationtData![0].alteration!.isNotEmpty) {
      orderStatus.value = [
        ...orderStatus.value,
        ...List.generate((item.producAltreationtData![0].alteration!.length),
            (index) {
          return (item.quickOrderStatus!.markedStatus
                          .toString()
                          .toLowerCase() ==
                      "incomplete" ||
                  (item.quickOrderStatus?.status ?? false) == false)
              ? -1
              : currentStatus(
                  item.producAltreationtData![0].alteration![index].id!, index);
        })
      ];
      orderStatus.notifyListeners();
    }
    if ((item.readymadeProductData != null &&
        item.readymadeProductData!.isNotEmpty &&
        item.readymadeProductData![0].products != null &&
        item.readymadeProductData![0].products!.isNotEmpty)) {
      orderStatus.value = [
        ...orderStatus.value,
        ...List.generate((item.readymadeProductData![0].products!.length),
            (index) {
          return 5;
        })
      ];
      orderStatus.notifyListeners();
    }
    if ((item.readymadeAccessoriesData != null &&
        item.readymadeAccessoriesData!.isNotEmpty &&
        item.readymadeAccessoriesData![0].accessories != null &&
        item.readymadeAccessoriesData![0].accessories!.isNotEmpty)) {
      orderStatus.value = [
        ...orderStatus.value,
        ...List.generate(
            (item.readymadeAccessoriesData![0].accessories!.length), (index) {
          return 5;
        })
      ];
      orderStatus.notifyListeners();
    }
  }

  void showpop({
    required String customerId,
    required String productID,
    required VoidCallback callback,
  }) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _isDelete = useState<bool>(false);
          final _storeController = useTextEditingController();
          final _emailController = useTextEditingController();
          final _passwordController = useTextEditingController();
          var _isLoading = useState<bool>(false);

          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: AnimatedContainer(
              duration: Duration.zero,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 1.w),
                borderRadius: BorderRadius.circular(32.r),
              ),
              height: _isDelete.value ? (388.h + 45) : 210.h,
              width: 280.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: isDelete ? "Confirm Re-Store" : "Confirm Delete",
                        fontFamily: AppFont.poppins,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff242424),
                      ),
                      ReusableCloseIcon(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        iconColor: AppColor.pinkButton,
                        size: 24.sp,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  _isDelete.value == false
                      ? Column(
                          children: [
                            ReusableText(
                              text:
                                  "Are you sure to ${isDelete ? "Re-Store" : "delete"} the Order?",
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff8c8c8c),
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                            ),
                            SizedBox(
                              height: 28.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ReusableButton(
                                  buttonBackgroundColor: Colors.white,
                                  borderRadius: 12.r,
                                  hight: 47.h,
                                  width: 115.w,
                                  isBoxDecoration: false,
                                  borderSideColor: AppColor.pinkButton,
                                  fontSize: 16.sp,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w600,
                                  textColor: Colors.black,
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  text: "NO",
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableButton(
                                  borderRadius: 12.r,
                                  hight: 47.h,
                                  width: 115.w,
                                  text: 'YES',
                                  fontSize: 16.sp,
                                  isBoxDecoration: false,
                                  fontWeight: FontWeight.w600,
                                  textColor: AppColor.white,
                                  borderSideColor: AppColor.pinkText,
                                  buttonBackgroundColor: AppColor.pinkButton,
                                  fontFamily: AppFont.poppins,
                                  onPressed: () {
                                    _isDelete.value = true;
                                    _isDelete.notifyListeners();
                                  },
                                ),
                              ],
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            ReusableTextField(
                              isLabelExcluded: true,
                              controller: _storeController,
                              textFormFiledHeight: 47.h,
                              excludedLabelText: "Store Id",
                              focusedBorderColor: AppColor.pinkButton,
                              boderRadius: 8.w,
                              hintText: 'Enter Store Id',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Color(0xff8c8c8c),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            ReusableTextField(
                              isLabelExcluded: true,
                              textFormFiledHeight: 47.h,
                              controller: _emailController,
                              excludedLabelText: "Email",
                              focusedBorderColor: AppColor.pinkButton,
                              boderRadius: 8.w,
                              hintText: 'Enter Email',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Color(0xff8c8c8c),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            ReusableTextField(
                              isLabelExcluded: true,
                              obscureText: true,
                              textFormFiledHeight: 47.h,
                              controller: _passwordController,
                              excludedLabelText: "Password",
                              focusedBorderColor: AppColor.pinkButton,
                              boderRadius: 8.w,
                              hintText: 'Enter Password',
                              inputFormatters: [
                                FilteringTextInputFormatter.deny(RegExp(r'\s'))
                              ],
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Color(0xff8c8c8c),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(
                              height: 18.h,
                            ),
                            BlocConsumer<AuthBlocBloc, AuthBlocState>(
                              listener: (context, state) {
                                _isLoading.value = false;
                                _isLoading.notifyListeners();
                                if (state is LoginState) {
                                  if (state.loginModel != null &&
                                      state.loginModel!.user != null) {
                                    BlocProvider.of<MyOrderBloc>(context).add(
                                        MyOrderChangeStatusEvent(
                                            customerId: customerId,
                                            orderType: "offline",
                                            productID: productID,
                                            callback: callback));
                                    Navigator.pop(context);
                                  }
                                }
                                if (state is WorkerLoginState) {
                                  if (state.workerLoginModel != null &&
                                      state.workerLoginModel!.worker != null) {
                                    BlocProvider.of<MyOrderBloc>(context).add(
                                        MyOrderChangeStatusEvent(
                                            customerId: customerId,
                                            orderType: "offline",
                                            productID: productID,
                                            callback: callback));
                                    Navigator.pop(context);
                                  }
                                }
                              },
                              builder: (context, state) {
                                return ReusableButton(
                                  borderRadius: 12.r,
                                  hight: 47.h,
                                  width: 190.w,
                                  text: isDelete
                                      ? 'Re-Store Order'
                                      : 'Delete Order',
                                  fontSize: 16.sp,
                                  isLoading: _isLoading.value,
                                  loadingColorLeftDot: AppColor.white,
                                  loadingColorRightDot: AppColor.white,
                                  isBoxDecoration: false,
                                  fontWeight: FontWeight.w600,
                                  textColor: AppColor.white,
                                  borderSideColor: AppColor.pinkText,
                                  buttonBackgroundColor: AppColor.pinkButton,
                                  fontFamily: AppFont.poppins,
                                  onPressed: () {
                                    if (_storeController.text
                                            .trim()
                                            .toLowerCase() ==
                                        context
                                            .read<GlobalDataCubit>()
                                            .storeNumber
                                            .toString()
                                            .trim()
                                            .toLowerCase()) {
                                      _isLoading.value = true;
                                      _isLoading.notifyListeners();
                                      String? storeType = context
                                                  .read<GlobalDataCubit>()
                                                  .loginModel!
                                                  .user !=
                                              null
                                          ? context
                                              .read<GlobalDataCubit>()
                                              .loginModel!
                                              .user
                                              ?.storeType
                                          : context
                                              .read<GlobalDataCubit>()
                                              .loginModel!
                                              .worker
                                              ?.storeType;
                                      String? role = context
                                                  .read<GlobalDataCubit>()
                                                  .loginModel!
                                                  .user !=
                                              null
                                          ? context
                                              .read<GlobalDataCubit>()
                                              .loginModel!
                                              .user!
                                              .role
                                          : context
                                              .read<GlobalDataCubit>()
                                              .loginModel!
                                              .worker!
                                              .role;
                                      if (role == 'admin') {
                                        BlocProvider.of<AuthBlocBloc>(context)
                                            .add(LoginEvent(
                                          email: _emailController.text,
                                          password: _passwordController.text,
                                          storeType: storeType,
                                          context: context,
                                          role: role,
                                        ));
                                      } else {
                                        BlocProvider.of<AuthBlocBloc>(context)
                                            .add(WorkerLoginEvent(
                                          email: _emailController.text,
                                          password: _passwordController.text,
                                          storeNumber: _storeController.text,
                                          context: context,
                                          role: role,
                                        ));
                                      }
                                    } else {
                                      Navigator.pop(context);
                                      ReusableSnackbar(
                                              message: "InValid Store Id",
                                              isDefault: false,
                                              isError: true)
                                          .showSnackMessage();
                                    }
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  String getStausText(type) {
    switch (type.toString().toLowerCase()) {
      case 'incomplete':
        return 'Incomplete';
      case 'completed':
        if (orderStatus.value.every((e) => e == 4) == true) {
          return 'QC Done';
        } else if (orderStatus.value.every((e) => e == 5) == true) {
          return 'Delivered';
        } else {
          return 'In-Progress';
        }
      case 'null':
        if (item.quickOrderStatus?.status == false) {
          return 'Incomplete';
        } else {
          if (orderStatus.value.every((e) => e == 4) == true) {
            return 'QC Done';
          } else if (orderStatus.value.every((e) => e == 5) == true) {
            return 'Delivered';
          } else {
            return 'In-Progress';
          }
        }

      default:
        if (orderType == "Online") {
          if (orderStatus.value.every((e) => e == 4) == true) {
            return 'QC Done';
          } else if (orderStatus.value.every((e) => e == 5) == true) {
            return 'Delivered';
          } else {
            return 'In-Progress';
          }
        } else {
          return 'In-Progress';
        }
    }
  }

  Color getHeaderColor(type) {
    switch (type.toString().toLowerCase()) {
      case 'incomplete':
        return Color(0xffF2F2F2);
      case 'completed':
        if (orderStatus.value.every((e) => e == 4)) {
          return AppColor.pinkButton;
        } else if (orderStatus.value.every((e) => e == 5) == true) {
          return Color(0xff017F0E);
        } else {
          return Color.fromARGB(255, 0, 115, 255);
        }
      case 'null':
        if (item.quickOrderStatus?.status == false) {
          return Color(0xffF2F2F2);
        } else {
          if (orderStatus.value.every((e) => e == 4)) {
            return AppColor.pinkButton;
          } else if (orderStatus.value.every((e) => e == 5) == true) {
            return Color(0xff017F0E);
            // return Color(0xff009F10);
          } else {
            return Color.fromARGB(255, 0, 115, 255);
          }
        }
      default:
        if (orderType == "Online") {
          if (orderStatus.value.every((e) => e == 4)) {
            return AppColor.pinkButton;
          } else if (orderStatus.value.every((e) => e == 5) == true) {
            return Color(0xff017F0E);
            // return Color(0xff009F10);
          } else {
            return Color.fromARGB(255, 0, 115, 255);
          }
        } else {
          return AppColor.pinkButton;
        }
    }
  }

  Color getArrowColor(type) {
    switch (type.toString().toLowerCase()) {
      case 'incomplete':
        return AppColor.pinkButton;
      case 'completed':
        if (orderStatus.value.every((e) => e == 4)) {
          return AppColor.pinkButton;
        } else if (orderStatus.value.every((e) => e == 5) == true) {
          return Color(0xff017F0E);
          // return Color(0xff009F10);
        } else {
          return Color.fromARGB(255, 0, 115, 255);
        }
      case 'null':
        if (item.quickOrderStatus?.status == false) {
          return AppColor.pinkButton;
        } else {
          if (orderStatus.value.every((e) => e == 4)) {
            return AppColor.pinkButton;
          } else if (orderStatus.value.every((e) => e == 5) == true) {
            return Color(0xff017F0E);
            // return Color(0xff009F10);
          } else {
            return Color.fromARGB(255, 0, 115, 255);
          }
        }
      default:
        if (orderType == "Online") {
          if (orderStatus.value.every((e) => e == 4)) {
            return AppColor.pinkButton;
          } else if (orderStatus.value.every((e) => e == 5) == true) {
            return Color(0xff017F0E);
            // return Color(0xFF0A7014);
          } else {
            return Color.fromARGB(255, 0, 115, 255);
          }
        } else {
          return AppColor.pinkButton;
        }
    }
  }

  Color getIndicatorColor(type) {
    switch (type.toString().toLowerCase()) {
      case 'incomplete':
        return AppColor.pinkButton;
      case 'completed':
        if (orderStatus.value.every((e) => e == 5)) {
          return AppColor.white;
        } else if (orderStatus.value.every((e) => e == 4) == true) {
          return AppColor.white;
        } else {
          return AppColor.white;
        }
      case 'null':
        if (item.quickOrderStatus?.status == false) {
          return AppColor.pinkButton;
        } else {
          if (orderStatus.value.every((e) => e == 5)) {
            return AppColor.pinkButton;
          } else if (orderStatus.value.every((e) => e == 4) == true) {
            return AppColor.white;
          } else {
            return AppColor.white;
          }
        }
      default:
        if (orderType == "Online") {
          if (orderStatus.value.every((e) => e == 5)) {
            return AppColor.pinkButton;
          } else if (orderStatus.value.every((e) => e == 4) == true) {
            return AppColor.pinkButton;
          } else {
            return AppColor.white;
          }
        } else {
          return AppColor.white;
        }
    }
  }

  Color getHeaderTextColor(type) {
    switch (type.toString().toLowerCase()) {
      case 'incomplete':
        return AppColor.black;
      case 'completed':
        if (orderStatus.value.every((e) => e == 4)) {
          return AppColor.white;
        } else if (orderStatus.value.every((e) => e == 5)) {
          return AppColor.white;
        } else {
          return AppColor.white;
        }
      case 'null':
        if (item.quickOrderStatus?.status == false) {
          return AppColor.black;
        } else {
          if (orderStatus.value.every((e) => e == 4)) {
            return AppColor.white;
          } else if (orderStatus.value.every((e) => e == 5)) {
            return AppColor.white;
          } else {
            return AppColor.white;
          }
        }
      default:
        if (orderType == "Online") {
          if (orderStatus.value.every((e) => e == 4)) {
            return AppColor.black;
          } else if (orderStatus.value.every((e) => e == 5)) {
            return AppColor.black;
          } else {
            return AppColor.white;
          }
        } else {
          return AppColor.black;
        }
    }
  }

  Future<List<String>?> showSheet(parentContext, MyOrderAdminDeliveryEvent event,
      {required VoidCallback onSuccess}) {
    return showModalBottomSheet(
        context: parentContext,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: false,
        useSafeArea: true,
        useRootNavigator: true,
        isDismissible: true,
        isScrollControlled: true,
        elevation: 5,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.r),
          topRight: Radius.circular(15.r),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        )),
        builder: (_) {
          return DeliveryBottomSheet(
            parentContext: parentContext,
            event: event,
            onSuccess: onSuccess,
            onDeliveryChange: onDeliveryChange,
            item: item,
          );
        });
  }
}

void editStatus(context, selectedIndex, Function(String s) callback) {
  List<String> status = [
    "Order",
    "Cutter",
    "Master Tailor",
    "Stitching",
    "QC",
    "Delivered",
  ];
  ReusableDailog(
      borderRadius: 32.r,
      barrierDismiss: false,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 32.w,
      ),
      context: context,
      child: HookBuilder(builder: (context) {
        var stepLabelString = useState<int>(-1);
        final tablet = useListenable(isTablet);
        return Container(
          margin: EdgeInsets.symmetric(
              horizontal: tablet.value ? 35.w : 28.w,
              vertical: tablet.value ? 34.h : 24.h),
          height: tablet.value ? 360.h : 240.h,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "Edit Status",
                    fontFamily: AppFont.poppins,
                    fontSize: tablet.value ? 24.sp : 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  ReusableCloseIcon(
                    onTap: () {
                      context.pop();
                    },
                    iconColor: AppColor.pinkButton,
                    size: tablet.value ? 28.sp : 24.sp,
                  )
                ],
              ),
              SizedBox(
                height: 14.h,
              ),
              RadioWidgetDemo(
                stepLabels: status,
                fontSize: tablet.value ? 24.sp : 14.sp,
                radioSize: tablet.value ? 28.w : 24.w,
                spacing: tablet.value ? 20.w : 10.w,
                callBack: (p0, p1) {
                  stepLabelString.value = p1;
                },
                slectedIndex: selectedIndex,
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableButton(
                onPressed: () {
                  if (stepLabelString.value == -1) {
                    context.pop();
                  } else {
                    callback(status[stepLabelString.value]);
                  }
                },
                buttonBackgroundColor: Colors.white,
                hight: tablet.value ? 56.h : 52.h,
                width: tablet.value ? 280.w : 260.w,
                borderSideColor: Color(0xffF603D0),
                text: "Update Status",
                style: TextStyle(
                    fontFamily: AppFont.poppins,
                    fontSize: tablet.value ? 20.sp : 16.sp,
                    fontWeight: FontWeight.w600),
                textColor: Color(0xffF603D0),
              ),
            ],
          ),
        );
      })).simple();
}
