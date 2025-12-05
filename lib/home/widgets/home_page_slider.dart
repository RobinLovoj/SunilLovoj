import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/home/model/home_discount.dart';
import 'package:lovoj/home/model/home_page_discount_banner.dart';
import 'package:lovoj/home/state/home_page_state.dart';
import 'package:lovoj/home/widgets/custom_carosel.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class HomePageSlider extends HookWidget {
  const HomePageSlider({Key? key}) : super(key: key);

  // Moved colors to class level to prevent rebuild
  static const List<Color> bannerColors = [
    Color(0xffF7DD9B),
    Color(0xff8C8C8C),
    Color(0xffFFFFFF),
  ];
  static const List<Color> headingColors = [
    Color(0xff000000),
    Color(0xffFFFFFF),
    Color(0xff000000),
  ];
  static const List<Color> discountColors = [
    Color(0xff000000),
    Color(0xffFFFFFF),
    Color(0xffC80404),
  ];
  static const List<Color> couponColors = [
    Color(0xff009F10),
    Color(0xff000000),
  ];

  @override
  Widget build(BuildContext context) {
    final homeBloc = useMemoized(() => sl<HomeBloc>());
    final globalDataCubit = context.read<GlobalDataCubit>();
    final _banners = useState<HomePageDiscountBannerModel?>(null);
    final _apiStatus = useState<ApiStatusEnum>(ApiStatusEnum.loading);
    final tablet = useListenable(isTablet);

    // Initialize and fetch banners
    useEffect(() {
      final isAdmin = globalDataCubit.loginModel?.user?.role?.trim().toLowerCase() == 'admin' ||
          globalDataCubit.loginModel?.worker?.role?.trim().toLowerCase() == 'admin';
      homeBloc.add(HomeBannerGetEvent(isAdmin: isAdmin));

      return null;
    }, []);

    return BlocConsumer<HomeBloc, HomePageDefaultState>(
      bloc: homeBloc,
      listener: (context, state) {
        if (state is HomeBannerState) {
          _apiStatus.value = state.apiStatusEnum ?? ApiStatusEnum.initial;
          if (state.apiStatusEnum == ApiStatusEnum.success) {
            _banners.value = state.homePageDiscountBannerModel;
          }
        }
      },
      builder: (context, state) {
        if (_apiStatus.value == ApiStatusEnum.loading) {
          return const HomeBannerSkeleton();
        }

        if (_apiStatus.value != ApiStatusEnum.success || (_banners.value?.homeDiscount?.isEmpty ?? true)) {
          return SizedBox(height: 160.w);
        }

        final bannerItems = _banners.value!.homeDiscount!
            .asMap()
            .entries
            .map((entry) => _BannerItem(
                  banner: entry.value,
                  isTablet: tablet.value,
                  colors: {
                    'banner': bannerColors[entry.key % bannerColors.length],
                    'heading': headingColors[entry.key % headingColors.length],
                    'discount': discountColors[entry.key % discountColors.length],
                    'coupon': couponColors[entry.key % couponColors.length],
                  },
                ))
            .toList();

        return CustomCarousel(
          items: bannerItems,
          height: tablet.value ? 230.h : 180.h,
          autoPlay: true,
          infiniteScroll: true,
          showPartialNextItem: false,
          itemSpacing: 12.w,
        );
      },
    );
  }
}

class _BannerItem extends StatelessWidget {
  final HomeDiscount banner;
  final Map<String, Color> colors;
  final bool isTablet;

  const _BannerItem({
    required this.banner,
    required this.colors,
    required this.isTablet,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final descriptionWords = banner.fabAddDescription?.split(' ') ?? [];
    final firstHalfDescription = descriptionWords.take(2).join(' ');
    final secondHalfDescription = descriptionWords.skip(2).join(' ');

    return Card(
      color: colors['banner'],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.circular(23.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isTablet ? 16.w : 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  ReusableText(
                    text: banner.fabAddName ?? '',
                    fontSize: isTablet ? 20.sp : 16.sp,
                    maxLines: 3,
                    fontWeight: FontWeight.w700,
                    color: colors['heading'],
                  ),
                  SizedBox(height: 10.h),
                  ReusableText(
                    text: firstHalfDescription,
                    color: colors['discount'],
                    fontSize: isTablet ? 24.sp : 20.sp,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.start,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: secondHalfDescription,
                    color: colors['discount'],
                    fontSize: isTablet ? 18.sp : 14.sp,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.start,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: 'With code:${banner.fabAddCode?.toUpperCase()}',
                    color: colors['coupon'],
                    fontSize: isTablet ? 14.sp : 10.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(height: 10.h),
                  ReusableButton(
                    onPressed: () {
                      context.push(
                        '${AppRouteName.visitStoreRouteName}?id=${banner.storeNumber}',
                      );
                    },
                    isBoxDecoration: false,
                    buttonBackgroundColor: AppColor.black,
                    borderSideColor: Colors.transparent,
                    text: 'Get Now',
                    width: isTablet ? 84.w : 70.w,
                    hight: isTablet ? 39.w : 25.w,
                    fontSize: isTablet ? 14.sp : 12.sp,
                    borderRadius: 8.r,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 30.h),
              child: InkWell(
                onTap: () {
                  context.push(
                    '${AppRouteName.visitStoreRouteName}?id=${banner.storeNumber}',
                  );
                },
                child: ReusableImage(
                  height: isTablet ? 100.w : 85.w,
                  width: isTablet ? 156.w : 142.w,
                  boxFit: BoxFit.cover,
                  imageUrl: banner.fabAddImage,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
