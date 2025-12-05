
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/cutter/mock_data/cutter_mock_data.dart';
import 'package:lovoj/cutter/presentation/cutter_available_task.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_event.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:lovoj/cutter/model/cutter_response_model.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';

class CutterHomePage extends HookWidget {
  final List<CutterFiltterItem>? optionList;
  CutterHomePage({
    this.optionList,
  });

  String _roleSuffix(BuildContext context) {
    final login = context.read<GlobalDataCubit>().loginModel;
    final role = (login?.worker?.role ?? login?.user?.role ?? '').toLowerCase();
    switch (role) {
      case 'helper':
        return 'Helper';
      case 'embroidery':
        return 'Embroidery';
      case 'trims':
        return 'Trims';
      default:
        return 'Cutting';
    }
  }

  @override
  Widget build(BuildContext context) {
    var _offlineTasks = useState<List<List<IneNotAssignedProductDatum>>>([]);
    var _onlineTasks = useState<List<List<IneNotAssignedProductDatum>>>([]);
    var _oscontroller = useScrollController();
    var _page = useState<int>(1);
    Future<void> loadMoreData({bool isRefresh = false}) async {
      if (isRefresh) {
        BlocProvider.of<CutterBloc>(context).add(CutterGetAllTasksEvent(page: 1));
        _page.value = 1;
      } else {
        BlocProvider.of<CutterBloc>(context).add(CutterGetAllTasksEvent(page: _page.value));
        _page.value++;
      }
    }

    useEffect(() {
      loadMoreData();
      return () {};
    }, []);

    return BlocConsumer<CutterBloc, CutterState>(
      listener: (context, state) {
        if (state is CutterGetAllTaskState && state.allTaskData.pageNumber != null) {
          if (state.allTaskData.pageNumber == 1) {
            _offlineTasks.value.clear();
            _onlineTasks.value.clear();
            if (state.allTaskData.offlineNotAssignedProductData!.isNotEmpty) {
              _offlineTasks.value = state.allTaskData.offlineNotAssignedProductData ?? [];
              _offlineTasks.notifyListeners();
            }
            if (state.allTaskData.onineNotAssignedProductData!.isNotEmpty) {
              _onlineTasks.value = state.allTaskData.onineNotAssignedProductData ?? [];
              _onlineTasks.notifyListeners();
            }
          } else {
            if (state.allTaskData.offlineNotAssignedProductData!.isNotEmpty) {
              _offlineTasks.value.addAll(state.allTaskData.offlineNotAssignedProductData ?? []);
              _offlineTasks.notifyListeners();
            }
            if (state.allTaskData.onineNotAssignedProductData!.isNotEmpty) {
              _onlineTasks.value.addAll(state.allTaskData.onineNotAssignedProductData ?? []);
              _onlineTasks.notifyListeners();
            }
          }
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            _oscontroller.addListener(() {
              if (_oscontroller.position.pixels >= _oscontroller.position.maxScrollExtent - 200) {
                if ((state.allTaskData.totalPages ?? 0) > (state.allTaskData.pageNumber ?? 0) &&
                    (state.allTaskData.totalPages ?? 0) != (state.allTaskData.pageNumber ?? 0)) {
                  loadMoreData();
                }
              }
            });
          });
        }
      },
      builder: (context, state) {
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
                      .whenComplete(() => BlocProvider.of<CutterBloc>(context).add(CutterGetAllTasksEvent(page: 1)));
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
                  GoRouter.of(context)
                      .push(AppRouteName.cutterOngpingPage)
                      .whenComplete(() => BlocProvider.of<CutterBloc>(context).add(CutterGetAllTasksEvent(page: 1)));
                },
                backgroundColor: Color(0xffFFAB07),
                label: 'On-Going',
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
                  // Show QR Code Dialog
                  FixedQRCodeGenerator.showFixedOrderQRDialog(
                    context: context,
                    orderNumber: 'CUTTER_${DateTime.now().millisecondsSinceEpoch}',
                    productId: 'CUTTER_QR_${DateTime.now().millisecondsSinceEpoch}',
                    orderId: 'CUTTER_ORDER_${DateTime.now().millisecondsSinceEpoch}',
                    customerName: 'Cutter User',
                  );
                },
                backgroundColor: Colors.blue,
                label: 'QR Code',
                labelBackgroundColor: AppColor.white,
                labelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 12.sp,
                  color: AppColor.black,
                ),
                child: Icon(
                  Icons.qr_code,
                  color: AppColor.white,
                  size: 24.sp,
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ReusableRichText(
                        richData: [
                          RichTextModel(
                            text: 'Hello, ',
                            fontSize: 26.sp,
                            fontWeight: FontWeight.w500,
                            textColor: Color(0xff252836),
                          ),
                          RichTextModel(
                            text: '${context.read<GlobalDataCubit>().userName}'.toTitleCase(),
                            textColor: AppColor.pinkText,
                            fontSize: 26.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      ShrinkButton(
                        child: Icon(
                          Feather.log_out,
                          color: AppColor.pinkButton,
                        ),
                        onPressed: () {
                          SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage()
                              .deleteSecureData('token')
                              .then((value) => GoRouter.of(context).go(AppRouteName.categorySectionRouteName));
                          context.read<HomeBloc>().stores?.clear();
                          context.read<DrawerCubit>().isHome = true;
                          context.read<DrawerCubit>().currentIndex = 0;
                        },
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ReusableText(
                      text: "Available ${_roleSuffix(context)} Tasks",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.poppins,
                      color: AppColor.black,
                    ),
                  ),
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
                    onFilterTap: () {
                      showCutterFiltter(context);
                    },
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Expanded(
                    child: CutterAvailableTasks(
                      onRefresh: () async {
                        return await loadMoreData(isRefresh: true);
                      },
                      oflineTasks: _offlineTasks.value,
                      controller: _oscontroller,
                      onlineTasks: _onlineTasks.value,
                      onAccept: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                        GoRouter.of(context).push(AppRouteName.cutterOngpingPage).whenComplete(
                            () => BlocProvider.of<CutterBloc>(context).add(CutterGetAllTasksEvent(page: 1)));
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  showCutterFiltter(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: false,
        useSafeArea: true,
        useRootNavigator: true,
        isDismissible: true,
        isScrollControlled: true,
        elevation: 5,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.w),
          topRight: Radius.circular(16.w),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        )),
        builder: (_) {
          return HookBuilder(builder: (context) {
            var _optionsSelected = useState<List<int>>([]);

            return Container(
              width: double.maxFinite,
              height: 400.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(bottom: 10.h, top: 16.h),
                    child: Center(
                      child: ReusableText(
                        text: "${_roleSuffix(context)} Filters",
                        fontFamily: AppFont.poppins,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff272728),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 8,
                    child: ListView.separated(
                      itemCount: optionList?.length ?? 0,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            if (index != 2) {
                              if (!_optionsSelected.value.contains(index)) {
                                _optionsSelected.value.add(index);
                                _optionsSelected.notifyListeners();
                              } else {
                                _optionsSelected.value.remove(index);
                                _optionsSelected.notifyListeners();
                              }
                            } else {
                              showWareHouseList(context);
                            }
                          },
                          child: Container(
                            width: double.maxFinite,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Checkbox(
                                    value: _optionsSelected.value.contains(index),
                                    activeColor: AppColor.pinkButton,
                                    side: BorderSide(width: 0.5.w, color: Colors.black),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5.w),
                                        side: BorderSide(width: 0.5.w, color: Colors.black)),
                                    onChanged: (value) {
                                      if (_optionsSelected.value.contains(index) == false) {
                                        _optionsSelected.value.add(index);
                                        _optionsSelected.notifyListeners();
                                      } else {
                                        _optionsSelected.value.remove(index);
                                        _optionsSelected.notifyListeners();
                                      }
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  flex: 8,
                                  child: ReusableText(
                                    text: optionList![index].title,
                                    fontSize: 16.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff272728),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: 0.h,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            flex: 1,
                            child: ReusableButton(
                              hight: 45.h,
                              isBoxDecoration: false,
                              elevation: WidgetStatePropertyAll(0),
                              buttonBackgroundColor: Colors.white,
                              onPressed: () {},
                              textColor: Color.fromARGB(90, 62, 62, 64),
                              borderSideColor: Color.fromARGB(90, 62, 62, 64),
                              text: "Reset",
                            )),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          flex: 1,
                          child: ReusableButton(
                            hight: 45.h,
                            isBoxDecoration: false,
                            elevation: WidgetStatePropertyAll(0),
                            onPressed: () {},
                            text: "Apply Filter",
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                ],
              ),
            );
          });
        });
  }

  showWareHouseList(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: false,
        useSafeArea: true,
        useRootNavigator: true,
        isDismissible: true,
        isScrollControlled: true,
        elevation: 5,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.w),
          topRight: Radius.circular(16.w),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        )),
        builder: (_) {
          return HookBuilder(builder: (context) {
            var _optionsSelected = useState<List<int>>([]);

            return Container(
              width: double.maxFinite,
              height: 350.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(bottom: 10.h, top: 16.h),
                    child: Center(
                      child: ReusableText(
                        text: "WareHouse",
                        fontFamily: AppFont.poppins,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff272728),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 8,
                    child: ListView.separated(
                      itemCount: wareHouseList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            if (!_optionsSelected.value.contains(index)) {
                              _optionsSelected.value.add(index);
                              _optionsSelected.notifyListeners();
                            } else {
                              _optionsSelected.value.remove(index);
                              _optionsSelected.notifyListeners();
                            }
                          },
                          child: Container(
                            width: double.maxFinite,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Checkbox(
                                    value: _optionsSelected.value.contains(index),
                                    activeColor: AppColor.pinkButton,
                                    side: BorderSide(width: 0.5.w, color: Colors.black),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5.w),
                                        side: BorderSide(width: 0.5.w, color: Colors.black)),
                                    onChanged: (value) {
                                      if (_optionsSelected.value.contains(index) == false) {
                                        _optionsSelected.value.add(index);
                                        _optionsSelected.notifyListeners();
                                      } else {
                                        _optionsSelected.value.remove(index);
                                        _optionsSelected.notifyListeners();
                                      }
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  flex: 8,
                                  child: ReusableText(
                                    text: wareHouseList[index].title,
                                    fontSize: 16.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff272728),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: 0.h,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            flex: 1,
                            child: ReusableButton(
                              hight: 45.h,
                              isBoxDecoration: false,
                              elevation: WidgetStatePropertyAll(0),
                              buttonBackgroundColor: Colors.white,
                              onPressed: () {},
                              textColor: Color.fromARGB(90, 62, 62, 64),
                              borderSideColor: Color.fromARGB(90, 62, 62, 64),
                              text: "Reset",
                            )),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          flex: 1,
                          child: ReusableButton(
                            hight: 45.h,
                            isBoxDecoration: false,
                            elevation: WidgetStatePropertyAll(0),
                            onPressed: () {},
                            text: "Apply Filter",
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                ],
              ),
            );
          });
        });
  }
}
