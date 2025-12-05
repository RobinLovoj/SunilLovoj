// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/cutter/presentation/cutter_inprogress_task.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_event.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:lovoj/cutter/model/cutter_inprogress_model.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';

class CutterOnGoingPage extends HookWidget {
  const CutterOnGoingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _offlineTasks = useState<List<CutterMyOrder>>([]);
    var _oscontroller = useScrollController();
    var _page = useState<int>(1);
    Future<void> loadMoreData({bool isRefresh = false}) async {
      if (isRefresh) {
        BlocProvider.of<CutterBloc>(context).add(CutterStatusEvent(
          page: 1,
          status: false,
        ));
        _page.value = 1;
      } else {
        _page.value++;
        BlocProvider.of<CutterBloc>(context).add(CutterStatusEvent(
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
                  .push(AppRouteName.cutterCompletedPage)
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
              Entypo.cycle,
              color: AppColor.white,
              size: 24.sp,
            ),
          ),
          SpeedDialChild(
            onTap: () {
              GoRouter.of(context).push(AppRouteName.cutterHomePage);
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
          child: BlocConsumer<CutterBloc, CutterState>(
        listener: (context, state) {
          if (state is CutterGetInProgroessOrCompledState && state.orders.myOrders != null) {
            if (state.orders.page == '1') {
              _offlineTasks.value.clear();
            }
            for (var _item in state.orders.myOrders!) {
              _offlineTasks.value.add(_item);
              _offlineTasks.notifyListeners();
            }
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              _oscontroller.addListener(() {
                if (_oscontroller.position.pixels >= _oscontroller.position.maxScrollExtent - 200) {
                  if ((state.orders.totalCount ?? 0) > (state.orders.count ?? 0)) {
                    loadMoreData();
                  }
                }
              });
            });
          }
        },
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            child: Column(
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
                Expanded(
                  child: CutterInProgressTasks(
                    onRefresh: () async {
                      return await loadMoreData(isRefresh: true);
                    },
                    oflineTasks: _offlineTasks.value,
                    controller: _oscontroller,
                    onFinish: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                      GoRouter.of(context)
                          .push(AppRouteName.cutterCompletedPage)
                          .whenComplete(() => loadMoreData(isRefresh: true));
                    },
                    onProblem: (itemIndex, productIndex, orderInfoIndex, isOnline) {},
                  ),
                ),
              ],
            ),
          );
        },
      )),
    );
  }
}
