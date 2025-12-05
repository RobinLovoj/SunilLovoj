import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_bloc.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_event.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_state.dart';
import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_toggle_model.dart';
import 'package:lovoj/master_tailor/widget/mt_all_task_home_page.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class MasterTailorMainHomePage extends HookWidget {
  MasterTailorMainHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final _scaffoldKey = useMemoized(() => GlobalKey<ScaffoldState>());
    var qrScanned = useState<bool>(false);
    var scannedData = useState<Productqr>(Productqr());
    var isAlreadyInProgress = useState<bool>(false);

    Future<void> _scanQRCode() async {
      Barcode? scanedData = await GoRouter.maybeOf(context)?.push(AppRouteName.qRCodePage);

      if (scanedData != null && scanedData.rawValue != null && scanedData.rawValue!.isNotEmpty) {
        debugPrint("ScanData-> ${scanedData.rawValue}");

        try {
          String id = scanedData.rawValue!.split('/').last;
          debugPrint('QrCode_id->: $id');

          if (id.isNotEmpty) {
            BlocProvider.of<MasterTailorBloc>(context).add(MasterTailorQrCodeScanEvent(id: id));
          } else {
            ReusableSnackbar(
              message: "Invalid QR code format",
              isDefault: false,
              isError: true,
            ).showSnackMessage();
          }
        } catch (e) {
          ReusableSnackbar(
            message: "Error parsing QR code: $e",
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }
      }
    }

    // Function to check if product is already in progress and redirect
    void _checkAndRedirectIfInProgress(Productqr product) {
      bool alreadyInProgress = product.qr != null && product.qr!.any((item) => item.qrScanBy?.mastertailor == true);

      if (alreadyInProgress) {
        isAlreadyInProgress.value = true;
        // Redirect to ongoing page immediately
        Future.delayed(Duration.zero, () {
          context.push(AppRouteName.masterTailorOngoingPage);
          // Reset states after navigation
          qrScanned.value = false;
          scannedData.value = Productqr();
          isAlreadyInProgress.value = false;
        });
      } else {
        isAlreadyInProgress.value = false;
      }
    }

    return BlocConsumer<MasterTailorBloc, MasterTailorState>(
      listener: (context, state) async {
        // --- QR scan result arrived ---
        if (state is MasterTailorQrCodeScanState) {
          final product = state.productDetails;

          // If product indicates "already in progress" in its data (check qr list)
          final alreadyInProgress =
              product.qr != null && product.qr!.any((item) => item.qrScanBy?.mastertailor == true);

          if (alreadyInProgress) {
            ReusableSnackbar(
              message: "Product already in progress.",
              isDefault: false,
              isError: true,
            ).showSnackMessage();

            // ensure UI shows initial view (no details)
            qrScanned.value = false;
            scannedData.value = Productqr();
            return; // stop further processing
          }

          // not in progress -> show details
          _checkAndRedirectIfInProgress(product);

          if (!isAlreadyInProgress.value) {
            qrScanned.value = true;
            scannedData.value = product;
            scannedData.notifyListeners();
          }
        }
        // --- QR scan error state (API/network) ---
        else if (state is MasterTailorQrCodeScanErrorState) {
          ReusableSnackbar(
            message: state.error,
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }

        // --- Search by PID result arrived ---
        if (state is MasterTailorSearchByPidState) {
          final product = state.productDetails;

          final alreadyInProgress =
              product.qr != null && product.qr!.any((item) => item.qrScanBy?.mastertailor == true);

          if (alreadyInProgress) {
            ReusableSnackbar(
              message: "Product already in progress.",
              isDefault: false,
              isError: true,
            ).showSnackMessage();

            qrScanned.value = false;
            scannedData.value = Productqr();
            return;
          }

          // otherwise show the data
          qrScanned.value = true;
          scannedData.value = product;
          scannedData.notifyListeners();
        } else if (state is MasterTailorSearchByPidErrorState) {
          ReusableSnackbar(
            message: state.error,
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }

        // --- handle Toggle result navigation as you already do ---
        if (state is MasterTailorToggleState) {
          final product = scannedData.value;

          bool alreadyInProgress = product.qr != null && product.qr!.any((item) => item.qrScanBy?.mastertailor == true);

          bool statusInProgress = state.res.updatedOrder != null &&
              state.res.updatedOrder!.mastertailorStatus != null &&
              state.res.updatedOrder!.mastertailorStatus!
                      .where((e) => e.productId == product.productId)
                      .firstOrNull
                      ?.status ==
                  'InProgress';

          if (alreadyInProgress || statusInProgress) {
            await context.push(AppRouteName.masterTailorOngoingPage);

            // Reset after navigation
            qrScanned.value = false;
            scannedData.value = Productqr();
            isAlreadyInProgress.value = false;
          }
        }

        // if (state is MasterTailorQrCodeScanState) {
        //   // Check if product is already in progress before showing UI
        //   _checkAndRedirectIfInProgress(state.productDetails);

        //   if (!isAlreadyInProgress.value) {
        //     qrScanned.value = true;
        //     scannedData.value = state.productDetails;
        //     debugPrint('afdsa->${state.productDetails.toJson()}');
        //     scannedData.notifyListeners();
        //   }
        // } else if (state is MasterTailorQrCodeScanErrorState) {
        //   ReusableSnackbar(
        //     message: state.error,
        //     isDefault: false,
        //     isError: true,
        //   ).showSnackMessage();
        // }

        if (state is MasterTailorSearchByPidState) {
          qrScanned.value = true;
          scannedData.value = state.productDetails;
          scannedData.notifyListeners();
        } else if (state is MasterTailorSearchByPidErrorState) {
          ReusableSnackbar(
            message: state.error,
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }

        // ✅ Handle navigation after accept
        if (state is MasterTailorToggleState) {
          final product = scannedData.value;

          bool alreadyInProgress = product.qr != null && product.qr!.any((item) => item.qrScanBy?.mastertailor == true);

          bool statusInProgress = state.res.updatedOrder != null &&
              state.res.updatedOrder!.mastertailorStatus != null &&
              state.res.updatedOrder!.mastertailorStatus!
                      .where((e) => e.productId == product.productId)
                      .firstOrNull
                      ?.status ==
                  'InProgress';

          if (alreadyInProgress || statusInProgress) {
            await context.push(AppRouteName.masterTailorOngoingPage);

            // ✅ Reset after navigation
            qrScanned.value = false;
            scannedData.value = Productqr();
            isAlreadyInProgress.value = false;
          }
        }
      },
      builder: (context, state) {
        Widget _buildSidebarItem({
          required IconData icon,
          required String title,
          required Color color,
          required VoidCallback onTap,
        }) {
          return ListTile(
            leading: Icon(icon, color: color, size: 24.sp),
            title: ReusableText(
              text: title,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.black,
            ),
            onTap: onTap,
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          );
        }

        Widget _buildLeftSidebar() {
          return Drawer(
            elevation: 0,
            clipBehavior: Clip.none,
            width: 250.w,
            backgroundColor: AppColor.white,
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      DrawerHeader(
                        decoration: BoxDecoration(
                          color: AppColor.pinkButton,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ReusableText(
                              text: "Master Tailor",
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColor.white,
                            ),
                            SizedBox(height: 5.h),
                          ],
                        ),
                      ),
                      _buildSidebarItem(
                        icon: Icons.home,
                        title: 'Home',
                        color: AppColor.pinkButton,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      Divider(height: 20.h, color: AppColor.greyText),
                      _buildSidebarItem(
                        icon: Entypo.list,
                        title: 'All Task',
                        color: AppColor.pinkButton,
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MtAllTaskHomePage(),
                            ),
                          );
                        },
                      ),
                      Divider(height: 20.h, color: AppColor.greyText),
                      _buildSidebarItem(
                        icon: Entypo.cycle,
                        title: 'On-Going Tasks',
                        color: Color(0xffFFAB07),
                        onTap: () {
                          Navigator.pop(context);
                          GoRouter.of(context).push(AppRouteName.masterTailorOngoingPage);
                        },
                      ),
                      _buildSidebarItem(
                        icon: Icons.task_alt,
                        title: 'Completed Tasks',
                        color: Colors.green,
                        onTap: () {
                          Navigator.pop(context);
                          GoRouter.of(context).push(AppRouteName.masterTailorCompletePage);
                        },
                      ),
                      _buildSidebarItem(
                        icon: MaterialCommunityIcons.cancel,
                        title: 'QC-Failed Tasks',
                        color: Colors.red,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      SizedBox(height: 20.h),
                      Divider(height: 20.h, color: AppColor.greyText),
                      _buildSidebarItem(
                        icon: Feather.log_out,
                        title: 'Logout',
                        color: AppColor.pinkButton,
                        onTap: () {
                          Navigator.pop(context);
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                          context.read<HomeBloc>().stores?.clear();
                          context.read<DrawerCubit>().isHome = true;
                          context.read<DrawerCubit>().currentIndex = 0;
                          SecureStorage()
                              .deleteSecureData('token')
                              .then((value) => context.go(AppRouteName.categorySectionRouteName));
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        // Don't show any UI if we're redirecting to ongoing page
        if (isAlreadyInProgress.value) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: CircularProgressIndicator(
                color: AppColor.pinkButton,
              ),
            ),
          );
        }

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.white,
          drawer: _buildLeftSidebar(),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              child: Column(
                children: [
                  // ✅ Header with menu
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.menu, color: AppColor.pinkButton),
                            onPressed: () {
                              _scaffoldKey.currentState?.openDrawer();
                            },
                          ),
                          SizedBox(width: 10.w),
                          ReusableRichText(
                            richData: [
                              RichTextModel(
                                text: 'Hello, ',
                                fontSize: 26.sp,
                                fontWeight: FontWeight.w500,
                                textColor: const Color(0xff252836),
                              ),
                              RichTextModel(
                                text: '${context.read<GlobalDataCubit>().userName}'.toTitleCase(),
                                textColor: AppColor.pinkText,
                                fontSize: 26.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ],
                      ),
                      ShrinkButton(
                        child: Icon(
                          Feather.log_out,
                          color: AppColor.pinkButton,
                        ),
                        onPressed: () {
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                          context.read<HomeBloc>().stores?.clear();
                          context.read<DrawerCubit>().isHome = true;
                          context.read<DrawerCubit>().currentIndex = 0;
                          SecureStorage()
                              .deleteSecureData('token')
                              .then((value) => context.go(AppRouteName.categorySectionRouteName));
                        },
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),

                  // ✅ Scan again button
                  qrScanned.value
                      ? Align(
                          alignment: Alignment.topRight,
                          child: ReusableButton(
                            isBoxDecoration: false,
                            hight: 32.h,
                            width: 120.w,
                            onPressed: () {
                              // Reset state to show scanner and search options again
                              qrScanned.value = false;
                              scannedData.value = Productqr();
                              isAlreadyInProgress.value = false;
                            },
                            text: "Scan Again",
                            fontSize: 16.sp,
                            isLoading: state is MTScanAgainLoadingingState,
                            fontWeight: FontWeight.w600,
                            textColor: AppColor.pinkText,
                            fontFamily: AppFont.poppins,
                            borderSideColor: AppColor.pinkButtonShadowColor,
                            buttonBackgroundColor: AppColor.whiteText,
                          ),
                        )
                      : const SizedBox.shrink(),
                  SizedBox(height: 10.h),

                  // ✅ Main Content - UI from old code
                  !qrScanned.value
                      ? Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: ReusableText(
                                text: "Available Tasks",
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                                color: AppColor.black,
                              ),
                            ),
                            SizedBox(height: 15.h),
                            SizedBox(height: 15.h),

                            Container(
                              width: double.infinity,
                              height: 195.h,
                              child: GestureDetector(
                                onTap: _scanQRCode,
                                child: Column(
                                  children: [
                                    SizedBox(height: 40.h),
                                    Icon(
                                      Icons.qr_code_scanner,
                                      size: 80.sp,
                                      color: AppColor.pinkButton,
                                    ),
                                    SizedBox(height: 10.h),
                                    ReusableText(
                                      text: "Scan QR Code",
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.pinkButton,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: 15.h),

                            // OR Divider
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: AppColor.greyText,
                                    thickness: 1,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                                  child: ReusableText(
                                    text: "OR",
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.greyText,
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: AppColor.greyText,
                                    thickness: 1,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 15.h),

                            // Search PID Field

                            ReusableSearchBox(
                              searchHint: 'Search PID',
                              borderRadius: 12.r,
                              borderColor: Color.fromARGB(255, 167, 167, 167),
                              isFilter: false,
                              onFilterTap: () {},
                              onSearchTap: (query) {
                                if (query.isNotEmpty) {
                                  BlocProvider.of<MasterTailorBloc>(context)
                                      .add(MasterTailorSearchByPidEvent(pid: query));
                                }
                              },
                              onSearchQuery: (value) {},
                            ),
                          ],
                        )
                      : Container(
                          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            border: Border.all(
                              color: Color(0xff000000).withValues(alpha: 0.20),
                              width: 1.w,
                            ),
                            borderRadius: BorderRadius.circular(15.w),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 4),
                                blurRadius: 20,
                                spreadRadius: 0,
                                color: Color(0xffFFFFFF),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: 10.h),
                              Container(
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        height: 109.h,
                                        width: 109.w,
                                        alignment: Alignment.topRight,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16.w),
                                        ),
                                        child: ReusableImage(
                                          reusableImageType: ReusableImageType.Network,
                                          imageUrl: scannedData.value.fabricImage ?? '',
                                          height: 170.h,
                                          width: double.maxFinite,
                                          borderRadius: BorderRadius.circular(15.w),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10.w),
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: (scannedData.value.productName?.length ?? 0) > 10 ? 160.w : 92.w,
                                            decoration: BoxDecoration(
                                              color: Color(0xffffab07),
                                              borderRadius: BorderRadius.circular(10.w),
                                            ),
                                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                            child: ReusableText(
                                              textAlign: TextAlign.center,
                                              text: scannedData.value.productName ?? '',
                                              fontSize: 16.sp,
                                              color: Colors.white,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(height: 5.h),
                                          ReusableRichText(
                                            richData: [
                                              RichTextModel(
                                                text: 'P ID: ',
                                                textColor: AppColor.black,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: 1,
                                              ),
                                              RichTextModel(
                                                text: scannedData.value.productNumber ?? '',
                                                textColor: AppColor.black,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: 1,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5.h),
                                          ReusableText(
                                            text: "Fabric Name: ${scannedData.value.fabricName}",
                                            fontSize: 14.sp,
                                            maxLines: 2,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          SizedBox(height: 3.h),
                                          ReusableText(
                                            text: "Fabric Material: ${scannedData.value.fabricMaterial}",
                                            fontSize: 14.sp,
                                            maxLines: 2,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          SizedBox(height: 3.h),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              ReusableText(
                                                text: "Quantity:",
                                                maxLines: 1,
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              SizedBox(width: 5.w),
                                              ReusableText(
                                                text: scannedData.value.quantity ?? '',
                                                maxLines: 1,
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor.pinkText,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 3.h),
                                          ReusableText(
                                            text:
                                                "Delivery Date: ${scannedData.value.deliveryDate != null ? DateFormat('dd-MM-yyyy').format(DateTime.parse(scannedData.value.deliveryDate!.toString())) : 'NA'}",
                                            fontSize: 12.sp,
                                            maxLines: 2,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          SizedBox(height: 3.h),
                                          ReusableText(
                                            text: 'Order Id: ${scannedData.value.orderNumber}',
                                            fontSize: 12.sp,
                                            maxLines: 2,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 18.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ReusableButton(
                                    isBoxDecoration: false,
                                    hight: 52.h,
                                    onPressed: () {
                                      debugPrint('orderId: ${scannedData.value.orderId}');
                                      BlocProvider.of<MasterTailorBloc>(context).add(
                                        MasterTailorToggleEvent(
                                          id: scannedData.value.orderId ?? '',
                                          productId: scannedData.value.productId ?? '',
                                          toggle: MasterTailorToggleModel(
                                            status: 'InProgress',
                                          ),
                                        ),
                                      );
                                    },
                                    text: 'Accept',
                                    fontSize: 20.sp,
                                    isLoading: state is MasterTailorToggleLoadingingState,
                                    fontWeight: FontWeight.w600,
                                    textColor: AppColor.pinkText,
                                    fontFamily: AppFont.poppins,
                                    borderSideColor: AppColor.pinkButtonShadowColor,
                                    buttonBackgroundColor: AppColor.whiteText,
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
