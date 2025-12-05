
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/3d_order/presentation/3d_order_page.dart';
import 'package:lovoj/3dmodel/presentation/my_model_viwer.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/drawer_menu/widget/designer_menu.dart';
import 'package:lovoj/drawer_menu/widget/drawer_logout_confirmation.dart';
import 'package:lovoj/drawer_menu/widget/fabric_menu.dart';
import 'package:lovoj/drawer_menu/widget/manager_menu.dart';
import 'package:lovoj/drawer_menu/widget/sales_menu.dart';
import 'package:lovoj/filter/bloc/filter_bloc.dart';
import 'package:lovoj/filter/bloc/filter_event.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/hidden_drawer/mock_data/screen_list.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class DrawerMenuOptionWidget extends HookWidget {
  final String storeType;
  final String role;
  DrawerMenuOptionWidget({super.key, required this.storeType, required this.role});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    void handlePageSwitch(int index) {
      switch (index) {
        case 0:
          if (!context.read<DrawerCubit>().isHome) {
            context.read<DrawerCubit>().isHome = true;
            context.read<DrawerCubit>().currentIndex = 0;
          } else {
            context.read<DrawerCubit>().isHome = false;
            context.read<DrawerCubit>().currentIndex = 1;
            context.read<DrawerCubit>().openDrawerHomeCubit();
          }
          break;
        case 1:
          context.read<DrawerCubit>().isHome = false;
          context.read<DrawerCubit>().currentIndex = 2;
          break;
        case 2:
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => ThreeDModelViewer()));
          break;
        case 3:
          context.read<DrawerCubit>().isHome = false;
          context.read<DrawerCubit>().currentIndex = 5;
          break;
        case 4:
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => ThreeDOrderPOage()));
          // context.read<DrawerCubit>().isHome = false;
          // context.read<DrawerCubit>().currentIndex = 5;
          break;

        case 5:
          // My Orders -> original list page in hidden drawer at index 6
          context.read<DrawerCubit>().isHome = false;
          context.read<DrawerCubit>().currentIndex = 6;
          break;
        case 6:
          // New My Order -> open old list page (which navigates to details)
          context.read<DrawerCubit>().isHome = false;
          context.read<DrawerCubit>().currentIndex = 9;
          break;
        case 7:
          // Settings page index in designerScreens is 8
          context.read<DrawerCubit>().isHome = false;
          context.read<DrawerCubit>().currentIndex = 8;
          break;
        case 8:
          // Logout
          Logout.showLogoutConfirmationPopup(context);
          break;
        // case 6:
        //   context.read<DrawerCubit>().isHome = false;
        //   context.read<DrawerCubit>().isOpenDrawer = false;

        //   context.read<DrawerCubit>().currentIndex = 9;
        //   break;
        default:
      }
    }

    return SizedBox(
      height: tablet.value ? 780.h : 580.h,
      child: storeType == 'designer'
          ? role == 'admin'
              ? DesignerMenu(
                  onMenuTap: (index) async {
                    if (pageChangable()) {
                      BlocProvider.of<DrawerCubit>(context).closeDrawerCubit();
                      handlePageSwitch(index);
                    } else {
                      bool? isDiscard = await discardOrderAlert(context);
                      if (isDiscard == true) {
                        context.read<DrawerCubit>().isOpenDrawer = false;
                        context.read<DrawerCubit>().closeDrawerCubit();
                        handlePageSwitch(index);
                      }
                    }
                  },
                )
              : role == 'sales'
                  ? SalesMenu(
                      onMenuTap: (index) {
                        context.read<DrawerCubit>().isOpenDrawer = false;
                        context.read<DrawerCubit>().closeDrawerCubit();

                        switch (index) {
                          case 0:
                            if (!context.read<DrawerCubit>().isHome) {
                              context.read<DrawerCubit>().isHome = true;
                              context.read<DrawerCubit>().currentIndex = 0;
                            } else {
                              BlocProvider.of<FilterBloc>(context).add(FilterProductEvent());
                              context.read<DrawerCubit>().isHome = false;
                              context.read<DrawerCubit>().currentIndex = 1;
                              context.read<DrawerCubit>().openDrawerHomeCubit();
                            }
                            break;

                          case 1:
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => ThreeDModelViewer()));
                            break;
                          case 2:
                            context.read<DrawerCubit>().isHome = false;
                            context.read<DrawerCubit>().currentIndex = 4;
                            break;
                          case 3:
                            context.read<DrawerCubit>().isHome = false;
                            context.read<DrawerCubit>().currentIndex = 5;
                            break;
                          // case 4:
                          //   context.read<DrawerCubit>().isHome = false;
                          //   context.read<DrawerCubit>().currentIndex = 6;
                          //   break;

                          // case 5:
                          //   context.read<DrawerCubit>().isHome = false;
                          //   context.read<DrawerCubit>().isOpenDrawer = false;

                          //   context.read<DrawerCubit>().currentIndex = 7;
                          //   break;
                          case 4:
                            Logout.showLogoutConfirmationPopup(context);
                            break;
                          default:
                        }
                      },
                    )
                  : role == 'manager'
                      ? ManagerMenu(
                          onMenuTap: (index) {
                            context.read<DrawerCubit>().isOpenDrawer = false;
                            context.read<DrawerCubit>().closeDrawerCubit();
                            switch (index) {
                              case 0:
                                if (!context.read<DrawerCubit>().isHome) {
                                  context.read<DrawerCubit>().isHome = true;
                                  context.read<DrawerCubit>().currentIndex = 0;
                                } else {
                                  BlocProvider.of<FilterBloc>(context).add(FilterProductEvent());
                                  context.read<DrawerCubit>().isHome = false;
                                  context.read<DrawerCubit>().currentIndex = 1;
                                  context.read<DrawerCubit>().openDrawerHomeCubit();
                                }
                                break;
                              case 1:
                                context.read<DrawerCubit>().isHome = false;
                                context.read<DrawerCubit>().currentIndex = 2;
                                break;
                              case 2:
                                Navigator.of(context)
                                    .push(MaterialPageRoute(builder: (context) => ThreeDModelViewer()));
                                break;
                              case 3:
                                context.read<DrawerCubit>().isHome = false;
                                context.read<DrawerCubit>().currentIndex = 5;
                                break;
                              case 4:
                                context.read<DrawerCubit>().isHome = false;
                                context.read<DrawerCubit>().currentIndex = 6;
                                break;
                              // case 5:
                              //   context.read<DrawerCubit>().isHome = false;
                              //   context.read<DrawerCubit>().currentIndex = 7;
                              //   break;

                              // case 5:
                              //   context.read<DrawerCubit>().isHome = false;
                              //   context.read<DrawerCubit>().isOpenDrawer = false;

                              //   context.read<DrawerCubit>().currentIndex = 9;
                              //   break;
                              case 5:
                                Logout.showLogoutConfirmationPopup(context);
                                break;
                              default:
                            }
                          },
                        )
                      : Container()
          : FabricMenu(
              onMenuTap: (index) {
                context.read<DrawerCubit>().closeDrawerCubit();
                context.read<DrawerCubit>().isOpenDrawer = false;
                switch (index) {
                  case 0:
                    context.read<DrawerCubit>().isHome = !context.read<DrawerCubit>().isHome;
                    // if (!context.read<DrawerCubit>().isHome) {
                    //   context.read<DrawerCubit>().currentIndex = 1;
                    // } else {
                    context.read<DrawerCubit>().currentIndex = 0;
                    // }
                    break;
                  case 1:
                    context.read<DrawerCubit>().isHome = false;
                    context.read<DrawerCubit>().currentIndex = 1;
                    break;
                  case 2:
                    context.read<DrawerCubit>().isHome = false;
                    context.read<DrawerCubit>().currentIndex = 2;
                    break;
                  case 3:
                    context.push(AppRouteName.fabricSettingPageRouteName);
                    // context.read<DrawerCubit>().isHome = false;
                    // context.read<DrawerCubit>().currentIndex = 3;
                    break;
                  case 4:
                    // context.push(AppRouteName.listedUserRouteName);
                    context.read<DrawerCubit>().isHome = false;
                    context.read<DrawerCubit>().currentIndex = 4;
                    break;
                  case 5:
                    context.read<DrawerCubit>().isHome = false;
                    context.read<DrawerCubit>().currentIndex = 5;
                    break;
                  case 6:
                    // context.push(AppRouteName.customerListpage);
                    context.read<DrawerCubit>().isHome = false;
                    context.read<DrawerCubit>().currentIndex = 6;
                    break;
                  case 7:
                    context.push(AppRouteName.helpPage);
                    // context.read<DrawerCubit>().isHome = false;
                    // context.read<DrawerCubit>().currentIndex = 7;

                    break;
                  case 8:
                    Logout.showLogoutConfirmationPopup(context);
                    // context.read<DrawerCubit>().isHome = false;
                    // context.read<DrawerCubit>().currentIndex = 8;
                    break;

                  // case 10:
                  //   Logout.showLogoutConfirmationPopup(context);
                  // break;
                  default:
                }
              },
            ),
    );
  }
}
