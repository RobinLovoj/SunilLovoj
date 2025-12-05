import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/cutter/mock_data/cutter_mock_data.dart';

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
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_event.dart';
import 'package:lovoj/stitiching/bloc/stitching_state.dart';
import 'package:lovoj/stitiching/model/stitching_alteration_response_model.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';
import 'package:lovoj/stitiching/presentation/stitching_avaialble_alteration_task.dart';
import 'package:lovoj/stitiching/presentation/stitching_avaialble_task.dart';

class StitchingPage extends HookWidget {
  final List<CutterFiltterItem>? optionList;
  StitchingPage({
    this.optionList,
  });

  @override
  Widget build(BuildContext context) {
    final _scaffoldKey = useMemoized(() => GlobalKey<ScaffoldState>());
    final _customcontroller = useScrollController();
    final _alterationcontroller = useScrollController();
    var _custompage = useState<int>(1);
    var _alterationpage = useState<int>(1);
    var _selectedIndex = useState<int>(0);
    var _offlineAlterationTasks = useState<List<List<OfflineNotAssignedProductDatum>>>([]);
    var _offlineTasks = useState<List<List<IneNotAssignedProductDatum>>>([]);
    var _onlineTasks = useState<List<List<IneNotAssignedProductDatum>>>([]);

    Future<void> loadCustomProducts({bool isRefresh = false}) async {
      if (isRefresh) {
        BlocProvider.of<StitchingBloc>(context).add(StitchingGetAvailableTaskEvet(page: 1));
        _custompage.value = 1;
      } else {
        _custompage.value++;
        BlocProvider.of<StitchingBloc>(context).add(StitchingGetAvailableTaskEvet(page: _custompage.value));
      }
    }

    Future<void> loadAlterationData({bool isRefresh = false}) async {
      if (isRefresh) {
        BlocProvider.of<StitchingBloc>(context).add(StitchingAlterationGetAllTaskEvent(page: 1));

        _alterationpage.value = 1;
      } else {
        _alterationpage.value++;
        BlocProvider.of<StitchingBloc>(context).add(StitchingAlterationGetAllTaskEvent(page: _alterationpage.value));
      }
    }

    useEffect(() {
      loadCustomProducts(isRefresh: true);
      loadAlterationData(isRefresh: true);
      return () {};
    }, []);

    return Scaffold(
      backgroundColor: Colors.white,
      // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      // floatingActionButton: SpeedDial(
      //   backgroundColor: AppColor.pinkButton,
      //   overlayColor: AppColor.black,
      //   overlayOpacity: 0.5,
      //   animatedIcon: AnimatedIcons.menu_close,
      //   children: [
      //     SpeedDialChild(
      //       onTap: () {
      //         GoRouter.of(context).push(AppRouteName.stitchingCompletedPage).whenComplete(() {
      //           loadCustomProducts(isRefresh: true);
      //           loadAlterationData(isRefresh: true);
      //         });
      //       },
      //       backgroundColor: Colors.green,
      //       label: 'Completed',
      //       labelBackgroundColor: AppColor.white,
      //       labelStyle: TextStyle(
      //         fontFamily: AppFont.poppins,
      //         fontSize: 12.sp,
      //         color: AppColor.black,
      //       ),
      //       child: Icon(
      //         Icons.task_alt,
      //         color: AppColor.white,
      //         size: 24.sp,
      //       ),
      //     ),
      //     SpeedDialChild(
      //       onTap: () {
      //         GoRouter.of(context).push(AppRouteName.stitchingOnGoingPage).whenComplete(() {
      //           loadCustomProducts(isRefresh: true);
      //           loadAlterationData(isRefresh: true);
      //         });
      //       },
      //       backgroundColor: Color(0xffFFAB07),
      //       label: 'On-Going',
      //       labelBackgroundColor: AppColor.white,
      //       labelStyle: TextStyle(
      //         fontFamily: AppFont.poppins,
      //         fontSize: 12.sp,
      //         color: AppColor.black,
      //       ),
      //       child: Icon(
      //         Entypo.cycle,
      //         color: AppColor.white,
      //         size: 24.sp,
      //       ),
      //     ),
      //   ],
      // ),

      body: BlocConsumer<StitchingBloc, StitchingState>(listener: (context, state) {
        if (state is StitchingGetAvailableState && state.data.pageNumber != null) {
          if (state.data.pageNumber == 1) {
            _offlineTasks.value.clear();
            _onlineTasks.value.clear();
            if (state.data.offlineNotAssignedProductData!.isNotEmpty) {
              _offlineTasks.value = state.data.offlineNotAssignedProductData ?? [];
              _offlineTasks.notifyListeners();
            }
            if (state.data.onineNotAssignedProductData!.isNotEmpty) {
              _onlineTasks.value = state.data.onineNotAssignedProductData ?? [];
              _onlineTasks.notifyListeners();
            }
          } else {
            if (state.data.offlineNotAssignedProductData!.isNotEmpty) {
              _offlineTasks.value.addAll(state.data.offlineNotAssignedProductData ?? []);
              _offlineTasks.notifyListeners();
            }
            if (state.data.onineNotAssignedProductData!.isNotEmpty) {
              _onlineTasks.value.addAll(state.data.onineNotAssignedProductData ?? []);
              _onlineTasks.notifyListeners();
            }
          }
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            _customcontroller.addListener(() {
              if (_customcontroller.position.pixels >= _customcontroller.position.maxScrollExtent - 200) {
                if ((state.data.totalPages ?? 0) > (state.data.pageNumber ?? 0) &&
                    (state.data.totalPages ?? 0) != (state.data.pageNumber ?? 0)) {
                  loadCustomProducts();
                }
              }
            });
          });
        }

        if (state is StitchingAlterationAllTaskState && state.allAlterationTaskData.pageNumber != null) {
          _alterationpage.value = state.allAlterationTaskData.pageNumber ?? 0;
          if (state.allAlterationTaskData.pageNumber == 1) {
            _offlineAlterationTasks.value.clear();
            if (state.allAlterationTaskData.offlineNotAssignedProductData!.isNotEmpty) {
              _offlineAlterationTasks.value = state.allAlterationTaskData.offlineNotAssignedProductData ?? [];
              _offlineAlterationTasks.notifyListeners();
            }
          } else {
            if (state.allAlterationTaskData.offlineNotAssignedProductData!.isNotEmpty) {
              _offlineAlterationTasks.value.addAll(state.allAlterationTaskData.offlineNotAssignedProductData ?? []);
              _offlineAlterationTasks.notifyListeners();
            }
          }
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            _alterationcontroller.addListener(() {
              if (_alterationcontroller.position.pixels >= _alterationcontroller.position.maxScrollExtent) {
                if ((state.allAlterationTaskData.totalPages ?? 0) > _alterationpage.value &&
                    (state.allAlterationTaskData.totalPages ?? 0) != _alterationpage.value) {
                  loadAlterationData();
                }
              }
            });
          });
        }
      }, builder: (context, state) {
        Widget _buildSidebarItem({
          required IconData icon,
          required String title,
          required Color color,
          required VoidCallback onTap,
        }) {
          return ListTile(
            leading: Icon(icon, color: color, size: 24.sp),
            title: ReusableText(
              text: title,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.black,
            ),
            onTap: onTap,
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
          );
        }

        Widget _buildLeftSidebar() {
          return Drawer(
            elevation: 0,
            clipBehavior: Clip.none,
            width: 250.w,
            backgroundColor: AppColor.white,
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      DrawerHeader(
                        decoration: BoxDecoration(
                          color: AppColor.pinkButton,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ReusableText(
                              text: "Stitching",
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColor.white,
                            ),
                            SizedBox(height: 5.h),
                          ],
                        ),
                      ),
                      _buildSidebarItem(
                        icon: Icons.home,
                        title: 'Home',
                        color: AppColor.pinkButton,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      Divider(height: 20.h, color: AppColor.greyText),
                      _buildSidebarItem(
                        icon: Entypo.list,
                        title: 'All Task',
                        color: AppColor.pinkButton,
                        onTap: () {
                          Navigator.pop(context);
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => MtAllTaskHomePage(),
                          //   ),
                          // );
                        },
                      ),
                      Divider(height: 20.h, color: AppColor.greyText),
                      _buildSidebarItem(
                        icon: Entypo.cycle,
                        title: 'On-Going Tasks',
                        color: Color(0xffFFAB07),
                        onTap: () {
                          GoRouter.of(context).push(AppRouteName.stitchingOnGoingPage).whenComplete(() {
                            loadCustomProducts(isRefresh: true);
                            loadAlterationData(isRefresh: true);
                          });
                        },
                      ),
                      _buildSidebarItem(
                        icon: Icons.task_alt,
                        title: 'Completed Tasks',
                        color: Colors.green,
                        onTap: () {
                          GoRouter.of(context).push(AppRouteName.stitchingCompletedPage).whenComplete(() {
                            loadCustomProducts(isRefresh: true);
                            loadAlterationData(isRefresh: true);
                          });
                        },
                      ),
                      SizedBox(height: 20.h),
                      Divider(height: 20.h, color: AppColor.greyText),
                      _buildSidebarItem(
                        icon: Feather.log_out,
                        title: 'Logout',
                        color: AppColor.pinkButton,
                        onTap: () {
                          Navigator.pop(context);
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                          SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                          context.read<HomeBloc>().stores?.clear();
                          context.read<DrawerCubit>().isHome = true;
                          context.read<DrawerCubit>().currentIndex = 0;
                          SecureStorage()
                              .deleteSecureData('token')
                              .then((value) => context.go(AppRouteName.categorySectionRouteName));
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.white,
          drawer: _buildLeftSidebar(),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(Icons.menu, color: AppColor.pinkButton),
                        onPressed: () {
                          _scaffoldKey.currentState?.openDrawer();
                        },
                      ),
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
                      SizedBox(),
                      // ShrinkButton(
                      //   child: Icon(
                      //     Feather.log_out,
                      //     color: AppColor.pinkButton,
                      //   ),
                      //   onPressed: () {
                      //     SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                      //     SecureStorage()
                      //         .deleteSecureData('token')
                      //         .then((value) => GoRouter.of(context).go(AppRouteName.categorySectionRouteName));
                      //     context.read<HomeBloc>().stores?.clear();
                      //     context.read<DrawerCubit>().isHome = true;
                      //     context.read<DrawerCubit>().currentIndex = 0;
                      //   },
                      // )
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ReusableText(
                      text: "Available Stitching Tasks",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.poppins,
                      color: AppColor.black,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  // ReusableSearchBox(
                  //   searchHint: 'Search',
                  //   borderRadius: 8.r,
                  //   borderColor: Color(0xff636363),
                  //   isFilter: true,
                  //   onFilterTap: () {},
                  //   onSearchTap: (query) {},
                  //   onSearchQuery: (value) {},
                  // ),
                  // SizedBox(
                  //   height: 15.h,
                  // ),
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
                    flex: 7,
                    child: _selectedIndex.value == 0
                        ? StitchingAvaialbleTask(
                            onRefresh: () async {
                              return await loadCustomProducts(isRefresh: true);
                            },
                            oflineTasks: _offlineTasks.value,
                            onlineTasks: _onlineTasks.value,
                            controller: _customcontroller,
                            onAccept: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                              context
                                  .push(AppRouteName.stitchingOnGoingPage)
                                  .whenComplete(() => loadCustomProducts(isRefresh: true));
                            },
                          )
                        : StitchingAlterationAvaialbleTask(
                            onRefresh: () async {
                              return await loadAlterationData(isRefresh: true);
                            },
                            offlineNotAssignedProductData: _offlineAlterationTasks.value,
                            controller: _alterationcontroller,
                            onAccept: (itemIndex, productIndex, orderInfoIndex, isOnline) {
                              context
                                  .push(AppRouteName.stitchingOnGoingPage)
                                  .whenComplete(() => loadAlterationData(isRefresh: true));
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
