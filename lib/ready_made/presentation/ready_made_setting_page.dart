// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/ready_made/bloc/ready_made_bloc.dart';
import 'package:lovoj/ready_made/bloc/ready_made_event.dart';
import 'package:lovoj/ready_made/bloc/ready_made_state.dart';
import 'package:lovoj/ready_made/mock_data/readymade_callback_class.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/ready_made/widget/readymade_pdf_export_page.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReadyMadeSettingPage extends HookWidget {
  ReadyMadeSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _selectedFabric = useState<int>(-1);
    var _gallaryList = useState<List<ReadymadeProduct>>([]);
    var _totalCount = useState<int>(0);
    var _to = useState<int>(0);
    var _page = useState<int>(1);
    var _scrollcontroller = useScrollController();
    var isLoadingMore = useState<bool>(false);
    var _searchQuery = useState<String?>(null);
    final tablet = useListenable(isTablet);
    Future<void> refresh({String? search}) async {
      BlocProvider.of<ReadyMadeBloc>(context).add(ReadyMadeGallaryEvent(
          storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, page: 1, search: search));
    }

    useEffect(() {
      refresh();
      _scrollcontroller.addListener(() async {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_totalCount.value != _to.value && _totalCount.value > _to.value) {
            if (_scrollcontroller.position.pixels >= _scrollcontroller.position.maxScrollExtent - 200) {
              if (!isLoadingMore.value) {
                isLoadingMore.value = true;
                BlocProvider.of<ReadyMadeBloc>(context).add(
                  ReadyMadeGallaryEvent(
                    storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                    page: _page.value + 1,
                    search: _searchQuery.value,
                  ),
                );
              }
            }
          }
        });
      });
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Readymade Setting",
          fontSize: tablet.value ? 20.sp : 18.sp,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w500,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: LiquidPullToRefresh(
          onRefresh: () => refresh(),
          color: AppColor.pinkButton,
          child: BlocConsumer<ReadyMadeBloc, ReadyMadeState>(
            listener: (context, state) {
              if (state is ReadyMadeGallaryState && state.gallary.readymadeProducts != null) {
                _page.value = state.gallary.page ?? 1;
                _totalCount.value = state.gallary.totalCount ?? 0;
                _to.value = state.gallary.showingResult?.to ?? 0;
                _page.notifyListeners();
                _totalCount.notifyListeners();
                _to.notifyListeners();
                if (_page.value == 1) {
                  _gallaryList.value = state.gallary.readymadeProducts ?? [];
                  _gallaryList.notifyListeners();
                } else {
                  _gallaryList.value.addAll(state.gallary.readymadeProducts ?? []);
                  _gallaryList.notifyListeners();
                }
                isLoadingMore.value = false;
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                controller: _scrollcontroller,
                physics: RangeMaintainingScrollPhysics(),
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
                          onPressed: () {
                            context.push(AppRouteName.readyMadeFormPage).whenComplete(() => refresh());
                          },
                          text: "Add Readymade",
                          style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        ReusableSearchBox(
                            searchHint: 'Search Readymade',
                            searchHintStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 15.sp,
                            ),
                            onSearchQuery: (value) {
                              if (value.isEmpty) {
                                _searchQuery.value = null;
                                refresh();
                              } else {
                                _searchQuery.value = value;
                                refresh(search: value);
                              }
                            },
                            onSearchTap: (value) {
                              if (value.isEmpty) {
                                _searchQuery.value = null;
                                refresh();
                              } else {
                                _searchQuery.value = value;
                                refresh(search: value);
                              }
                            }),
                        SizedBox(
                          height: 20.h,
                        ),
                        SizedBox(
                          child: (_gallaryList.value.isEmpty && _searchQuery.value == null)
                              ? SizedBox.shrink()
                              : (_searchQuery.value == null)
                                  ? Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ReusableText(
                                          text: "Readymade Gallery",
                                          fontSize: 18.sp,
                                          fontFamily: AppFont.roboto,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff000000),
                                        ),
                                        ShrinkButton(
                                          child: Container(
                                            width: 120.w,
                                            height: 37.h,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: AppColor.white,
                                              borderRadius: BorderRadius.circular(12.r),
                                              border: Border.all(
                                                width: 1.w,
                                                color: AppColor.pinkButton,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                ReusableText(
                                                  text: "Export PDF",
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                SizedBox(width: 10.w),
                                                Icon(
                                                  AntDesign.export,
                                                  size: 18.sp,
                                                  color: AppColor.pinkButton,
                                                ),
                                              ],
                                            ),
                                          ),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                fullscreenDialog: true,
                                                barrierDismissible: false,
                                                maintainState: false,
                                                builder: (context) => ReadymadePDFExportPage(),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    )
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ReusableText(
                                          text: "Search Results",
                                          fontSize: 18.sp,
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
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        state is ReadyMadeLoadingState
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
                                    itemBuilder: (ctx, gridIndex) => InkWell(
                                      child: Container(
                                          margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10.w),
                                            color: Colors.grey.withValues(alpha: 0.5),
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: CachedNetworkImageProvider(
                                                _gallaryList.value[gridIndex].readymadeProductImage != null &&
                                                        _gallaryList.value[gridIndex].readymadeProductImage!.isNotEmpty
                                                    ? _gallaryList.value[gridIndex].readymadeProductImage![0]
                                                    : AppConstData.defaultImageUrl,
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
                                                  color: _selectedFabric.value == gridIndex
                                                      ? Color(0xffF603CF).withValues(alpha: 0.8)
                                                      : Colors.transparent,
                                                  borderRadius: BorderRadius.circular(10.w)),
                                              child: _selectedFabric.value == gridIndex
                                                  ? Padding(
                                                      padding: EdgeInsets.symmetric(horizontal: 14.w),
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
                                                            fontSize: tablet.value ? 14.sp : 10.sp,
                                                            onPressed: () {
                                                              context
                                                                  .push(AppRouteName.readyMadeFormPage,
                                                                      extra: _gallaryList.value[gridIndex])
                                                                  .whenComplete(() => refresh());
                                                            },
                                                            text: "EDIT READYMADE",
                                                            style: TextStyle(
                                                              fontFamily: AppFont.poppins,
                                                              fontWeight: FontWeight.w500,
                                                            ),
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
                                                            fontSize: tablet.value ? 14.sp : 10.sp,
                                                            onPressed: () {
                                                              context.push(AppRouteName.readyMadeDetailsPage,
                                                                  extra: ReadymadeSetupCallBack(
                                                                      readyMadeDetails: _gallaryList.value[gridIndex],
                                                                      onDelete: () {
                                                                        _gallaryList.value.removeAt(gridIndex);
                                                                        _gallaryList.notifyListeners();
                                                                        _selectedFabric.value = -1;
                                                                      }));
                                                            },
                                                            text: "READYMADE DETAILS",
                                                            style: TextStyle(
                                                                fontFamily: AppFont.poppins,
                                                                fontWeight: FontWeight.w500),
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
                                    productname: "Hmm, it doesn't seem like you have added anything in  Readymade",
                                  ),
                        SizedBox(
                          height: 20.h,
                        ),
                        state is ReadymadeLoadingMoreState
                            ? Center(
                                child: ReusableCircularProgress.loadMoreIndicator(),
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
