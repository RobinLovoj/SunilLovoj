import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/drawer_menu/presentation/drawer_menu.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/hidden_drawer/mock_data/screen_list.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/shopping_cart/cubit/product_cubit.dart';

import 'bloc/drawer_state.dart';

class HiddenDrawer extends HookWidget {
  final String storeType;
  final bool isHidden;

  const HiddenDrawer({
    super.key,
    required this.storeType,
    this.isHidden = false,
  });

  @override
  Widget build(BuildContext context) {
    // Memoize pages to prevent unnecessary recalculations
    final pages = useMemoized(() => _getPages(context), []);
    final tablet = useListenable(isTablet);

    // Cache frequently used values
    final screenSize = useMemoized(() => MediaQuery.sizeOf(context), []);
    final drawerCubit = useMemoized(() => context.read<DrawerCubit>(), []);

    return Scaffold(
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, result) async {
          if (didPop) return;

          if (context.mounted) {
            final currentState = drawerCubit.state;
            if (currentState.isOpenDrawer) {
              drawerCubit.closeDrawerCubit();
            } else {
              changePageOrExit(currentIndex: drawerCubit.currentIndex);
            }
          }
        },
        child: BlocConsumer<DrawerCubit, DrawerOpenState>(
          listenWhen: (previous, current) => previous.isOpenDrawer != current.isOpenDrawer,
          listener: (context, state) {
            debugPrint("Drawer ${state.isOpenDrawer}");
          },
          builder: (context, drawerState) {
            return Stack(
              children: [
                DrawerMenu(),
                _buildMainContent(context, drawerState, pages, screenSize, drawerCubit, tablet.value),
                _buildLoadingOverlay(context, drawerCubit, tablet.value),
              ],
            );
          },
        ),
      ),
    );
  }

  List<ScreenList> _getPages(BuildContext context) {
    final globalData = context.read<GlobalDataCubit>().loginModel;
    final userStoreType = globalData?.user?.storeType?.trim().toLowerCase();
    final workerStoreType = globalData?.worker?.storeType?.trim().toLowerCase();

    if (userStoreType == 'designer' || workerStoreType == 'designer') {
      final role = globalData?.user?.role ?? globalData?.worker?.role;

      return switch (role) {
        'sales' => salesScreens,
        'manager' => managerScreens,
        _ => designerScreens,
      };
    }
    return fabricScreens;
  }

  Widget _buildMainContent(
    BuildContext context,
    DrawerOpenState drawerState,
    List<ScreenList> pages,
    Size screenSize,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return GestureDetector(
      onHorizontalDragUpdate: (event) {
        // Optimize gesture detection with threshold
        const threshold = 5.0;
        if (event.delta.dx > threshold) {
          drawerCubit.openDrawerCubit();
        } else if (event.delta.dx < -threshold) {
          drawerCubit.closeDrawerCubit();
        }
      },
      child: Stack(
        children: [
          _buildShadowContainer(drawerState, screenSize, isTablet),
          _buildMainContainer(
            context,
            drawerState,
            pages,
            screenSize,
            drawerCubit,
            isTablet,
          ),
        ],
      ),
    );
  }

  Widget _buildShadowContainer(DrawerOpenState drawerState, Size screenSize, bool isTablet) {
    const animationDuration = Duration(milliseconds: 200);

    return AnimatedContainer(
      duration: animationDuration,
      transform: Matrix4.identity()
        ..translate(drawerState.xOffset - 20, drawerState.yOffset + 20, 0)
        ..scale(drawerState.scaleFactorInner),
      height: screenSize.height * 0.96,
      width: screenSize.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26.r),
        boxShadow: drawerState.isOpenDrawer
            ? [
                BoxShadow(
                  offset: const Offset(-4, 0),
                  spreadRadius: 0,
                  blurRadius: 30.w,
                  color: const Color(0xFFF603D0).withValues(alpha: 0.14),
                ),
              ]
            : null,
      ),
    );
  }

  Widget _buildMainContainer(
    BuildContext context,
    DrawerOpenState drawerState,
    List<ScreenList> pages,
    Size screenSize,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    const animationDuration = Duration(milliseconds: 200);
    final borderRadius = drawerState.isOpenDrawer ? 30.w : 0.0;

    return AnimatedContainer(
      duration: animationDuration,
      transform: Matrix4.identity()
        ..translate(drawerState.xOffset, drawerState.yOffset, 0)
        ..scale(drawerState.scaleFactorInner),
      height: screenSize.height,
      width: screenSize.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              _buildAppBar(context, drawerState, pages, drawerCubit, isTablet),
              Expanded(
                child: Container(
                  width: screenSize.width,
                  color: Colors.white,
                  child: pages[drawerCubit.currentIndex].screen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(
    BuildContext context,
    DrawerOpenState drawerState,
    List<ScreenList> pages,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    final currentPage = pages[drawerCubit.currentIndex];

    return ReusableAppBar(
      centerTitle: currentPage.isCentered,
      title: currentPage.title(isTablet),
      padding: EdgeInsets.symmetric(
        vertical: 6.h,
      ),
      leading: _buildDrawerToggle(drawerState, drawerCubit, isTablet),
      actions: drawerCubit.currentIndex == 0
          ? [
              _buildCartBadge(context, isTablet),
              SizedBox(width: 10.w),
            ]
          : drawerCubit.currentIndex == 6
              ? [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Feather.info,
                      color: Colors.black,
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(width: 10.w),
                ]
              : [],
    );
  }

  Widget _buildDrawerToggle(
    DrawerOpenState drawerState,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return GestureDetector(
      onTap: () {
        if (drawerState.isOpenDrawer) {
          drawerCubit.closeDrawerCubit();
        } else {
          drawerCubit.openDrawerCubit();
        }
      },
      child: ReusableImage(
        height: 30.h,
        width: 30.w,
        boxFit: BoxFit.fitHeight,
        assetsImageName: PngImages.home_category,
        reusableImageType: ReusableImageType.Assets,
      ),
    );
  }

  Widget _buildCartBadge(
    BuildContext context,
    bool isTablet,
  ) {
    return BlocConsumer<ProductCubit, ProductState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) {},
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        return state.when(
          initial: () => _buildCartIcon(0, context, isTablet),
          add: (cartProduct, apiStatusEnum) => _buildCartIcon(cartProduct?.length ?? 0, context, isTablet),
        );
      },
    );
  }

  Widget _buildCartIcon(
    int count,
    BuildContext context,
    bool isTablet,
  ) {
    return Center(
      child: Badge.count(
        backgroundColor: Colors.white,
        textColor: AppColor.pinkText,
        textStyle: TextStyle(
          fontSize: isTablet ? 12.sp : 10.sp,
          fontWeight: FontWeight.w400,
        ),
        count: count,
        child: ShrinkButton(
          onPressed: () => context.push(AppRouteName.shoppingCartRouteName),
          child: ReusableSvg(
            imageName: SvgImages.appBarCart,
            fit: BoxFit.contain,
            width: isTablet ? 32.w : 28.w,
            height: isTablet ? 32.w : 28.w,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingOverlay(
    BuildContext context,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return ValueListenableBuilder<QuikcOrderStatusEnum>(
      valueListenable: drawerCubit.loadingOrder,
      builder: (context, value, child) {
        if (value.status == OrderStatusEnum.idle) {
          return const SizedBox.shrink();
        }

        return Container(
          width: double.maxFinite,
          height: double.maxFinite,
          color: Colors.black.withValues(alpha: 0.9),
          child: _buildOverlayContent(value, drawerCubit, isTablet),
        );
      },
    );
  }

  Widget _buildOverlayContent(
    QuikcOrderStatusEnum value,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return switch (value.status) {
      OrderStatusEnum.loading => _buildLoadingContent(isTablet),
      OrderStatusEnum.error => _buildErrorContent(value, drawerCubit, isTablet),
      OrderStatusEnum.incomplete => _buildIncompleteContent(value, drawerCubit, isTablet),
      OrderStatusEnum.sucess => _buildSuccessContent(value, drawerCubit, isTablet),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildLoadingContent(
    bool isTablet,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LoadingAnimationWidget.discreteCircle(
          color: AppColor.pinkButton,
          size: 120.sp,
        ),
        SizedBox(height: 20.h),
        ReusableText(
          text: "Please Hold on....",
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.poppins,
          color: AppColor.white,
        ),
        SizedBox(height: 10.h),
        ReusableText(
          text: "We are processing your order.",
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          fontFamily: AppFont.poppins,
          color: AppColor.white,
        ),
      ],
    );
  }

  Widget _buildErrorContent(
    QuikcOrderStatusEnum value,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(
          'assets/json/order_error.json',
          width: 450.w,
          height: 350.h,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 20.h),
        ReusableText(
          text: "Oopsie!!!",
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.poppins,
          color: AppColor.white,
        ),
        SizedBox(height: 10.h),
        ReusableText(
          text: value.message,
          fontSize: 14.sp,
          maxLines: 10,
          fontWeight: FontWeight.w400,
          fontFamily: AppFont.poppins,
          color: AppColor.white,
        ),
        SizedBox(height: 20.h),
        ReusableButton(
          onPressed: () => _resetOrderStatus(drawerCubit),
          text: 'Continue',
          width: 150.w,
          hight: 47.h,
        ),
      ],
    );
  }

  Widget _buildIncompleteContent(
    QuikcOrderStatusEnum value,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(
          'assets/json/order_success.json',
          width: 450.w,
          height: 350.h,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ReusableText(
              text: "Order",
              fontSize: 26.sp,
              fontWeight: FontWeight.w700,
              fontFamily: AppFont.poppins,
              color: AppColor.white,
            ),
            ReusableText(
              text: "  ${value.orderNumber ?? ''}",
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              fontFamily: AppFont.poppins,
              color: AppColor.pinkButton,
            ),
          ],
        ),
        SizedBox(height: 10.h),
        ReusableText(
          text: "Saved for later Successfully...",
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          fontFamily: AppFont.poppins,
          color: AppColor.white,
        ),
        SizedBox(height: 20.h),
        ReusableButton(
          onPressed: () => _resetOrderStatusAndNavigate(drawerCubit),
          text: 'Continue',
          width: 150.w,
          hight: 47.h,
        ),
      ],
    );
  }

  Widget _buildSuccessContent(
    QuikcOrderStatusEnum value,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(
          'assets/json/order_success.json',
          width: 450.w,
          height: 350.h,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ReusableText(
              text: "Order",
              fontSize: 26.sp,
              fontWeight: FontWeight.w700,
              fontFamily: AppFont.poppins,
              color: AppColor.white,
            ),
            ReusableText(
              text: "  ${value.orderNumber ?? ''}",
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              fontFamily: AppFont.poppins,
              color: AppColor.pinkButton,
            ),
          ],
        ),
        SizedBox(height: 10.h),
        ReusableText(
          text: "Placed Successfully...",
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          fontFamily: AppFont.poppins,
          color: AppColor.white,
        ),
        SizedBox(height: 20.h),
        ReusableButton(
          onPressed: () => _resetOrderStatusAndNavigate(drawerCubit),
          text: 'Continue',
          width: 150.w,
          hight: 47.h,
        ),
      ],
    );
  }

  void _resetOrderStatus(DrawerCubit drawerCubit) {
    drawerCubit.loadingOrderCubit(
      QuikcOrderStatusEnum(status: OrderStatusEnum.idle, message: ''),
    );
  }

  void _resetOrderStatusAndNavigate(DrawerCubit drawerCubit) {
    _resetOrderStatus(drawerCubit);
    drawerCubit.changepageCubit(0);
  }
}
