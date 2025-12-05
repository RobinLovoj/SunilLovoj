import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ProductSubStyleItem extends HookWidget {
  ProductSubStyleItem({
    required this.item,
    required this.onAddNew,
    required this.onCheck,
    required this.onStyleTap,
    this.onDelete,
    this.existingStyle,
  });

  final ProductSubcategory item;
  final VoidCallback onAddNew;
  final Function(List<ProductStyle> style) onCheck;
  final Function(int index) onStyleTap;
  final Function(int styleIndex)? onDelete;
  final List<ProductStyle>? existingStyle;

  @override
  Widget build(BuildContext context) {
    final _isExpanded = useState<bool>(false);
    final _ownStyle = useState<List<ProductStyle>>([]);
    final _isSelectAll = useState<bool>(false);
    final tablet = useListenable(isTablet);

    // Memoize expensive calculations
    final imageSizes = useMemoized(() => _getImageSizes(item.name), [item.name]);
    final styles = item.styles ?? [];
    final hasStyles = styles.isNotEmpty;

    // Initialize state only once
    useEffect(() {
      _ownStyle.value = existingStyle ?? [];
      _isSelectAll.value = hasStyles && _ownStyle.value.length >= styles.length;
      return null;
    }, [existingStyle, hasStyles, styles.length]);

    // Optimized checkbox change handler
    void _handleCheckboxChange(ProductStyle e, bool isChecked) {
      final newStyles = List<ProductStyle>.from(_ownStyle.value);
      final styleName = e.catStyleName?.trim().toLowerCase() ?? '';
      final index = newStyles.indexWhere((item) => (item.catStyleName?.trim().toLowerCase() ?? '') == styleName);

      if (isChecked && index == -1) {
        newStyles.add(ProductStyle.fromJson(e.toJson()));
        bool isNoDefault = newStyles.every((element) {
          return element.flag != true;
        });
        if (isNoDefault) {
          newStyles.first.flag = true;
        }
      } else if (!isChecked && index != -1) {
        newStyles.removeAt(index);
      }

      _ownStyle.value = newStyles;
      _isSelectAll.value = hasStyles && newStyles.length >= styles.length;
      onCheck(newStyles);
    }

    // Optimized select all handler
    void _handleSelectAll(bool? value) {
      final newValue = value ?? false;

      final List<ProductStyle> newStyles =
          newValue ? List<ProductStyle>.from(styles.map((e) => ProductStyle.fromJson(e.toJson()))) : [];
      bool isNoDefault = newStyles.every((element) {
        return element.flag != true;
      });
      if (newValue && isNoDefault) {
        newStyles.first.flag = true;
      }

      _ownStyle.value = newStyles;
      _isSelectAll.value = newValue;
      onCheck(newStyles);
    }

    return BlocConsumer<QuickOrderBloc, QuickOrderState>(
      listener: (context, state) {},
      builder: (context, state) => Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.w),
          color: Colors.white,
          border: Border.all(
            width: 1.w,
            color: const Color(0xffe8e6ea),
          ),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            onExpansionChanged: (value) => _isExpanded.value = value,
            tilePadding: EdgeInsets.zero,
            title: ReusableText(
              text: item.name,
              fontSize: tablet.value ? 18.sp : 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: AppFont.poppins,
              color: Colors.black,
            ),
            trailing: AnimatedRotation(
              turns: _isExpanded.value ? 0.25 : 0,
              duration: const Duration(milliseconds: 200),
              child: Icon(
                Icons.arrow_forward_ios,
                color: AppColor.pinkButton,
                size: 15.sp,
              ),
            ),
            children: [
              SizedBox(height: 10.h),
              Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Spacer(flex: 4),
                      Expanded(
                        flex: tablet.value ? 1 : 2,
                        child: Row(
                          children: [
                            ReusableText(
                              text: "Select All",
                              color: AppColor.pinkButton,
                              fontSize: tablet.value ? 14.sp : 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                            SizedBox(width: 5.w),
                            SizedBox(
                              width: tablet.value ? 20.w : 18.w,
                              height: tablet.value ? 20.h : 18.h,
                              child: Checkbox(
                                value: _isSelectAll.value,
                                activeColor: AppColor.pinkButton,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                                side: BorderSide(width: 1.w, color: AppColor.pinkButton),
                                onChanged: _handleSelectAll,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  if (!hasStyles)
                    Center(
                      child: ReusableText(
                          text: "No Style Variant Found",
                          fontSize: 14.sp,
                          fontFamily: AppFont.poppins,
                          color: Colors.black,
                          fontWeight: FontWeight.w400),
                    )
                  else
                    _StyleList(
                      styles: styles,
                      ownStyle: _ownStyle.value,
                      imageWidth: imageSizes.width,
                      imageHeight: imageSizes.height,
                      onStyleTap: onStyleTap,
                      onCheck: _handleCheckboxChange,
                      onDelete: onDelete,
                    ),
                ],
              ),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: ReusableButton(
                  isLoading: state is SubStylesLoadingState,
                  isBoxDecoration: false,
                  buttonBackgroundColor: Colors.white,
                  borderSideColor: AppColor.pinkButton,
                  textColor: AppColor.pinkButton,
                  elevation: const WidgetStatePropertyAll(0),
                  onPressed: onAddNew,
                  text: 'Add New Sub Style',
                ),
              ),
              SizedBox(height: 15.h),
            ],
          ),
        ),
      ),
    );
  }

  // Extracted image size calculation
  ({double width, double height}) _getImageSizes(String? styleName) {
    switch (styleName) {
      case 'Collar Styles':
        return (width: 80.w, height: 56.h);
      case 'Cuffs Styles':
        return (width: 62.w, height: 42.h);
      case 'Hemline':
        return (width: 80.w, height: 80.h);
      case 'Fit Preference':
        return (width: 110.w, height: 76.h);
      case 'Sleeves Styles':
        return (width: 46.w, height: 85.h);
      case 'Placket Styles':
        return (width: 80.w, height: 60.h);
      case 'Pockets':
        return (width: 80.w, height: 80.h);
      case 'Yoke Styles':
        return (width: 80.w, height: 65.h);
      case 'Back Styles':
        return (width: 95.w, height: 65.h);
      default:
        return (width: 80.w, height: 80.h);
    }
  }
}

// Extracted style list widget for better performance
class _StyleList extends StatelessWidget {
  const _StyleList({
    required this.styles,
    required this.ownStyle,
    required this.imageWidth,
    required this.imageHeight,
    required this.onStyleTap,
    required this.onCheck,
    this.onDelete,
  });

  final List<ProductStyle> styles;
  final List<ProductStyle> ownStyle;
  final double imageWidth;
  final double imageHeight;
  final Function(int index) onStyleTap;
  final Function(ProductStyle, bool) onCheck;
  final Function(int)? onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: styles.length,
      itemBuilder: (context, index) {
        final e = styles[index];
        final isChecked = ownStyle
            .any((o) => (o.catStyleName?.trim().toLowerCase() ?? '') == (e.catStyleName?.trim().toLowerCase() ?? ''));

        final matchingStyle = isChecked
            ? ownStyle.firstWhere(
                (o) => (o.catStyleName?.trim().toLowerCase() ?? '') == (e.catStyleName?.trim().toLowerCase() ?? ''))
            : null;

        final isDefault = e.flag == true || (matchingStyle?.flag == true);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (e.id?.toLowerCase() == 'new')
              ReusableSvg(
                imageName: SvgImages.delete,
                width: 24.w,
                height: 24.h,
                onTap: () => onDelete?.call(index),
              ),
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.only(bottom: 15.h),
              color: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: _StyleImage(
                      e: e,
                      isDefault: isDefault,
                      imageWidth: imageWidth,
                      imageHeight: imageHeight,
                      onTap: () => onStyleTap(index),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    flex: 6,
                    child: ReusableText(
                      text: e.catStyleName ?? '',
                      fontSize: 14.sp,
                      color: Colors.black,
                      maxLines: 2,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Checkbox(
                      value: isChecked,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.w)),
                      activeColor: AppColor.pinkButton,
                      side: BorderSide(width: 1.w, color: AppColor.pinkButton),
                      onChanged: (value) => onCheck(e, value ?? false),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// Extracted style image widget
class _StyleImage extends HookWidget {
  const _StyleImage({
    required this.e,
    required this.isDefault,
    required this.imageWidth,
    required this.imageHeight,
    required this.onTap,
  });

  final ProductStyle e;
  final bool isDefault;
  final double imageWidth;
  final double imageHeight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Stack(
      children: [
        Container(
          height: tablet.value ? 135.h : 85.h,
          width: tablet.value ? 135.w : 85.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.r),
            border: Border.all(
              width: 1.w,
              color: isDefault ? AppColor.pinkButton.withValues(alpha: 0.6) : const Color(0xffe8e6ea),
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: ReusableImage(
              imageUrl: e.styleImage,
              reusableImageType: ReusableImageType.Network,
              width: imageWidth,
              height: imageHeight,
              boxFit: BoxFit.contain,
              gaplessPlayback: true,
            ),
          ),
        ),
        Positioned(
          bottom: -5,
          left: 1,
          child: Container(
            padding: EdgeInsets.all(4.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColor.pinkButton),
            ),
            child: ReusableText(
              text: e.catStyleNumber?.toString() ?? '',
              fontSize: tablet.value ? 16.sp : 12.5.sp,
              color: AppColor.pinkButton,
              maxLines: 2,
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (isDefault)
          Positioned(
            top: 0,
            right: 0,
            child: ReusableSvg(
              imageName: SvgImages.done,
              width: tablet.value ? 20.w : 18.w,
              height: tablet.value ? 20.h : 18.h,
              fit: BoxFit.contain,
            ),
          ),
      ],
    );
  }
}
