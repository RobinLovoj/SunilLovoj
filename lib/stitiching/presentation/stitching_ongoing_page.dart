import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_event.dart';
import 'package:lovoj/stitiching/bloc/stitching_state.dart';
import 'package:lovoj/stitiching/model/stitching_orders_model.dart';
import 'package:lovoj/stitiching/presentation/stitching_alteration_inprogress_task.dart';
import 'package:lovoj/stitiching/presentation/stitching_inprogress_task.dart';

class StichingOnGoingPage extends HookWidget {
  const StichingOnGoingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _offlineTasks = useState<List<StitchingMyOrder>>([]);
    var _mscontroller = useScrollController();
    var _ascontroller = useScrollController();
    var _page = useState<int>(1);
    var _selectedIndex = useState<int>(0);
    Future<void> loadMoreData({bool isRefresh = false}) async {
      if (isRefresh) {
        BlocProvider.of<StitchingBloc>(context).add(StitchingrInProgresdOrdersEvent(
          page: 1,
          status: false,
        ));
        _page.value = 1;
      } else {
        _page.value++;
        BlocProvider.of<StitchingBloc>(context).add(StitchingrInProgresdOrdersEvent(
          page: _page.value,
          status: false,
        ));
      }
    }

    useEffect(() {
      loadMoreData(isRefresh: true);
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableText(
          text: "On-Going Tasks",
          fontFamily: AppFont.poppins,
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: SpeedDial(
        backgroundColor: AppColor.pinkButton,
        overlayColor: AppColor.black,
        overlayOpacity: 0.5,
        animatedIcon: AnimatedIcons.menu_close,
        children: [
          SpeedDialChild(
            onTap: () {
              GoRouter.of(context)
                  .push(AppRouteName.stitchingCompletedPage)
                  .whenComplete(() => loadMoreData(isRefresh: true));
            },
            backgroundColor: Colors.green,
            label: 'Completed',
            labelBackgroundColor: AppColor.white,
            labelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 12.sp,
              color: AppColor.black,
            ),
            child: Icon(
              Icons.task_alt,
              color: AppColor.white,
              size: 24.sp,
            ),
          ),
          SpeedDialChild(
            onTap: () {
              GoRouter.of(context).push(AppRouteName.stitchingPage);
            },
            backgroundColor: AppColor.pinkButton,
            label: 'Available',
            labelBackgroundColor: AppColor.white,
            labelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 12.sp,
              color: AppColor.black,
            ),
            child: Icon(
              MaterialIcons.home,
              color: AppColor.white,
              size: 24.sp,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 12.h,
          ),
          child: BlocConsumer<StitchingBloc, StitchingState>(
            listener: (context, state) {
              if (state is StitchingInProgressOrdersState && state.stOrders.myOrders != null) {
                if (state.stOrders.page == '1') {
                  _offlineTasks.value.clear();
                }
                for (var _item in state.stOrders.myOrders!) {
                  _offlineTasks.value.add(_item);
                  _offlineTasks.notifyListeners();
                }
                WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                  _mscontroller.addListener(() {
                    if (_mscontroller.position.pixels >= _mscontroller.position.maxScrollExtent - 200) {
                      if ((state.stOrders.totalCount ?? 0) > (state.stOrders.count ?? 0)) {
                        loadMoreData();
                      }
                    }
                  });
                  _ascontroller.addListener(() {
                    if (_ascontroller.position.pixels >= _ascontroller.position.maxScrollExtent - 200) {
                      if ((state.stOrders.totalCount ?? 0) > (state.stOrders.count ?? 0)) {
                        loadMoreData();
                      }
                    }
                  });
                });

                // Auto select the tab that actually has content
                final hasFresh = _offlineTasks.value.any((e) =>
                    (e.productData?.length ?? 0) > 0 &&
                    e.productData!.where((p) => p.productData != null && p.productData!.id != null).isNotEmpty);
                final hasAlteration = _offlineTasks.value.any((e) =>
                    (e.productData?.length ?? 0) > 0 &&
                    e.productData!
                        .where((p) => p.altreationProductData != null && p.altreationProductData!.id != null)
                        .isNotEmpty);
                if (!hasFresh && hasAlteration && _selectedIndex.value == 0) {
                  _selectedIndex.value = 1;
                }
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  // ReusableSearchBox(
                  //   searchBoxHeight: 45.h,
                  //   borderRadius: 10.r,
                  //   borderColor: Color(0xffEEEEEE),
                  //   isFilter: true,
                  //   searchHint: 'Search',
                  //   onSearchTap: (query) {},
                  //   onSearchQuery: (value) {},
                  //   onFilterTap: () {},
                  // ),
                  // SizedBox(
                  //   height: 10.h,
                  // ),
                  Container(
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: AppColor.pinkButton.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () => _selectedIndex.value = 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 36.w),
                            decoration: BoxDecoration(
                              color: _selectedIndex.value == 0 ? AppColor.pinkButton : Colors.transparent,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              'Fresh Orders',
                              style: TextStyle(
                                color: _selectedIndex.value == 0 ? Colors.white : AppColor.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _selectedIndex.value = 1,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 36.w),
                            decoration: BoxDecoration(
                              color: _selectedIndex.value == 1 ? AppColor.pinkButton : Colors.transparent,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              'Alteration',
                              style: TextStyle(
                                color: _selectedIndex.value == 1 ? Colors.white : AppColor.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Expanded(
                    flex: 8,
                    child: _selectedIndex.value == 0
                        ? StitchingInProgressTasks(
                            onRefresh: () async {
                              return await loadMoreData(isRefresh: true);
                            },
                            controller: _mscontroller,
                            oflineTasks: _offlineTasks.value,
                            onFinish: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                              GoRouter.of(context)
                                  .push(
                                    AppRouteName.stitchingCompletedPage,
                                  )
                                  .whenComplete(() => loadMoreData(isRefresh: true));
                            },
                            onProblem: (itemIndex, productIndex, orderInfoIndex, isOnline) {},
                          )
                        : StitchingAlterationInProgressTasks(
                            onRefresh: () async {
                              return await loadMoreData(isRefresh: true);
                            },
                            controller: _ascontroller,
                            oflineTasks: _offlineTasks.value,
                            onFinish: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                              GoRouter.of(context)
                                  .push(
                                    AppRouteName.stitchingCompletedPage,
                                  )
                                  .whenComplete(() => loadMoreData(isRefresh: true));
                            },
                            onProblem: (itemIndex, productIndex, orderInfoIndex, isOnline) {},
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
