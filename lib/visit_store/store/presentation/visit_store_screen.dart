// ignore_for_file: must_be_immutable, deprecated_member_use_from_same_package, deprecated_member_use, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/app_rating.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/visit_store/store/bloc/visit_store_bloc.dart';
import 'package:lovoj/visit_store/store/model/store_fabric_model.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';
import 'package:lovoj/visit_store/store/presentation/visit_store_loading_page.dart';
import 'package:lovoj/visit_store/store/presentation/visit_store_nointernet.dart';

class VisitStoreScreen extends HookWidget {
  final String storeId;

  VisitStoreScreen({
    required this.storeId,
  });

  @override
  Widget build(BuildContext context) {
    final store = useState<StoreModel>(StoreModel());
    final filteredStore = useState<List<StoreFabImages>>([]);
    final searchController = useTextEditingController();
    final tablet = useListenable(isTablet);
    Future<void> refresh() async {
      BlocProvider.of<VisitStoreBloc>(context).add(VisitStoreGetStoreEvent(storeId: storeId));
    }

    useEffect(() {
      debugPrint("Visit Store Page Loaded");
      Future.microtask(() => refresh());

      return () {};
    }, [storeId]);

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        backGroundColor: Color(0xffF4EFEC),
        title: ReusableText(
          text: 'Visit Store',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ),
        actions: [
          ShrinkButton(
            onPressed: () {
              GoRouter.maybeOf(context)!.push(AppRouteName.shoppingCartRouteName);
            },
            child: Container(
              width: tablet.value ? 40.w : 35.w,
              height: tablet.value ? 40.h : 35.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              alignment: Alignment.center,
              child: Icon(
                Feather.shopping_cart,
                color: AppColor.black,
              ),
            ),
          ),
          SizedBox(
            width: 5.w,
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: LiquidPullToRefresh(
          onRefresh: () => refresh(),
          color: AppColor.pinkButton,
          child: SingleChildScrollView(
            child: BlocConsumer<VisitStoreBloc, VisitStoreState>(
              listener: (context, state) {
                if (state is VisitStoreListModelState && state.store.name != null) {
                  store.value = state.store;
                  store.notifyListeners();
                }
              },
              builder: (context, state) => Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  state is VisitStoreLoadingState
                      ? SizedBox(height: 300, child: VisitStoreLoadingPage())
                      : state is VisitStoreNoInternetState
                          ? SizedBox(
                              width: double.infinity,
                              height: MediaQuery.maybeOf(context)?.size.height,
                              child: VisitStoreNoInternetPage(
                                storeId: storeId,
                              ),
                            )
                          : Column(
                              children: [
                                ///////////  Visit Store Details Screen  \\\
                                SizedBox(
                                  width: double.infinity,
                                  height: tablet.value ? 520.h : 450.h,
                                  child: Stack(
                                    alignment: Alignment.topCenter,
                                    children: [
                                      CustomPaint(
                                        size: Size(double.infinity, tablet.value ? 430.h : 400.h),
                                        painter: RPSCustomPainter(),
                                      ),
                                      Positioned(
                                        top: tablet.value ? 350.h : 320.h,
                                        child: CircleAvatar(
                                          backgroundColor: AppColor.blackGrey,
                                          radius: tablet.value ? 80.r : 60.r,
                                          child: ReusableImage(
                                            height: 120.w,
                                            width: 120.w,
                                            imageUrl: store.value.storeImage,
                                            boxFit: BoxFit.contain,
                                            borderRadius: BorderRadius.circular(60.r),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20.w,
                                        ),
                                        child: Column(
                                          children: [
                                            Align(
                                              alignment: Alignment.center,
                                              child: ReusableText(
                                                text: store.value.name,
                                                fontSize: tablet.value ? 22.sp : 20.sp,
                                                fontWeight: FontWeight.w700,
                                                fontFamily: AppFont.poppins,
                                                color: Color(0xff252836),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 15.h,
                                            ),
                                            ReusableText(
                                              text: store.value.storeDescription,
                                              textAlign: TextAlign.justify,
                                              maxLines: 3,
                                              textStyle: TextStyle(
                                                fontSize: tablet.value ? 18.sp : 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff000000),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Wrap(
                                              runSpacing: 15.w,
                                              children: [
                                                Row(
                                                  children: [
                                                    SvgPicture.asset(
                                                      SvgImages.deliverBoxSvg,
                                                      fit: BoxFit.contain,
                                                      color: AppColor.black,
                                                    ),
                                                    SizedBox(width: 10.w),
                                                    ReusableText(
                                                      text: store.value.delivery ?? 'Delivery across India',
                                                      fontSize: tablet.value ? 18.sp : 16.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: Color(0xff000000),
                                                      textAlign: TextAlign.justify,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      MaterialCommunityIcons.clock_time_five_outline,
                                                      color: AppColor.black,
                                                      size: 15.sp,
                                                    ),
                                                    SizedBox(width: 10.w),
                                                    ReusableText(
                                                      text: 'Usually dispatches orders in 1-2 days',
                                                      fontSize: tablet.value ? 18.sp : 16.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: Color(0xff000000),
                                                      textAlign: TextAlign.justify,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    SvgPicture.asset(
                                                      SvgImages.creditCardSvg,
                                                      fit: BoxFit.none,
                                                      color: AppColor.black,
                                                    ),
                                                    SizedBox(width: 10.w),
                                                    ReusableText(
                                                      text: 'Apply credit available',
                                                      fontSize: tablet.value ? 18.sp : 16.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: Color(0xff000000),
                                                      textAlign: TextAlign.justify,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(),
                                                Row(
                                                  children: [
                                                    ReusableText(
                                                      text: 'Public Review ',
                                                      color: Color(0xFF000000),
                                                      fontSize: tablet.value ? 19.sp : 17.sp,
                                                      fontWeight: FontWeight.w700,
                                                      fontFamily: AppFont.poppins,
                                                    ),
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    ReusableRating(
                                                      starCount: 5,
                                                      rating: 3,
                                                    ),
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    ReusableText(
                                                      text: '(200 Review)',
                                                      color: Color(0xFF252836),
                                                      fontSize: tablet.value ? 18.sp : 16.sp,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  child: Column(
                                    children: [
                                      Container(
                                        child: ReusableSearchBox(
                                          searchBoxHeight: tablet.value ? 58.h : 52.h,
                                          textController: searchController,
                                          searchHint: 'Search',
                                          onSearchTap: (query) {
                                            if (query.isEmpty) {
                                              filteredStore.value.clear();
                                              filteredStore.notifyListeners();
                                            } else {
                                              if (store.value.fabImages != null && store.value.fabImages!.isNotEmpty) {
                                                filteredStore.value = List.from(store.value.fabImages!.where(
                                                    (element) =>
                                                        element.fabName!.toLowerCase().contains(query.toLowerCase()) ||
                                                        element.fabDashNumber!
                                                            .toLowerCase()
                                                            .contains(query.toLowerCase()) ||
                                                        (element.fabricCategory != null &&
                                                            element.fabricCategory!.isNotEmpty &&
                                                            element.fabricCategory!.first
                                                                .toLowerCase()
                                                                .contains(query.toLowerCase()))));
                                                filteredStore.notifyListeners();
                                              }
                                            }
                                          },
                                          onSearchQuery: (query) {
                                            if (query.isEmpty) {
                                              filteredStore.value.clear();
                                              filteredStore.notifyListeners();
                                            } else {
                                              if (store.value.fabImages != null && store.value.fabImages!.isNotEmpty) {
                                                filteredStore.value = List.from(store.value.fabImages!.where(
                                                    (element) =>
                                                        element.fabName!.toLowerCase().contains(query.toLowerCase()) ||
                                                        element.fabDashNumber!
                                                            .toLowerCase()
                                                            .contains(query.toLowerCase()) ||
                                                        (element.fabricCategory != null &&
                                                            element.fabricCategory!.isNotEmpty &&
                                                            element.fabricCategory!.first
                                                                .toLowerCase()
                                                                .contains(query.toLowerCase()))));
                                                filteredStore.notifyListeners();
                                              }
                                            }
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: 'Products for you',
                                            fontSize: tablet.value ? 18.sp : 16.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff0E0E0E),
                                            textAlign: TextAlign.justify,
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10),
                                            topRight: Radius.circular(10),
                                          ),
                                        ),
                                        child: (store.value.fabImages?.isEmpty ?? false)
                                            ? ReusableText(text: 'No Product on Store')
                                            : (store.value.fabImages?.isEmpty ?? false)
                                                ? Center(
                                                    child: ReusableCircularProgress.circularProgressIndicator(),
                                                  )
                                                : searchController.text.trim().isNotEmpty && filteredStore.value.isEmpty
                                                    ? Center(child: ReusableText(text: 'No Product Found'))
                                                    : GridView.builder(
                                                        itemCount: searchController.text.trim().isEmpty
                                                            ? store.value.fabImages?.length ?? 0
                                                            : filteredStore.value.length,
                                                        shrinkWrap: true,
                                                        padding: EdgeInsets.zero,
                                                        addRepaintBoundaries: true,
                                                        physics: ClampingScrollPhysics(),
                                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                                          crossAxisCount: 3,
                                                          crossAxisSpacing: 5.h,
                                                          mainAxisSpacing: 0,
                                                          mainAxisExtent: tablet.value ? 200.h : 100.h,
                                                        ),
                                                        itemBuilder: (context, gridIndex) {
                                                          StoreFabImages item = searchController.text.trim().isEmpty
                                                              ? store.value.fabImages?.reversed.toList()[gridIndex] ??
                                                                  StoreFabImages()
                                                              : filteredStore.value[gridIndex];
                                                          return InkWell(
                                                            onTap: () {
                                                              print(gridIndex);
                                                              GoRouter.maybeOf(context)!.push(
                                                                '${AppRouteName.shopProductRoute}?dashNumber=${item.fabDashNumber}&storeNumber=${store.value.storeNumber}&id=${item.id}',
                                                              );
                                                            },
                                                            child: Stack(
                                                              alignment: Alignment.topLeft,
                                                              children: [
                                                                Container(
                                                                  height: tablet.value ? 200.h : 100.h,
                                                                  width: tablet.value ? 200.w : 100.w,
                                                                  margin: EdgeInsets.symmetric(
                                                                      horizontal: 8.w, vertical: 8.h),
                                                                  decoration: BoxDecoration(
                                                                      borderRadius: BorderRadius.circular(9),
                                                                      color: Colors.white,
                                                                      boxShadow: [
                                                                        BoxShadow(
                                                                          color: Color(0x9b9b9b).withValues(alpha: 1),
                                                                          offset: Offset(-2, 2),
                                                                          blurRadius: 6,
                                                                          spreadRadius: 0,
                                                                        )
                                                                      ]),
                                                                  child: ReusableImage(
                                                                    borderRadius: BorderRadius.circular(9),
                                                                    height: tablet.value ? 200.h : 100.h,
                                                                    width: tablet.value ? 200.w : 100.w,
                                                                    imageUrl: item.fabImage,
                                                                    boxFit: BoxFit.fill,
                                                                  ),
                                                                ),
                                                                item.fabricDiscount != null &&
                                                                        (item.fabricDiscount ?? 0) > 0
                                                                    ? Positioned(
                                                                        top: 8.h,
                                                                        left: 8.3.w,
                                                                        child: Container(
                                                                          decoration: BoxDecoration(
                                                                            color: Color(0xFF252836),
                                                                            borderRadius: BorderRadius.only(
                                                                              topLeft: Radius.circular(10),
                                                                              bottomRight: Radius.circular(10),
                                                                            ),
                                                                          ),
                                                                          child: Padding(
                                                                            padding: const EdgeInsets.all(4.0),
                                                                            child: ReusableText(
                                                                              text:
                                                                                  '${item.fabricDiscount?.toStringAsFixed(0)}% Off',
                                                                              color: AppColor.white,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      )
                                                                    : SizedBox.shrink(),
                                                              ],
                                                            ),
                                                          );
                                                        }),
                                      ),
                                      SizedBox(
                                        height: 30.h,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  // Dashed Line CustomDraw Path

  Path createDashedPath(Path originalPath, {required double gapLength, required double dashLength}) {
    final Path dashedPath = Path();
    for (final PathMetric metric in originalPath.computeMetrics()) {
      double start = 0.0;
      while (start < metric.length) {
        final double end = start + dashLength;
        dashedPath.addPath(metric.extractPath(start, end), Offset.zero);
        start += gapLength + dashLength;
      }
    }
    return dashedPath;
  }

  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width, 0);
    path_0.lineTo(0, 0);
    path_0.lineTo(0, size.height * 0.2293814);
    path_0.lineTo(size.width * 0.00004094897, size.height * 0.2293814);
    path_0.lineTo(size.width * 0.00004094897, size.height * 0.2368070);
    path_0.cubicTo(size.width * 0.00003664179, size.height * 0.2745490, size.width * 0.00003161718,
        size.height * 0.3122912, size.width * 0.00002659231, size.height * 0.3500335);
    path_0.cubicTo(size.width * 0.000001465769, size.height * 0.5387680, size.width * -0.00002366246,
        size.height * 0.7275155, size.width * 0.00004094897, size.height * 0.9162448);
    path_0.cubicTo(size.width * 0.00006679308, size.height * 0.9709304, size.width * 0.04547487, size.height * 1.005709,
        size.width * 0.09845513, size.height * 0.9943763);
    path_0.lineTo(size.width * 0.1000969, size.height * 0.9940258);
    path_0.cubicTo(size.width * 0.1698464, size.height * 0.9790670, size.width * 0.2396487, size.height * 0.9640954,
        size.width * 0.3097564, size.height * 0.9509175);
    path_0.cubicTo(size.width * 0.3149769, size.height * 0.9499304, size.width * 0.3190077, size.height * 0.9457191,
        size.width * 0.3198103, size.height * 0.9404175);
    path_0.cubicTo(size.width * 0.3329385, size.height * 0.8544356, size.width * 0.4091795, size.height * 0.7884407,
        size.width * 0.5012872, size.height * 0.7884407);
    path_0.cubicTo(size.width * 0.5931615, size.height * 0.7884407, size.width * 0.6692744, size.height * 0.8540696,
        size.width * 0.6826615, size.height * 0.9397423);
    path_0.cubicTo(size.width * 0.6835128, size.height * 0.9450954, size.width * 0.6876231, size.height * 0.9493325,
        size.width * 0.6929718, size.height * 0.9502423);
    path_0.cubicTo(size.width * 0.7622333, size.height * 0.9619381, size.width * 0.8309026, size.height * 0.9769613,
        size.width * 0.8992590, size.height * 0.9937268);
    path_0.cubicTo(size.width * 0.9547205, size.height * 1.007320, size.width * 0.9999487, size.height * 0.9721804,
        size.width * 0.9999744, size.height * 0.9151005);
    path_0.cubicTo(
        size.width, size.height * 0.6894871, size.width, size.height * 0.4638479, size.width, size.height * 0.2382366);
    path_0.lineTo(size.width, size.height * 0.2293814);
    path_0.lineTo(size.width, size.height * 0.2242528);
    path_0.lineTo(size.width, size.height * 0.2242268);
    path_0.lineTo(size.width, 0);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Color(0xffF4EFEC).withValues(alpha: 1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.8666667, size.height * 0.9858247);
    path_1.cubicTo(size.width * 0.8666667, size.height * 0.9858247, size.width * 0.9269231, size.height * 1.007639,
        size.width * 0.9666667, size.height * 0.9819588);
    path_1.cubicTo(size.width * 1.002564, size.height * 0.9587629, size.width, size.height * 0.9072165, size.width,
        size.height * 0.9072165);

    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.01025641;
    paint_1_stroke.color = Color(0xffE91D74).withValues(alpha: 1.0);
    paint_1_stroke.strokeCap = StrokeCap.round;
    canvas.drawPath(createDashedPath(path_1, gapLength: 6.0, dashLength: 2.0), paint_1_stroke);

    Path path_2 = Path();
    path_2.moveTo(size.width * 0.1359374, size.height * 0.9858247);
    path_2.cubicTo(size.width * 0.1359374, size.height * 0.9858247, size.width * 0.07568103, size.height * 1.007639,
        size.width * 0.03593744, size.height * 0.9819588);
    path_2.cubicTo(size.width * 0.00004006410, size.height * 0.9587629, size.width * 0.002604154,
        size.height * 0.9072165, size.width * 0.002604154, size.height * 0.9072165);

    Paint paint_2_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.01025641;
    paint_2_stroke.color = Color(0xffE91D74).withValues(alpha: 1.0);
    paint_2_stroke.strokeCap = StrokeCap.round;

    canvas.drawPath(createDashedPath(path_2, gapLength: 6.0, dashLength: 2.0), paint_2_stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
