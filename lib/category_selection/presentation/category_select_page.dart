import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/category_selection/widget/show_data_alert.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class CategorySelectPage extends HookWidget {
  CategorySelectPage({super.key});

  static const _catImages = [
    'assets/images/designer_cat.png',
    'assets/images/fabric_cat.png',
    'assets/images/factory_cat.png',
    'assets/images/accessories_cat.png',
    'assets/images/stylist_cat.png',
  ];

  static const _titles = [
    'Designer',
    'Fabric',
    'Factory',
    'Accessories',
    'Stylist',
  ];

  static const _subtitles = [
    'Tailor | Boutique | Designer | Alteration',
    'Manufacturer | Wholesaler | Retailer',
    'Bespoke | Readymade',
    'Manufacturer | Wholesaler | Retailer',
    'Full time | Freelancer',
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState<int>(-1);
    final tablet = useListenable(isTablet);

    var _getImageListForCategory = useCallback((String title) {
      switch (title.toLowerCase()) {
        case 'designer':
          return designerImageList;
        case 'fabric':
          return fabricImageList;
        case 'factory':
          return factoryImageList;
        default:
          return accessoriesImageList;
      }
    }, []);

    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: tablet.value ? 26.w : 16.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: tablet.value ? 52.h : 18.h),
              Image.asset('assets/images/logo.png', height: tablet.value ? 60.h : 40.h),
              SizedBox(height: tablet.value ? 36.h : 20.h),
              ReusableText(
                text: "Connect with Designers,\nManufacturers, and Suppliers\nWorldwide.",
                textAlign: TextAlign.center,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
              SizedBox(height: tablet.value ? 26.h : 24.h),
              ...List.generate(_titles.length, (index) {
                return HookBuilder(builder: (context) {
                  var currentIndex = useState<int>(0);
                  return _CategoryItemCard(
                    title: _titles[index],
                    subtitle: _subtitles[index],
                    imagePath: _catImages[index],
                    isSelected: selectedIndex.value == index,
                    onTap: () async {
                      selectedIndex.value = index;
                      ShowDataAlert.showDataAlert(
                        context: context,
                        title: _titles[index],
                        imageList: _getImageListForCategory(_titles[index]),
                        subtexts: _subtitles[index],
                        index: currentIndex,
                        handleWhenClose: () {
                          selectedIndex.value = -1;
                        },
                      );
                    },
                    index: index,
                    isTablet: tablet.value,
                  );
                });
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryItemCard extends HookWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;
  final int index;
  final bool isTablet;

  const _CategoryItemCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
    required this.index,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final isLeftCurve = index % 2 != 0;

    final bgColor = useCallback(() {
      return isSelected ? Color(0xffF603D0).withValues(alpha: 0.3) : Colors.white;
    }, [isSelected]);

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        // clipBehavior: Clip.none,
        children: [
          Container(
            margin: EdgeInsets.only(
                left: isLeftCurve ? 10.w : 51.w,
                right: isLeftCurve ? 51.w : 10.w,
                top: 10.h,
                bottom: isTablet ? 24.h : 8.h),
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 24.w : 20.w,
              vertical: isTablet ? 18.h : 10.h,
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bgColor(),
              // border: Border.all(color: borderColor, width: 1.5),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(isLeftCurve ? 120.r : 16.r),
                topRight: Radius.circular(isLeftCurve ? 16.r : 120.r),
                bottomLeft: !isLeftCurve ? Radius.circular(36.r) : Radius.circular(16.r),
                bottomRight: isLeftCurve ? Radius.circular(36.r) : Radius.circular(16.r),
              ),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.grey.withValues(alpha: 0.08),
              //     blurRadius: 6,
              //     offset: const Offset(0, 3),
              //   ),
              // ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: isLeftCurve ? MainAxisAlignment.end : MainAxisAlignment.end,
              children: [
                if (!isLeftCurve) SizedBox(width: isTablet ? 38.w : 32.w),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: isTablet ? 38.w : 20.w,
                        ),
                        child: ReusableText(
                          text: title,
                          textAlign: TextAlign.start,
                          fontSize: isTablet ? 22.sp : 20.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: isTablet ? 6.h : 4.h),
                      SizedBox(
                        width: isTablet ? 520.w : 210.w,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: isTablet ? 38.w : 20.w,
                          ),
                          child: ReusableText(
                            text:
                                "${subtitle}${title == "Stylist" || title == "Factory" && isTablet == false ? "\n" : ""}",
                            textAlign: TextAlign.left,
                            fontSize: isTablet ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF2C2525),
                            fontFamily: AppFont.roboto,
                            maxLines: isTablet ? 1 : 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0.h,
            bottom: 2.h,
            left: isLeftCurve ? null : (isTablet ? -10.w : -20.w),
            right: isLeftCurve ? (isTablet ? -10.w : -20.w) : null,
            child: Container(
              height: 150.w,
              width: 150.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
