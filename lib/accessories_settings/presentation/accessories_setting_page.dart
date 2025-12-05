import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_bloc.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_event.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_state.dart';
import 'package:lovoj/accessories_settings/mockData/callback_class.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AccessoriesSettingPage extends HookWidget {
  AccessoriesSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _queryController = useTextEditingController();
    var _selectedFabric = useState<int>(-1);
    var _gallaryList = useState<List<FoundAccessory>>([]);
    var _totalCount = useState<int>(0);
    var _page = useState<int>(1);
    var _scrollcontroller = useScrollController();
    var _searchQuery = useState<String?>(null);
    final _debounced = useMemoized<Debounced>(() => Debounced(milliseconds: 500));
    final tablet = useListenable(isTablet);
    Future<void> refresh({String? search}) async {
      BlocProvider.of<AccessoriesSetupBloc>(context).add(AccessoriesSetupGallaryEvent(
          storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, page: 1, search: search));
    }

    useEffect(() {
      refresh();
      _scrollcontroller.addListener(() async {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_totalCount.value != _page.value && _totalCount.value > _page.value) {
            if (_scrollcontroller.position.pixels >= _scrollcontroller.position.maxScrollExtent - 200) {
              BlocProvider.of<AccessoriesSetupBloc>(context).add(AccessoriesSetupGallaryEvent(
                storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                page: _page.value + 1,
              ));
            }
          }
        });
      });
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Accessories Setting",
          fontSize: tablet.value ? 20.sp : 18.sp,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w500,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: BlocConsumer<AccessoriesSetupBloc, AccessoriesSetupState>(
          listener: (context, state) {
            if (state is AccessoriesSetupgallaryState && state.gallary.foundAccessories != null) {
              _totalCount.value = state.gallary.totalCount ?? 0;
              _totalCount.notifyListeners();
              if (_page.value == 1) {
                _gallaryList.value = state.gallary.foundAccessories ?? [];
                _gallaryList.notifyListeners();
              } else {
                _gallaryList.value.addAll(state.gallary.foundAccessories ?? []);
                _gallaryList.notifyListeners();
                _page.value++;
                _page.notifyListeners();
              }
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              controller: _scrollcontroller,
              child: Container(
                width: double.maxFinite,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 30.h,
                      ),
                      ReusableButton(
                        width: 295.w,
                        hight: 56.h,
                        isBoxDecoration: true,
                        loadingColorLeftDot: AppColor.white,
                        loadingColorRightDot: AppColor.white,
                        onPressed: () {
                          context.push(AppRouteName.addAccessoriesFormPage).whenComplete(() => refresh());
                        },
                        text: "Add Accessories",
                        style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      ReusableSearchBox(
                        searchBoxHeight: tablet.value ? 62.h : 52.h,
                        textController: _queryController,
                        searchHint: 'Search Accessories Name',
                        onSearchQuery: (value) {
                          _debounced.run(() {
                            if (value.isEmpty) {
                              _searchQuery.value = null;
                              refresh();
                            } else {
                              _searchQuery.value = value;
                              refresh(search: value);
                            }
                          });
                        },
                        onSearchTap: (query) {
                          if (query.trim().isNotEmpty) {
                            if (query.isEmpty) {
                              _searchQuery.value = null;
                              refresh();
                            } else {
                              _searchQuery.value = query;
                              refresh(search: query);
                            }
                          }
                        },
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      _searchQuery.value == null
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: "Accessories Gallery",
                                  fontSize: tablet.value ? 20.sp : 18.sp,
                                  fontFamily: AppFont.roboto,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff000000),
                                ),
                                SizedBox(
                                  width: 30.w,
                                )
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: "Search Results",
                                  fontSize: tablet.value ? 20.sp : 18.sp,
                                  fontFamily: AppFont.roboto,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff000000),
                                ),
                                ReusableText(
                                  text: '"${_totalCount.value}"',
                                  fontSize: tablet.value ? 20.sp : 18.sp,
                                  fontFamily: AppFont.roboto,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff000000),
                                ),
                              ],
                            ),
                      SizedBox(
                        height: 20.h,
                      ),
                      state is AccessoriesSetupLoadingState
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColor.pinkButton,
                              ),
                            )
                          : _gallaryList.value.isNotEmpty
                              ? GridView.builder(
                                  itemCount: _gallaryList.value.length,
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  addRepaintBoundaries: true,
                                  physics: BouncingScrollPhysics(),
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, crossAxisSpacing: 2, mainAxisSpacing: 0),
                                  itemBuilder: (context, gridIndex) => InkWell(
                                    child: Container(
                                        margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10.w),
                                          color: Colors.grey.withValues(alpha: 0.5),
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: CachedNetworkImageProvider(
                                              _gallaryList.value[gridIndex].readymadeAccessoriesImage != null &&
                                                      _gallaryList
                                                          .value[gridIndex].readymadeAccessoriesImage!.isNotEmpty
                                                  ? _gallaryList.value[gridIndex].readymadeAccessoriesImage![0]
                                                  : '',
                                            ),
                                          ),
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            _selectedFabric.value = gridIndex;
                                            _selectedFabric.notifyListeners();
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10.w),
                                              color: _selectedFabric.value == gridIndex
                                                  ? Color(0xffF603CF).withValues(alpha: 0.8)
                                                  : Colors.transparent,
                                            ),
                                            child: _selectedFabric.value == gridIndex
                                                ? Padding(
                                                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        ReusableButton(
                                                          buttonBackgroundColor: Colors.transparent,
                                                          borderSideColor: Color(0xfffffffff),
                                                          borderRadius: 6.w,
                                                          hight: tablet.value ? 42.h : 31.37.h,
                                                          isBoxDecoration: false,
                                                          loadingColorLeftDot: AppColor.white,
                                                          loadingColorRightDot: AppColor.white,
                                                          fontSize: tablet.value ? 12.sp : 10.sp,
                                                          onPressed: () {
                                                            context
                                                                .push(AppRouteName.addAccessoriesFormPage,
                                                                    extra: _gallaryList.value[gridIndex])
                                                                .whenComplete(() => refresh());
                                                          },
                                                          text: "EDIT ACCESSORIES",
                                                          style: TextStyle(
                                                              fontFamily: AppFont.poppins, fontWeight: FontWeight.w500),
                                                        ),
                                                        SizedBox(
                                                          height: 4.h,
                                                        ),
                                                        ReusableButton(
                                                          buttonBackgroundColor: Colors.transparent,
                                                          borderSideColor: Color(0xfffffffff),
                                                          borderRadius: 6.w,
                                                          hight: tablet.value ? 42.h : 31.37.h,
                                                          isBoxDecoration: false,
                                                          loadingColorLeftDot: AppColor.white,
                                                          loadingColorRightDot: AppColor.white,
                                                          fontSize: tablet.value ? 12.sp : 10.sp,
                                                          onPressed: () {
                                                            context.push(AppRouteName.acessoriesDetailsPage,
                                                                extra: AccessoriesSetupCallBack(
                                                                    details: _gallaryList.value[gridIndex],
                                                                    onDelete: () {
                                                                      _gallaryList.value.removeAt(gridIndex);
                                                                      _gallaryList.notifyListeners();
                                                                    }));
                                                          },
                                                          text: "ACCESSORIES DETAILS",
                                                          style: TextStyle(
                                                              fontFamily: AppFont.poppins, fontWeight: FontWeight.w500),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                          ),
                                        )),
                                  ),
                                )
                              : ReusableEmptyBox(
                                  productTitle: 'To add new Product click on Add Button Above.',
                                  productname: "Hmm, it doesn't seem like you have added anything in  Accessories",
                                ),
                      //  ReusableText(
                      //     text: "No Accessories Available",
                      //     fontSize: 18.sp,
                      //     fontFamily: AppFont.roboto,
                      //     fontWeight: FontWeight.w400,
                      //     color: Color(0xff000000),
                      //   ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
