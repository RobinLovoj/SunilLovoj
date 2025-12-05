import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/product/style_without_fabric_widget.dart';
import 'dart:math' as math;
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ProductStyleListWidget extends HookWidget {
  final bool isStyle;
  final bool isSearchListEmpty;
  final bool isProductTextEmpty;
  final ExpansibleController tileController;
  final Function(bool)? onExpansionChanged;
  final AnimationController animationController;
  final OrderProduct currentItem;
  final Function(OrderProductStyle item) onStyleTap;
  final Function(OrderProductStyle style) onStyleRemove;
  ProductStyleListWidget({
    required this.isStyle,
    required this.isSearchListEmpty,
    required this.isProductTextEmpty,
    required this.tileController,
    this.onExpansionChanged,
    required this.animationController,
    required this.currentItem,
    required this.onStyleTap,
    required this.onStyleRemove,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    var visitedStyle = useState<List<String>>([]);

    void bottomSheet(QuickOrderBloc blc, {String title = '', String? selectedStyle}) {
      showModalBottomSheet(
        context: context,
        useSafeArea: true,
        useRootNavigator: true,
        backgroundColor: Colors.white,
        enableDrag: true,
        showDragHandle: true,
        barrierColor: Colors.black.withAlpha(80),
        isDismissible: true,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
          ),
        ),
        isScrollControlled: true,
        builder: (context) {
          return HookBuilder(builder: (context) {
            var _list = useState<List<OrderProductStyle>>([]);
            useEffect(() {
              Future.microtask(() {
                blc.add(QuickOrderSubProductSearchEvent(
                  storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId,
                  query: title,
                  category: currentItem.category,
                  gender: currentItem.gender,
                ));
              });
              return null;
            }, []);
            return BlocConsumer<QuickOrderBloc, QuickOrderState>(
              bloc: blc,
              listener: (context, state) {
                if (state is QuickOrderSubProductSearchState && state.subProducts.data != null) {
                  _list.value.clear();
                  final _i = state.subProducts.data!.indexWhere((e) =>
                      e.gender != null &&
                      ((e.gender!.categories?.length ?? 0) > 0) &&
                      e.gender!.categories!.first.name == currentItem.category);
                  if (_i != -1 &&
                      ((state.subProducts.data![_i].gender!.categories![0].subcategories?.length ?? 0) > 0)) {
                    final Datum data = state.subProducts.data![_i];

                    for (Style stl in data.gender!.categories!.first.subcategories!.first.styles ?? []) {
                      _list.value.add(OrderProductStyle(
                        styleCategory: data.gender!.categories!.first.subcategories!.first.name,
                        styleImage: stl.styleImage,
                        styleName: stl.catStyleName,
                        styleNumber: stl.catStyleNumber,
                      ));
                      _list.notifyListeners();
                    }
                  } else {
                    debugPrint("Product Not Found ${currentItem.category}");
                  }
                } else {
                  _list.value.clear();
                  _list.notifyListeners();
                }
              },
              builder: (context, state) {
                return Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                      bottomLeft: Radius.zero,
                      bottomRight: Radius.zero,
                    ),
                  ),
                  height: _list.value.length > 6 ? 500.h : 400.h,
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    bottom: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Flexible(
                              child: ReusableText(
                                text: title,
                                fontFamily: AppFont.poppins,
                                fontSize: tablet.value ? 26.sp : 20.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            ReusableCloseIcon(
                              onTap: () {
                                context.pop();
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Expanded(
                        child: GridView.builder(
                          itemCount: _list.value.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: tablet.value ? 4 : 3,
                            crossAxisSpacing: 16.w,
                            mainAxisSpacing: 16.h,
                            childAspectRatio: tablet.value ? 0.85 : 0.85,
                          ),
                          itemBuilder: (context, index) {
                            final item = _list.value[index];
                            final isSelected = selectedStyle == item.styleName;

                            return GestureDetector(
                              onTap: () => onStyleTap(item),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16.r),
                                      border: Border.all(
                                        width: isSelected ? 2.w : 1.w,
                                        color: isSelected ? AppColor.pinkButton : Colors.grey.withValues(alpha: 0.2),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.all(6.w),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12.r),
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(12.r),
                                              child: Container(
                                                width: double.infinity,
                                                height: double.infinity,
                                                child: ReusableImage(
                                                  imageUrl: item.styleImage ?? '',
                                                  reusableImageType: ReusableImageType.Network,
                                                  borderRadius: BorderRadius.circular(12.r),
                                                  boxFit: BoxFit.contain,
                                                  gaplessPlayback: true,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 12.w,
                                              vertical: 8.h,
                                            ),
                                            child: Center(
                                              child: ReusableText(
                                                text: item.styleName ?? '',
                                                maxLines: 2,
                                                textAlign: TextAlign.center,
                                                fontFamily: AppFont.poppins,
                                                fontSize: tablet.value ? 16.sp : 13.sp,
                                                fontWeight: FontWeight.w500,
                                                color: isSelected ? AppColor.pinkButton : Colors.black87,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (isSelected)
                                    Positioned(
                                      top: -5.h,
                                      right: -5.w,
                                      child: ReusableSvg(
                                        imageName: SvgImages.checked_radio,
                                        width: 24.w,
                                        height: 24.w,
                                        color: Colors.green,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          });
        },
      );
    }

    return AnimatedContainer(
      duration: Duration(microseconds: 1000),
      height: isStyle && isSearchListEmpty && isProductTextEmpty
          ? ((currentItem.orderProductStyles!.length * (tablet.value ? 90.h : 84.h)) + 48.h)
          : 0.h,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          controller: tileController,
          onExpansionChanged: onExpansionChanged,
          title: ReusableText(
            text: "Style Preview",
            fontSize: tablet.value ? 24.sp : 18.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          ),
          trailing: AnimatedBuilder(
            animation: animationController,
            builder: (context, child) => Transform.rotate(
              angle: animationController.value * 1.6,
              child: Icon(
                Icons.arrow_forward_ios,
                color: AppColor.pinkButton,
                size: tablet.value ? 24.sp : 18.sp,
              ),
            ),
          ),
          children: currentItem.orderProductStyles!.isNotEmpty
              ? currentItem.orderProductStyles!.map(
                  (e) {
                    return HookBuilder(builder: (context) {
                      final vsync = useSingleTickerProvider();
                      final neonController = useAnimationController(vsync: vsync, duration: Duration(seconds: 3))
                        ..repeat();
                      return AnimatedBuilder(
                        animation: neonController,
                        builder: (context, child) {
                          return Container(
                            margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                            child: CustomPaint(
                              painter: NeonPainter(
                                  rotationValue: neonController.value,
                                  color: visitedStyle.value.contains(e.styleCategory)
                                      ? Colors.green
                                      : AppColor.pinkButton),
                              child: GestureDetector(
                                onTap: () async {
                                  QuickOrderBloc blc = sl<QuickOrderBloc>();
                                  bottomSheet(blc, title: e.styleCategory ?? '', selectedStyle: e.styleName);
                                  if (visitedStyle.value.contains(e.styleCategory) == false) {
                                    visitedStyle.value.add(e.styleCategory ?? '');
                                  }
                                },
                                child: ProductStyleWidget(
                                  title: e.styleCategory ?? "??",
                                  type: e.styleName ?? "??",
                                  image: e.styleImage ?? "??",
                                  hideClose: false,
                                  onRemove: () {
                                    ReusableDailog(
                                        context: context,
                                        alertTitle: ReusableText(
                                          text: "Confirm Delete",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                        ),
                                        alertContent: ReusableText(
                                          text: "Are you sure you want to remove this style",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: AppFont.poppins,
                                          maxLines: 4,
                                        ),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                                        alertActions: [
                                          ReusableButton(
                                            width: 120.w,
                                            hight: 45.h,
                                            onPressed: () => onStyleRemove(e),
                                            text: "Yes",
                                          ),
                                          ReusableButton(
                                            width: 120.w,
                                            hight: 45.w,
                                            buttonBackgroundColor: Colors.white,
                                            borderSideColor: AppColor.pinkButton,
                                            textColor: AppColor.pinkButton,
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            text: "No",
                                          )
                                        ]).alert();
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    });
                  },
                ).toList()
              : [SizedBox()],
        ),
      ),
    );
  }
}

class NeonPainter extends CustomPainter {
  final double rotationValue;
  final Color? color;

  NeonPainter({required this.rotationValue, this.color});

  @override
  void paint(Canvas canvas, Size size) {
    Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);

    Gradient gradient = SweepGradient(
      colors: [
        Color(0xffe8e6ea),
        Color(0xffe8e6ea),
        (color ?? AppColor.pinkButton).withValues(alpha: 0.5),
        color ?? AppColor.pinkButton,
        (color ?? AppColor.pinkButton).withValues(alpha: 0.5),
        Color(0xffe8e6ea),
      ],
      stops: [
        0.0,
        0.2,
        0.4,
        0.6,
        0.8,
        1.0,
      ],
      transform: GradientRotation(rotationValue * 2 * math.pi),
    );

    Paint paint = Paint()..shader = gradient.createShader(rect);
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 2.5.w;

    RRect rRect = RRect.fromRectAndRadius(rect, Radius.circular(16.r));
    canvas.drawRRect(rRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
