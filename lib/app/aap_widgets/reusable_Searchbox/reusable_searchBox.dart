import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusableSearchBox extends HookWidget {
  ReusableSearchBox({
    Key? key,
    required this.searchHint,
    this.searchBoxHeight,
    this.borderRadius,
    this.onSearchTap,
    this.onSearchQuery,
    this.onCameraTap,
    this.onScannerTap,
    this.onFilterTap,
    this.textColor,
    this.borderColor,
    this.suffixIcon,
    this.searchHintStyle,
    this.textController,
    this.isCamera = false,
    this.isScanner = false,
    this.isFilter = false,
    this.isLoading = false,
    this.isSearch = true,
    this.isFilterApplied = false,
    this.borderWidth,
    this.focusNode,
    this.filterIcon,
    this.cameraIcon,
    this.searchIcon,
  })  : assert(
          !isFilter || onFilterTap != null,
          'onFilterTap callback must be provided when isFilter is true',
        ),
        assert(
          !isCamera || onCameraTap != null,
          'onCameraTap callback must be provided when isCamera is true',
        ),
        assert(
          !isScanner || onScannerTap != null,
          'onScannerTap callback must be provided when isScanner is true',
        ),
        super(key: key);

  final String searchHint;
  final double? searchBoxHeight;
  final double? borderRadius;
  final ValueChanged<String>? onSearchTap;
  final ValueChanged<String>? onSearchQuery;
  final VoidCallback? onCameraTap;
  final VoidCallback? onScannerTap;
  final VoidCallback? onFilterTap;
  final Color? textColor;
  final Color? borderColor;
  final Widget? suffixIcon;
  final TextStyle? searchHintStyle;
  final TextEditingController? textController;
  final bool isCamera;
  final bool isScanner;
  final bool isFilter;
  final bool isLoading;
  final double? borderWidth;
  final FocusNode? focusNode;
  final bool isSearch;
  final bool isFilterApplied;
  final IconData? filterIcon;
  final IconData? cameraIcon;
  final IconData? searchIcon;

  @override
  Widget build(BuildContext context) {
    final _controller = textController ?? useTextEditingController();
    final _focusNode = useFocusNode();
    final _debounce = useMemoized(() => Debounced(milliseconds: 500));
    final tablet = useListenable(isTablet);

    return ReusableTextField(
      focusNode: focusNode ?? _focusNode,
      textFormFiledHeight: searchBoxHeight ?? 52.h,
      controller: _controller,
      cursorColor: AppColor.pinkButton,
      textAlignVertical: TextAlignVertical.center,
      focusedBorderColor: borderColor ?? const Color(0xff8C8C8C),
      enableBorderColor: borderColor ?? const Color(0xff8C8C8C),
      disabledBorderColor: borderColor ?? const Color(0xff8C8C8C),
      borderWidth: borderWidth,
      onFieldSubmitted: (query) {
        if (onSearchQuery != null) {
          onSearchQuery!(query);
        } else if (onSearchTap != null) {
          onSearchTap!(query);
        }
      },
      textInputAction: TextInputAction.search,
      textStyle: TextStyle(
        fontSize: tablet.value ? 18.sp : 14.sp,
        color: textColor ?? Colors.black,
        fontFamily: AppFont.poppins,
        fontWeight: FontWeight.w400,
      ),
      hintText: searchHint,
      hintStyle: searchHintStyle ??
          TextStyle(
            fontFamily: AppFont.poppins,
            color: const Color(0xff8C8C8C),
            fontWeight: FontWeight.w400,
            fontSize: tablet.value ? 18.sp : 14.sp,
          ),
      onChanged: (value) {
        _debounce.run(() {
          if (onSearchQuery != null) {
            onSearchQuery!(value);
          }
        });
      },
      boderRadius: borderRadius ?? 15.r,
      suffixIcon: _buildSuffixIcons(_controller, tablet.value),
    );
  }

  Widget _buildSuffixIcons(TextEditingController controller, bool isisTablet) {
    if (isLoading) {
      return SizedBox(
        width: 60.w,
        child: Center(
          child: ReusableCircularProgress.circularProgressIndicator(),
        ),
      );
    }

    if (suffixIcon != null) {
      return suffixIcon!;
    }

    final iconList = <Widget>[
      if (isSearch) _buildSearchButton(controller, isisTablet),
      if (isCamera) ...[
        SizedBox(width: 12.w),
        _buildCameraButton(isisTablet),
      ],
      if (isFilter) ...[
        SizedBox(width: 12.w),
        _buildFilterButton(isisTablet, isFilterApplied: isFilterApplied),
      ],
      if (isScanner) ...[
        SizedBox(width: 12.w),
        _buildScannerButton(isisTablet),
      ],
      SizedBox(width: 12.w),
    ];

    return SizedBox(
      width: _calculateSuffixWidth(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: iconList,
      ),
    );
  }

  double _calculateSuffixWidth() {
    if (isScanner && !isCamera) return 120.w;
    if (isScanner && isCamera) return 150.w;
    if (isCamera && isFilter) return 120.w;
    if (isCamera && !isFilter) return 80.w;
    if (isFilter) return 80.w;
    return 60.w;
  }

  Widget _buildSearchButton(TextEditingController controller, bool isTablet) {
    return ShrinkButton(
      onPressed: () {
        final query = controller.text;
        if (onSearchTap != null) {
          onSearchTap!(query);
        }
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SizedBox(
        width: isTablet ? 32.w : 24.w,
        height: isTablet ? 32.w : 24.w,
        child: Icon(
          searchIcon ?? Icons.search,
          color: AppColor.pinkButton,
          size: isTablet ? 32.sp : 24.sp,
        ),
      ),
    );
  }

  Widget _buildCameraButton(bool isTablet) {
    return ShrinkButton(
      onPressed: () {
        onCameraTap!();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SizedBox(
        width: isTablet ? 32.w : 24.w,
        height: isTablet ? 32.w : 24.w,
        child: Icon(
          cameraIcon ?? Icons.camera_alt,
          color: AppColor.pinkButton,
          size: isTablet ? 32.sp : 24.sp,
        ),
      ),
    );
  }

  Widget _buildFilterButton(bool isTablet, {bool isFilterApplied = false}) {
    return ShrinkButton(
      onPressed: () {
        onFilterTap!();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SizedBox(
        width: isTablet ? 32.w : 24.w,
        height: isTablet ? 32.w : 24.w,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Transform.rotate(
              angle: 1.55,
              child: Icon(
                filterIcon ?? Feather.sliders,
                color: AppColor.pinkButton,
                size: isTablet ? 30.sp : 22.sp,
              ),
            ),
            if (isFilterApplied)
              Positioned(
                  top: -5.h,
                  left: -5.w,
                  child: CircleAvatar(
                    radius: 3.r,
                    backgroundColor: AppColor.pinkButton,
                  ))
          ],
        ),
      ),
    );
  }

  Widget _buildScannerButton(bool isTablet) {
    return ShrinkButton(
      onPressed: () {
        onScannerTap!();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SizedBox(
        width: isTablet ? 32.w : 24.w,
        height: isTablet ? 32.w : 24.w,
        child: Icon(
          Icons.qr_code_scanner,
          color: AppColor.pinkButton,
          size: isTablet ? 32.sp : 24.sp,
        ),
      ),
    );
  }
}
