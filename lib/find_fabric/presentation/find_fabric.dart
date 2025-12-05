import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/filter/bloc/filter_bloc.dart';
import 'package:lovoj/filter/bloc/filter_event.dart';
import 'package:lovoj/filter/bloc/filter_state.dart';
import 'package:lovoj/find_fabric/bloc/find_fabric_bloc.dart';
import 'package:lovoj/find_fabric/event/find_fabric_event.dart';
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/find_fabric/model/find_filter_ui_data_helper/find_filter_ui_dart.dart';
import 'package:lovoj/find_fabric/state/find_fabric_search_product_state.dart';
import 'package:lovoj/find_fabric/state/find_fabric_state.dart';
import 'package:lovoj/find_fabric/widgets/filter_sheet_fabric.dart';
import 'package:lovoj/find_fabric/widgets/find_fabric_post_card.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/home/widgets/home_page_slider.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class FindFabricPage extends HookWidget {
  FindFabricPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dashNumber = useTextEditingController();
    final _filterQuery = useState<String>('');
    final _filterSelected = useState<List<int>>([]);
    final _searchList = useState<List<Fabric>>([]);
    final _searchPage = useState<int>(0);
    final _searchTotalCount = useState<int>(0);
    final _isLoadingMore = useState<bool>(false);
    final _hasMore = useState<bool>(true);
    final scrollController = useScrollController();
    final tablet = useListenable(isTablet);

    // Calculate current steps for onboarding progress
    final currentSteps = useMemoized(() {
      final user = context.read<GlobalDataCubit>().loginModel?.user;
      if (user == null) return 0;

      int steps = 0;
      if (user.personalProfileStatus == true) steps++;
      if (user.businessProfileStatus == true) steps++;
      if (user.productStatus == true && user.measurmentStatus == true) steps++;
      if (user.fabricStatus == true) steps++;
      if (user.specialist.isNotEmpty) steps++;
      if (user.websitePermission == true) steps++;
      return steps;
    }, [context.read<GlobalDataCubit>().loginModel?.user]);

    // Perform search function with debouncing
    final performSearch = useCallback(({bool isRefresh = false}) {
      if (isRefresh) {
        _searchPage.value = 0;
        _isLoadingMore.value = true;
        _hasMore.value = true;
      } else if (!_hasMore.value || _isLoadingMore.value) {
        return;
      } else {
        _isLoadingMore.value = true;
      }

      BlocProvider.of<FindFabricBloc>(context).add(
        FindFabricSeatchORFilterEvent(
          dashNumber: dashNumber.text,
          filterItem: _filterQuery.value,
          page: isRefresh ? 0 : _searchPage.value + 1,
        ),
      );
    }, [_hasMore.value, _isLoadingMore.value, _searchPage.value, _filterQuery.value, dashNumber.text]);

    // Handle scroll events with debouncing
    final onScroll = useCallback(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        performSearch();
      }
    }, [performSearch]);

    // Setup and cleanup scroll controller
    useEffect(() {
      Future.microtask(() {
        BlocProvider.of<FilterBloc>(context).add(FilterProductEvent());
      });
      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [onScroll]);

    // Handle search text changes with debouncing
    final handleSearch = useCallback((String query) {
      if (query.isNotEmpty) {
        performSearch(isRefresh: true);
      } else if (_filterQuery.value.replaceAll(" ", "").isNotEmpty) {
        performSearch(isRefresh: true);
      } else {
        _searchList.value = [];
      }
    }, [_filterQuery.value, performSearch]);

    // Build onboarding progress widget if needed
    final onboardingWidget = useMemoized(() {
      if (currentSteps < 6) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10.h),
            ReusableText(
              text: 'Continue your quick store setup.',
              fontFamily: AppFont.manrope,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xff4d4d4d),
            ),
            SizedBox(height: 10.h),
            GestureDetector(
              onTap: () {
                final profession = "${context.read<GlobalDataCubit>().profession ?? 'Both Ladies & Gents'}";
                context.push(
                  "${AppRouteName.onboardingWizardPage}?job=$profession",
                );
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
                      fontSize: 16.sp,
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
                            width: 114.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(120.r),
                              color: AppColor.white,
                              border: Border.all(width: 1.w, color: const Color(0xffadafbb)),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color: const Color(0xff3bb674), borderRadius: BorderRadius.circular(120.r)),
                            height: 15.h,
                            width: ((114.w / 6) * currentSteps),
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
      return const SizedBox.shrink();
    }, [currentSteps]);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: SingleChildScrollView(
        physics: RangeMaintainingScrollPhysics(),
        controller: scrollController,
        dragStartBehavior: DragStartBehavior.down,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            onboardingWidget,
            _buildHeader(context, tablet.value),
            _buildSearchAndFilterRow(
              context,
              dashNumber,
              _filterQuery,
              _filterSelected,
              handleSearch,
              tablet.value,
            ),
            HomePageSlider(),
            SizedBox(height: 10.h),
            _buildSearchResults(
              context,
              dashNumber,
              _filterQuery,
              _searchList,
              _searchTotalCount,
              _isLoadingMore,
              _hasMore,
              tablet.value,
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isTablet) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ReusableRichText(
              richData: [
                RichTextModel(
                    text: 'Let\'s',
                    textColor: AppColor.black,
                    fontSize: isTablet ? 32.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1),
                RichTextModel(
                    text: ' find',
                    textColor: AppColor.pinkText,
                    fontSize: isTablet ? 32.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1),
                RichTextModel(
                    text: ' You The Right',
                    textColor: AppColor.black,
                    fontSize: isTablet ? 32.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1),
              ],
            ),
            ReusableRichText(
              richData: [
                RichTextModel(
                    text: 'Fabric',
                    textColor: AppColor.pinkText,
                    fontSize: isTablet ? 32.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1),
                RichTextModel(
                    text: '!',
                    textColor: AppColor.black,
                    fontSize: isTablet ? 32.sp : 22.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1),
              ],
            ),
          ],
        ),
        const Spacer(),
        ShrinkButton(
          onPressed: () => GoRouter.maybeOf(context)?.push(AppRouteName.notification),
          child: SizedBox(
            width: isTablet ? 68.w : 48.w,
            height: isTablet ? 68.w : 48.w,
            child: FittedBox(
              child: ReusableSvg(imageName: SvgImages.notificationIcon),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilterRow(
    BuildContext context,
    TextEditingController dashNumber,
    ValueNotifier<String> filterQuery,
    ValueNotifier<List<int>> filterSelected,
    Function(String) handleSearch,
    bool isTablet,
  ) {
    return Row(
      children: [
        Expanded(
          flex: 8,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 21.h),
            child: ReusableSearchBox(
              textController: dashNumber,
              borderWidth: 1.w,
              borderRadius: 16.r,
              borderColor: const Color(0xffe7e7f6),
              searchHint: "Search by Name/DashNumber/Category",
              onSearchTap: handleSearch,
              onSearchQuery: handleSearch,
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          flex: 2,
          child: BlocBuilder<FilterBloc, FilterState>(
            builder: (context, filterState) => Stack(
              children: [
                InkWell(
                  onTap: () => _showFilterSheet(
                    context,
                    filterState,
                    filterQuery,
                    filterSelected,
                    dashNumber,
                    isTablet,
                  ),
                  child: ReusableSvg(
                    imageName: SvgImages.filterIcon,
                    width: isTablet ? 64.w : 44.w,
                    height: isTablet ? 64.w : 44.w,
                    fit: BoxFit.contain,
                  ),
                ),
                if (filterQuery.value.isNotEmpty && filterQuery.value.toLowerCase() != "?")
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      width: 5.w,
                      height: 5.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: AppColor.pinkButton,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showFilterSheet(
    BuildContext context,
    FilterState filterState,
    ValueNotifier<String> filterQuery,
    ValueNotifier<List<int>> filterSelected,
    TextEditingController dashNumber,
    bool isTablet,
  ) {
    List<String> _list = filterQuery.value.trim().replaceAll("?", "").split("&");

    FilterSheetFabric(
      isTablet: isTablet,
      optionList: findFabricFilterData,
      itemList: filterState.filterModel?.gettingFabItem ?? [],
      selectedCategoris: _list
          .where((element) => element.toLowerCase().contains('category'))
          .map((e) => e.replaceAll('category=', ""))
          .toList(),
      selectedBrands: _list
          .where((element) => element.toLowerCase().contains('brand'))
          .map((e) => e.replaceAll('brand=', ""))
          .toList(),
      selectedGms:
          _list.where((element) => element.toLowerCase().contains('gms')).map((e) => e.replaceAll('gms=', "")).toList(),
      selectedChars: _list
          .where((element) => element.toLowerCase().contains('characteristics'))
          .map((e) => e.replaceAll('characteristics=', ""))
          .toList(),
      selectedColors: _list
          .where((element) => element.toLowerCase().contains('color'))
          .map((e) => e.replaceAll('color=', ""))
          .toList(),
      selectedMaterial: _list
          .where((element) => element.toLowerCase().contains('material'))
          .map((e) => e.replaceAll('material=', ""))
          .toList(),
      selectedPatterns: _list
          .where((element) => element.toLowerCase().contains('pattern'))
          .map((e) => e.replaceAll('pattern=', ""))
          .toList(),
      selectedSeasons: _list
          .where((element) => element.toLowerCase().contains('season'))
          .map((e) => e.replaceAll('season=', ""))
          .toList(),
      selectedSubcat: _list
          .where((element) => element.toLowerCase().contains('fabricSubCategory'))
          .map((e) => e.replaceAll('fabricSubCategory=', ""))
          .toList(),
      selectedTypes: _list
          .where((element) => element.toLowerCase().contains('shopTypes'))
          .map((e) => e.replaceAll('shopTypes=', ""))
          .toList(),
      dielverySelected: _list
          .where((element) => element.toLowerCase().contains('delivery'))
          .map((e) => e.replaceAll('delivery=', ""))
          .toList(),
      discountSelected: _list
          .where((element) => element.toLowerCase().contains('discount'))
          .map((e) => e.replaceAll('discount=', ""))
          .toList(),
      selected: filterSelected.value,
      onApply: (event) {
        String resultMap = "?";
        event['form'].fields.forEach((entry) {
          final key = entry.key;
          final value = entry.value;
          if (event['form'].fields.indexOf(entry) == event['form'].fields.length - 1) {
            String temp = '${key}=${value.replaceAll("%", "").replaceAll(">", "")}';
            resultMap = resultMap + temp;
          } else {
            String temp = '${key}=${value.replaceAll("%", "").replaceAll(">", "")}&';
            resultMap = resultMap + temp;
          }
        });
        if (resultMap.isNotEmpty && resultMap.toLowerCase() != '?') {
          filterQuery.value = resultMap;
          filterSelected.value = event['options'];
          BlocProvider.of<FindFabricBloc>(context).add(
            FindFabricSeatchORFilterEvent(
              dashNumber: dashNumber.text,
              filterItem: resultMap,
              page: 0,
            ),
          );
        }
        Navigator.pop(context);
      },
      onReset: () {
        filterQuery.value = '';
        filterSelected.value = [];
        if (dashNumber.text.replaceAll(" ", "").isNotEmpty) {
          BlocProvider.of<FindFabricBloc>(context).add(
            FindFabricSeatchORFilterEvent(
              dashNumber: dashNumber.text,
              filterItem: '',
              page: 0,
            ),
          );
        }
        Navigator.pop(context);
      },
      context: context,
    ).show();
  }

  Widget _buildSearchResults(
    BuildContext context,
    TextEditingController dashNumber,
    ValueNotifier<String> filterQuery,
    ValueNotifier<List<Fabric>> searchList,
    ValueNotifier<int> searchTotalCount,
    ValueNotifier<bool> isLoadingMore,
    ValueNotifier<bool> hasMore,
    bool isTablet,
  ) {
    return BlocConsumer<FindFabricBloc, FindFabricHomeState>(
      listener: (context, state) {
        if (state is FindFabricSearchProductState) {
          isLoadingMore.value = false;

          if (state.apiStatusEnum == ApiStatusEnum.success) {
            final newPage = state.findFabricSearchProductModel?.page ?? 1;
            final newItems = state.findFabricSearchProductModel?.fabrics ?? [];

            searchTotalCount.value = state.findFabricSearchProductModel?.totalCount ?? 0;
            hasMore.value = (state.findFabricSearchProductModel?.showingResults?.to ?? 0) < searchTotalCount.value;

            if (newPage == 1) {
              searchList.value = newItems;
            } else {
              searchList.value = [...searchList.value, ...newItems];
            }
          }
        }
      },
      builder: (context, state) {
        if (state is FindFabricSearchProductState &&
            state.apiStatusEnum == ApiStatusEnum.loading &&
            searchList.value.isEmpty) {
          return Center(child: ReusableCircularProgress.circularProgressIndicator());
        }

        if (searchList.value.isEmpty) {
          return SizedBox(
            height: 350.h,
            child: Center(
                child: ReusableEmptyBox(
              productTitle: dashNumber.text.isNotEmpty || filterQuery.value.isNotEmpty
                  ? 'No Fabric Found'
                  : 'Search Some Fabric...',
            )),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: 'Search Results',
                  color: Colors.black,
                  fontSize: isTablet ? 20.sp : 16.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppFont.poppins,
                ),
                SizedBox(width: 5.w),
                ReusableText(
                  text: '"${searchTotalCount.value}"',
                  color: AppColor.pinkButton,
                  fontSize: isTablet ? 18.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ],
            ),
            SizedBox(height: 20.h),
            ListView.separated(
              padding: EdgeInsets.zero,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemCount: searchList.value.length + (hasMore.value ? 1 : 0),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                if (index >= searchList.value.length) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: Center(child: ReusableCircularProgress.loadMoreIndicator()),
                  );
                }

                return FindFabricPostCard(findFabric: searchList.value[index]);
              },
            ),
          ],
        );
      },
    );
  }
}
