import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/quality_control/bloc/quality_control_state.dart';
import 'package:lovoj/quality_control/bloc/quality_control_bloc.dart';
import 'package:lovoj/quality_control/bloc/quality_control_event.dart';
import 'package:lovoj/quality_control/model/qc_ongoing_model.dart';
import 'package:lovoj/quality_control/presentation/qc_alteration_inprogress_task.dart';
import 'package:lovoj/quality_control/presentation/qc_inprogress_task.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';

class QCOnGoingPage extends HookWidget {
  const QCOnGoingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _offlineTasks = useState<List<QCMyOrder>>([]);
    var _mscontroller = useScrollController();
    var _ascontroller = useScrollController();
    var _page = useState<int>(1);
    var _selectedIndex = useState<int>(0);
    Future<void> loadMoreData({bool isRefresh = false}) async {
      if (isRefresh) {
        BlocProvider.of<QcBloc>(context).add(QCInProgresdOrdersEvent(
          page: 1,
          status: false,
        ));
        _page.value = 1;
      } else {
        _page.value++;
        BlocProvider.of<QcBloc>(context).add(QCInProgresdOrdersEvent(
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
      backgroundColor: Colors.white,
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
                  .push(AppRouteName.qualityControlCompletedPage)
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
              GoRouter.of(context).push(AppRouteName.qualityControlPage);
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
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 12.h,
          ),
          child: BlocConsumer<QcBloc, QcState>(
            listener: (context, state) {
              if (state is QcInProgressOrdersState &&
                  state.stOrders.myOrders != null &&
                  state.stOrders.myOrders!.isNotEmpty) {
                if (state.stOrders.page == '1') {
                  _offlineTasks.value.clear();
                }
                final userId = context.read<GlobalDataCubit>().userId;
                for (var _item in state.stOrders.myOrders!) {
                  // Filter out completed tasks - only add tasks that are NOT completed by current user
                  bool isCompleted = false;
                  
                  // Check if any product in this order has QC status "Completed" by current user
                  if (_item.productData != null && _item.productData!.isNotEmpty) {
                    for (var product in _item.productData!) {
                      if (product.orderInfo != null && product.orderInfo!.qcStatus != null) {
                        // Check if this product has QC status "Completed" by current user
                        final completedQc = product.orderInfo!.qcStatus!.any((qc) => 
                          qc.status?.toLowerCase() == 'completed' &&
                          qc.workerId == userId &&
                          qc.productId == product.productData?.id
                        );
                        if (completedQc) {
                          isCompleted = true;
                          break;
                        }
                      }
                    }
                  }
                  
                  // Also check quickOrderStatus for completed tasks
                  if (!isCompleted && _item.quickOrderStatus != null && _item.quickOrderStatus!.isNotEmpty) {
                    for (var qos in _item.quickOrderStatus!) {
                      if (qos.qcStatus != null) {
                        final completedQc = qos.qcStatus!.any((qc) => 
                          qc.status?.toLowerCase() == 'completed' &&
                          qc.workerId == userId
                        );
                        if (completedQc) {
                          isCompleted = true;
                          break;
                        }
                      }
                    }
                  }
                  
                  // Only add if NOT completed
                  if (!isCompleted) {
                    _offlineTasks.value.add(_item);
                    _offlineTasks.notifyListeners();
                  }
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
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  ReusableSearchBox(
                    searchBoxHeight: 45.h,
                    borderRadius: 10.r,
                    borderColor: Color(0xffEEEEEE),
                    isFilter: true,
                    searchHint: 'Search',
                    onSearchTap: (query) {},
                    onSearchQuery: (value) {},
                    onFilterTap: () {},
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    height: 50.h,
                    // width: 210.w,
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
                    height: 10.h,
                  ),
                  Expanded(
                    flex: 8,
                    child: _selectedIndex.value == 0
                        ? QCInProgressTasks(
                            onRefresh: () async {
                              return await loadMoreData(isRefresh: true);
                            },
                            controller: _mscontroller,
                            oflineTasks: _offlineTasks.value,
                            onFinish: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                              GoRouter.of(context)
                                  .push(AppRouteName.qualityControlCompletedPage)
                                  .whenComplete(() => loadMoreData(isRefresh: true));
                            },
                            onProblem: (itemIndex, productIndex, orderInfoIndex, isOnline) {},
                          )
                        : QcAlterationInProgressTasks(
                            onRefresh: () async {
                              return await loadMoreData(isRefresh: true);
                            },
                            controller: _ascontroller,
                            oflineTasks: _offlineTasks.value,
                            onFinish: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                              GoRouter.of(context)
                                  .push(AppRouteName.qualityControlCompletedPage)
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
