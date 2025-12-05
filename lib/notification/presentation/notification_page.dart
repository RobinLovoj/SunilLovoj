
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/notification/bloc/notification_bloc.dart';
import 'package:lovoj/notification/bloc/notification_event.dart';
import 'package:lovoj/notification/bloc/notifiction_state.dart';
import 'package:lovoj/notification/mockData/notification_type.dart';
import 'package:lovoj/notification/model/notification_model.dart';
import 'package:lovoj/notification/widget/notification_icon.dart';

class NotificationPage extends HookWidget {
  const NotificationPage({Key? key});

  @override
  Widget build(BuildContext context) {
    var _allNotifinationData = useState<NotificationGetModel>(NotificationGetModel());
    var _scrollController = useScrollController();

    Future<void> refresh() async {
      BlocProvider.of<NotificationBloc>(context).add(
        NotificationGetEvent(page: 1),
      );
    }

    useEffect(() {
      refresh();
      _scrollController.addListener(() async {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_allNotifinationData.value.totalCount != _allNotifinationData.value.page && (_allNotifinationData.value.totalCount ?? 0) > (_allNotifinationData.value.page ?? 0)) {
            if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
              BlocProvider.of<NotificationBloc>(context).add(NotificationGetEvent(page: (_allNotifinationData.value.page ?? 0) + 1));
            }
          }
        });
      });
      return () {};
    }, []);

    String getTimeDifference(DateTime dateTime) {
      Duration difference = DateTime.now().difference(dateTime);
      if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m ago';
      } else if (difference.inSeconds > 30) {
        return '${difference.inSeconds}sec ago';
      } else {
        return 'just now';
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Notifications(${_allNotifinationData.value.totalCount?.toString() ?? 0})",
          fontSize: 18.sp,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w400,
        ),
        leading: ReusablebackButton(),
        // actions: [
        //   Container(
        //     margin: EdgeInsets.symmetric(vertical: 10.h),
        //     padding: EdgeInsets.symmetric(horizontal: 10.w),
        //     decoration: BoxDecoration(color: AppColor.pinkButton, borderRadius: BorderRadius.circular(60.w)),
        //     child: Center(
        //       child: ReusableText(
        //         text: "${_allNotifinationData.value.totalCount?.toString()}",
        //         color: Colors.white,
        //         fontWeight: FontWeight.w500,
        //         fontFamily: AppFont.poppins,
        //         fontSize: 12.sp,
        //       ),
        //     ),
        //   ),
        //   SizedBox(
        //     width: 10.w,
        //   ),
        // ],
      ),
      body: SafeArea(
        child: LiquidPullToRefresh(
          onRefresh: () => refresh(),
          color: AppColor.pinkButton,
          child: BlocConsumer<NotificationBloc, NotificationState>(
            listener: (context, state) {
              if (state is NotificationGetState && state.notificationGet.notifications != null) {
                if (state.notificationGet.page == 1) {
                  _allNotifinationData.value = state.notificationGet;
                  _allNotifinationData.notifyListeners();
                  if ((_allNotifinationData.value.totalCount ?? 0) > (_allNotifinationData.value.count ?? 0)) {
                    BlocProvider.of<NotificationBloc>(context).add(NotificationGetEvent(page: (_allNotifinationData.value.page ?? 0) + 1));
                  }
                } else {
                  _allNotifinationData.value.page = (_allNotifinationData.value.page ?? 0) + 1;
                  _allNotifinationData.value.notifications!.addAll(state.notificationGet.notifications ?? []);
                  _allNotifinationData.notifyListeners();
                }
              }
            },
            builder: (context, state) {
              return Container(
                width: double.maxFinite,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: RangeMaintainingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 15.h,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              child: ReusableText(
                                text: "Mark all as Read",
                                fontFamily: AppFont.poppins,
                                color: Colors.black,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      state is NotificationLoadingState
                          ? Center(
                              child: ReusableCircularProgress.circularProgressIndicator(),
                            )
                          : _allNotifinationData.value.notifications != null && _allNotifinationData.value.notifications!.isNotEmpty
                              ? ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: _allNotifinationData.value.notifications!.length,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      child: Container(
                                        width: double.maxFinite,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20.w,
                                          vertical: 15.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xfff7f7f7),
                                          // color: _todayList.value[index].isRead == false ? Color(0xfff7f7f7) : Colors.transparent,
                                        ),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            NotificationIcon(
                                              type: NotificationType.order,
                                              isRead: false,
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      ReusableText(
                                                        text: _allNotifinationData.value.notifications![index].title,
                                                        fontSize: 14.33.sp,
                                                        fontFamily: AppFont.poppins,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                      ReusableText(
                                                        text: getTimeDifference(_allNotifinationData.value.notifications![index].createdAt!),
                                                        fontSize: 12.sp,
                                                        fontFamily: AppFont.poppins,
                                                        fontWeight: FontWeight.w400,
                                                        color: Color(0xff707070),
                                                      ),

                                                      // ReusableText(
                                                      //   text:
                                                      //   _allNotifinationData.value.notifications![index].createdAt!.isBefore(DateTime.now()),
                                                      //   fontSize: 12.sp,
                                                      //   fontFamily: AppFont.poppins,
                                                      //   fontWeight: FontWeight.w400,
                                                      //   color: Color(0xff707070),
                                                      // ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 5.h,
                                                  ),
                                                  SizedBox(
                                                    width: 273.w,
                                                    child: ReusableText(
                                                      text: _allNotifinationData.value.notifications![index].message,
                                                      maxLines: 4,
                                                      color: Color.fromARGB(70, 0, 0, 0),
                                                      fontFamily: AppFont.poppins,
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  separatorBuilder: (context, index) => SizedBox(
                                    height: 15.h,
                                  ),
                                )
                              : ReusableText(
                                  text: "No Notification Available",
                                  fontSize: 18.sp,
                                  fontFamily: AppFont.roboto,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff000000),
                                ),
                      SizedBox(
                        height: 20.h,
                      ),
                      state is NotificationLoadingMoreState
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
              );
            },
          ),
        ),
      ),
    );
  }
}
