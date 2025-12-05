import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/home/state/home_page_state.dart';
import 'package:lovoj/home/widgets/home_page_product_card.dart';
import 'package:lovoj/home/widgets/home_page_slider.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class NewHomePage extends HookWidget {
  const NewHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final socket = useMemoized(() => LovojSocket(), []);

    final searchController = useTextEditingController();
    final scrollController = useScrollController();

    final searchList = useState<List<StoreModel>>([]);
    final productList = useState<List<StoreModel>>([]);
    final isLoadingMore = useState<bool>(false);
    final isFetching = useState<bool>(false);
    final tablet = useListenable(isTablet);

    final socketStream = useStream(useMemoized(() => socket.listen('rollInfoChange'), [socket]));

    final currentSteps = useMemoized(() {
      final globalData = context.read<GlobalDataCubit>();
      if (globalData.loginModel?.user == null) return 0;

      final user = globalData.loginModel!.user!;
      int steps = 0;

      if (user.personalProfileStatus == true) steps++;
      if (user.businessProfileStatus == true) steps++;
      if (user.productStatus == true && user.measurmentStatus == true) steps++;
      if (user.fabricStatus == true) steps++;
      if (user.specialist.isNotEmpty) steps++;
      if (user.websitePermission == true) steps++;

      return steps;
    }, [context.watch<GlobalDataCubit>().loginModel]);

    final isAdmin = useMemoized(() {
      final globalData = context.read<GlobalDataCubit>();
      final loginModel = globalData.loginModel;

      if (loginModel?.user != null) {
        return loginModel!.user?.role?.trim().toLowerCase() == 'admin';
      } else if (loginModel?.worker != null) {
        return loginModel!.worker?.role?.trim().toLowerCase() == 'admin';
      }
      return false;
    }, [context.watch<GlobalDataCubit>().loginModel]);

    final fetchMoreData = useCallback(() {
      if (isFetching.value || isLoadingMore.value) return;

      isFetching.value = true;
      isLoadingMore.value = true;

      if (context.read<GlobalDataCubit>().loginModel == null) return;

      BlocProvider.of<HomeBloc>(context).add(
        HomePageLoadMoreEvent(
          userId: context.read<GlobalDataCubit>().userId,
          storeType: 'Fabric',
          page: context.read<HomeBloc>().currentPage + 1,
          isAdmin: isAdmin,
        ),
      );
    }, [isAdmin]);

    final refresh = useCallback(() async {
      if (isFetching.value) return;

      isFetching.value = true;
      searchController.clear();
      productList.value = [];
      if (context.read<GlobalDataCubit>().loginModel == null) return;
      BlocProvider.of<HomeBloc>(context).add(
        HomePageEvent(
          userId: context.read<GlobalDataCubit>().userId,
          isSearchEvent: false,
          storeType: 'Fabric',
          pagination: false,
          page: 1,
          isAdmin: isAdmin,
          isPullToRefresh: true,
        ),
      );
    }, [isAdmin]);

    final performSearch = useCallback((String value) {
      if (value.isEmpty) {
        searchList.value = [];
        return;
      }

      if (value.trim().isNotEmpty) {
        final regex = RegExp(r'^B\d+$', caseSensitive: false);

        if (regex.hasMatch(value.trim())) {
          BlocProvider.of<HomeBloc>(context).add(
            HomePageSearchEvent(
              storeType: 'Fabric',
              storeNumber: value.trim(),
            ),
          );
        } else {
          BlocProvider.of<HomeBloc>(context).add(
            HomePageSearchEvent(
              storeType: 'Fabric',
              name: value,
            ),
          );
        }
      }
    }, []);

    useEffect(() {
      if (context.read<GlobalDataCubit>().loginModel != null) {
        BlocProvider.of<HomeBloc>(context).add(
          HomePageEvent(
            userId: context.read<GlobalDataCubit>().userId,
            isSearchEvent: false,
            storeType: 'Fabric',
            pagination: false,
            page: 1,
            isAdmin: isAdmin,
            isPullToRefresh: true,
          ),
        );

        context.read<DrawerCubit>().isHome = true;

        if (!socket.isConnected()) {
          socket.connect();
        }
      }

      return () {
        if (socket.isConnected()) {
          socket.dispose();
        }
      };
    }, [isAdmin]);

    useEffect(() {
      if (socketStream.hasData) {
        debugPrint("Socket Stream --> ${socketStream.data}");
      }
      return null;
    }, [socketStream.data]);

    useEffect(() {
      void scrollListener() {
        final homeBloc = context.read<HomeBloc>();
        final shouldLoadMore = scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200;

        if (shouldLoadMore &&
            searchController.text.isEmpty &&
            !isFetching.value &&
            homeBloc.totalCount != homeBloc.to &&
            homeBloc.to < homeBloc.totalCount) {
          fetchMoreData();
        }
      }

      scrollController.addListener(scrollListener);

      return () {
        scrollController.removeListener(scrollListener);
      };
    }, [fetchMoreData]);

    return LiquidPullToRefresh(
      color: AppColor.pinkButton,
      onRefresh: refresh,
      child: BlocConsumer<HomeBloc, HomePageDefaultState>(
        listener: (context, state) {
          if (state is HomePageSearchState && state.apiStatusEnum == ApiStatusEnum.success) {
            if (state.searchStores?.isNotEmpty == true) {
              searchList.value = state.searchStores!;
            }
          }
          if (state is HomePageState && state.store != null) {
            searchList.value = [];

            if (!isLoadingMore.value) {
              productList.value = state.store!;
              isFetching.value = false;

              final validProducts = productList.value.where((e) => (e.fabImages?.length ?? 0) > 0).length;

              if (validProducts <= 1) {
                final homeBloc = context.read<HomeBloc>();
                if (homeBloc.totalCount != homeBloc.to && homeBloc.to < homeBloc.totalCount) {
                  fetchMoreData();
                }
              }
            } else {
              productList.value = [...productList.value, ...state.store!];
              isLoadingMore.value = false;
              isFetching.value = false;
            }
          }
        },
        builder: (context, state) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: tablet.value ? 36.w : 24.w),
            child: SingleChildScrollView(
              controller: scrollController,
              physics: const RangeMaintainingScrollPhysics(),
              child: Column(
                children: [
                  _SetupProgressWidget(
                    currentSteps: currentSteps,
                    isAdmin: isAdmin,
                  ),
                  _HeaderSection(),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 21.h),
                    child: ReusableSearchBox(
                      textController: searchController,
                      searchHint: "Search by Store name, number",
                      onSearchTap: performSearch,
                      onSearchQuery: performSearch,
                      isFilter: false,
                    ),
                  ),
                  HomePageSlider(),
                  _ContentSection(
                    state: state,
                    searchController: searchController,
                    searchList: searchList.value,
                    productList: productList.value,
                    isLoadingMore: isLoadingMore.value,
                    isTablet: tablet.value,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SetupProgressWidget extends HookWidget {
  final int currentSteps;
  final bool isAdmin;

  const _SetupProgressWidget({
    required this.currentSteps,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    if (currentSteps >= 6 || !isAdmin) return const SizedBox.shrink();

    final tablet = useListenable(isTablet);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 10.h),
        ReusableText(
          text: 'Continue your quick store setup.',
          fontFamily: AppFont.manrope,
          fontSize: tablet.value ? 20.sp : 16.sp,
          fontWeight: FontWeight.w500,
          color: const Color(0xff4d4d4d),
        ),
        SizedBox(height: 10.h),
        GestureDetector(
          onTap: () {
             final profession = "${context.read<GlobalDataCubit>().profession ?? 'Both Ladies & Gents'}";
            context.push("${AppRouteName.onboardingWizardPage}?job=$profession");
          },
          child: Container(
            width: double.maxFinite,
            height: 54.h,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: const Color(0xffe7f6ee),
              borderRadius: BorderRadius.circular(4.r),
              border: Border.all(
                width: 1.w,
                color: const Color(0xff1dbd2e),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: '$currentSteps/6 steps complete',
                  fontFamily: AppFont.manrope,
                  fontSize: tablet.value ? 20.sp : 16.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff12c124),
                ),
                SizedBox(
                  width: 114.w,
                  height: 16.h,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        height: 16.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(120.r),
                            color: AppColor.white,
                            border: Border.all(width: 1.w, color: const Color(0xffadafbb))),
                        width: 114.w,
                      ),
                      Container(
                        decoration:
                            BoxDecoration(color: const Color(0xff3bb674), borderRadius: BorderRadius.circular(120.r)),
                        height: 15.h,
                        width: (114.w / 6) * currentSteps,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        SizedBox(height: 10.h),
      ],
    );
  }
}

class _HeaderSection extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 7,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ReusableText(
                    text: getTranslated('hello', context),
                    color: const Color(0xff252836),
                    fontSize: tablet.value ? 38.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(width: 10.w),
                  ReusableImage(
                    assetsImageName: PngImages.heyHand,
                    reusableImageType: ReusableImageType.Assets,
                    height: tablet.value ? 46.w : 36.w,
                    width: tablet.value ? 46.w : 36.w,
                  ),
                ],
              ),
              ReusableRichText(
                richData: [
                  RichTextModel(
                    text: '"',
                    fontSize: tablet.value ? 38.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    textColor: AppColor.black,
                  ),
                  RichTextModel(
                    text: context.read<GlobalDataCubit>().loginModel?.user?.name?.toTitleCase(),
                    textColor: AppColor.pinkText,
                    fontSize: tablet.value ? 38.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  RichTextModel(
                    text: '"',
                    textColor: AppColor.black,
                    fontSize: tablet.value ? 38.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                  )
                ],
              ),
            ],
          ),
        ),
        const Spacer(),
        ShrinkButton(
          onPressed: () {
            context.push(AppRouteName.notification);
          },
          child: SizedBox(
            width: tablet.value ? 68.w : 48.w,
            height: tablet.value ? 68.w : 48.w,
            child: FittedBox(
              child: ReusableSvg(
                imageName: SvgImages.notificationIcon,
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _ContentSection extends StatelessWidget {
  final HomePageDefaultState state;
  final TextEditingController searchController;
  final List<StoreModel> searchList;
  final List<StoreModel> productList;
  final bool isLoadingMore;
  final bool isTablet;

  const _ContentSection({
    required this.state,
    required this.searchController,
    required this.searchList,
    required this.productList,
    required this.isLoadingMore,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    if (state is HomePageLoadingState) {
      return ListView.builder(
        itemCount: 5,
        addAutomaticKeepAlives: false,
        addRepaintBoundaries: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 20.h),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: HomePageProductCardShimmer(),
          );
        },
      );
    }

    final hasSearchText = searchController.text.trim().isNotEmpty;
    final filteredSearchList = searchList.where((e) => (e.fabImages?.length ?? 0) > 0).toList();
    final filteredProductList = productList.where((e) => (e.fabImages?.length ?? 0) > 0).toList();

    return Column(
      children: [
        if (hasSearchText) ...[
          _SearchResultsHeader(count: filteredSearchList.length, isTablet: isTablet),
          if (filteredSearchList.isNotEmpty) _ProductListView(products: filteredSearchList),
        ] else if (filteredSearchList.isEmpty) ...[
          _ProductListView(products: filteredProductList),
        ],
        if (isLoadingMore)
          Container(
            child: Center(
              child: ReusableCircularProgress.loadMoreIndicator(),
            ),
          ),
        SizedBox(height: 40.h),
      ],
    );
  }
}

class _SearchResultsHeader extends StatelessWidget {
  final int count;
  final bool isTablet;

  const _SearchResultsHeader({required this.count, this.isTablet = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ReusableText(
            text: "Searched Store Results",
            fontSize: isTablet ? 18.sp : 14.sp,
            fontWeight: FontWeight.w500,
          ),
          ReusableText(
            text: '"$count"',
            color: AppColor.pinkButton,
            fontSize: isTablet ? 18.sp : 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class _ProductListView extends StatelessWidget {
  final List<StoreModel> products;

  const _ProductListView({required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();

    return ListView.builder(
      itemCount: products.length,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: false,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 20.h),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: HomePageProductCard(
            index: index,
            store: products[index],
          ),
        );
      },
    );
  }
}
