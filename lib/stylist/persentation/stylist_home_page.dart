import 'dart:async';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_images/app_images.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/app/app_tab/reusable_botom_nav.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/app/use_geolocation/use_geo_location.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/persentation/stylist_3d_view_page.dart';
import 'package:lovoj/stylist/persentation/stylist_appointment_history_page.dart';
import 'package:lovoj/stylist/persentation/stylist_orders_page.dart';
import 'package:lovoj/stylist/persentation/stylist_settings_page.dart';
import 'package:lovoj/stylist/widget/stylist_appointement_view_page.dart';

ValueNotifier<Position?> currentUserLocation = ValueNotifier<Position?>(null);
ValueNotifier<String?> activeOrder = ValueNotifier<String?>(null);

class StylistHomePage extends HookWidget {
  const StylistHomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final socket = useMemoized(() => LovojSocket(baseUrl: ApiUrls.stylistSocketUrl));
    var appointmentList = useState<StylistAssignedAppointments?>(null);
    var activeAppointment = useListenable(activeOrder);
    var joinedStream = useStream(socket.listen('joined'));
    var locationStream = useStream(socket.listen('location-update'));
    var isLoading = useState<bool>(false);
    var currentIndex = useState<int>(0);

    Future<void> _getLocation() async {
      final Position? current = await GeoLocationInstance().getCurrentPosition(context,
          desiredAccuracy: LocationAccuracy.bestForNavigation,
          forceAndroidLocationManager: Platform.isAndroid ? true : false,
          timeLimit: Duration(seconds: 3));

      try {
        currentUserLocation.value = current;
        currentUserLocation.notifyListeners();
      } catch (e) {
        debugPrint("Error Loading Current Location");
      }
    }

    Future<void> _getPositionStream() async {
      const LocationSettings locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
      );

      await GeoLocationInstance().getPositionStream(context, locationSettings: locationSettings).then((event) {
        event.listen((postion) {
          debugPrint("Live Position $postion");
          try {
            currentUserLocation.value = postion;
            currentUserLocation.notifyListeners();
          } catch (e) {
            debugPrint("Error Loading Current Location");
          }

          try {
            if (activeAppointment.value != null &&
                appointmentList.value != null &&
                (appointmentList.value!.currentAppointments?.length ?? 0) > 0 &&
                context.read<GlobalDataCubit>().loginModel != null &&
                context.read<GlobalDataCubit>().loginModel!.user != null) {
              int currentOrderIndex =
                  appointmentList.value!.currentAppointments!.indexWhere((e) => e.id == activeAppointment.value);
              if (currentOrderIndex > -1) {
                if (appointmentList.value!.currentAppointments![currentOrderIndex].status == 'started') {
                  socket.emit('location-update', {
                    "stylist_id": context.read<GlobalDataCubit>().loginModel!.user!.id,
                    "location": {
                      "type": "point",
                      "coordinates": [
                        currentUserLocation.value?.latitude ?? 0,
                        currentUserLocation.value?.longitude ?? 0
                      ]
                    }
                  });
                }
              }
            }
          } catch (e) {
            debugPrint("Error Loading Current Location");
          }
        });
      });
    }

    Future<void> getAppointments() async {
      BlocProvider.of<StylistBloc>(context).add(StylistAppointmentListEvent());
    }

    useEffect(() {
      Future.microtask(() {
        if (context.read<GlobalDataCubit>().loginModel != null &&
            context.read<GlobalDataCubit>().loginModel!.user != null) {
          // Join only when not joined already
          socket.emit('stylist-join', {'stylist_id': context.read<GlobalDataCubit>().loginModel!.user!.id});
        }
        isLoading.value = true;
        Future.wait([_getPositionStream(), _getLocation(), getAppointments()]);
      });
      return () {
        if (socket.isConnected()) {
          socket.dispose();
        }
      };
    }, []);

    useEffect(() {
      debugPrint("Joined--> ${joinedStream.data}");

      return null;
    }, [joinedStream.data]);
    useEffect(() {
      debugPrint("Location Update--> ${locationStream.data}");
      return null;
    }, [locationStream.data]);

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        centerTitle: false,
        shadowColor: currentIndex.value != 0 ? Colors.black.withValues(alpha: 0.3) : Colors.transparent,
        leadingWidth: 75.w,
        leading: Padding(
          padding: EdgeInsets.only(
            bottom: 5.h,
          ),
          child: CircleAvatar(
            radius: 30.r,
            backgroundColor: AppColor.pinkButton,
            foregroundImage: context.read<GlobalDataCubit>().loginModel!.user!.profile_image_url == null
                ? AssetImage(AppImages.beauty) as ImageProvider
                : CachedNetworkImageProvider(
                    context.read<GlobalDataCubit>().loginModel!.user!.profile_image_url ?? '',
                  ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReusableText(
              text: context.read<GlobalDataCubit>().userName ?? 'Guest',
              fontSize: ScreenUtil().setSp(16),
              fontWeight: FontWeight.w600,
              color: Color(0xff252836),
            ),
            ReusableText(
              text: 'Stylist',
              fontSize: ScreenUtil().setSp(11),
              fontWeight: FontWeight.w400,
              color: AppColor.pinkText,
            ),
          ],
        ),
        actions: [
          ShrinkButton(
            child: Icon(
              Feather.refresh_ccw,
              color: AppColor.pinkButton,
              size: 24.sp,
            ),
            onPressed: () {
              Future.wait([
                _getPositionStream(),
                _getLocation(),
                getAppointments(),
              ]);
            },
          ),
          SizedBox(
            width: 20.w,
          ),
          ShrinkButton(
            child: Icon(
              Feather.log_out,
              color: AppColor.pinkButton,
              size: 24.sp,
            ),
            onPressed: () {
              SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
              SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
              SecureStorage().deleteSecureData(StorageKey.TOKEN).then((value) {
                context.read<HomeBloc>().stores?.clear();
                context.read<GlobalDataCubit>().clear();
                context.read<DrawerCubit>().isHome = true;
                context.read<DrawerCubit>().currentIndex = 0;
                QuickOrderFormState().clearALl();
                GoRouter.of(context).go(AppRouteName.categorySectionRouteName);
              });
            },
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          showExitPopup(context).then((yes) {
            if (yes) {
              currentUserLocation.dispose();
            }
          });
        },
        child: SizedBox(
          width: double.maxFinite,
          height: double.maxFinite,
          child: Stack(
            children: [
              Positioned.fill(
                child: ReusableImage(
                  assetsImageName: PngImages.stylistBack,
                  reusableImageType: ReusableImageType.Assets,
                  width: 40.w,
                  height: 40.w,
                  boxFit: BoxFit.cover,
                ),
              ),
              SafeArea(
                child: BlocConsumer<StylistBloc, StylistState>(
                  listener: (context, state) {
                    if (state is StylistAppointmentListState) {
                      isLoading.value = false;
                      appointmentList.value = state.appointmtents;
                      appointmentList.notifyListeners();
                      try {
                        if (appointmentList.value != null &&
                            (appointmentList.value!.currentAppointments?.length ?? 0) > 0) {
                          // Re-arrange array to push started array to the top
                          List<Appointment> tempStartedAppointememnt = List.from(appointmentList
                              .value!.currentAppointments!
                              .where((e) => e.status == "started" || e.status == 'reached')
                              .toList());
                          List<Appointment> tempRestAppointememnt = List.from(appointmentList
                              .value!.currentAppointments!
                              .where((e) => e.status != "started" && e.status != 'reached')
                              .toList());
                          appointmentList.value!.currentAppointments = [
                            ...tempStartedAppointememnt,
                            ...tempRestAppointememnt
                          ];
                          appointmentList.notifyListeners();
                          activeAppointment.value = appointmentList.value!.currentAppointments!
                              .where((e) => e.status == "started" || e.status == 'reached')
                              .firstOrNull
                              ?.id;
                          activeAppointment.notifyListeners();
                        }
                      } catch (e) {
                        debugPrint("Error Getting Active $e");
                      }
                    }
                  },
                  builder: (context, state) {
                    return IndexedStack(
                      index: currentIndex.value,
                      children: [
                        StylistAppointMentView(
                          socket: socket,
                          state: state,
                          isLoading: isLoading.value,
                          appointments: appointmentList.value,
                          onSocketStream: (appointment) {
                            if (appointment.stylistData!.id == context.read<GlobalDataCubit>().loginModel!.user!.id &&
                                DateTime.parse(appointment.startTime ?? DateTime.now().toString()).day ==
                                    DateTime.now().day) {
                              if (appointmentList.value != null && appointmentList.value!.currentAppointments != null) {
                                appointmentList.value!.currentAppointments!.add(appointment);
                              }
                            } else {
                              if (appointmentList.value != null && appointmentList.value!.futureAppointments != null) {
                                appointmentList.value!.futureAppointments!.add(appointment);
                              }
                            }
                            List<Appointment> tempStartedAppointememnt = List.from(appointmentList
                                .value!.currentAppointments!
                                .where((e) => e.status == "started" || e.status == 'reached')
                                .toList());
                            List<Appointment> tempRestAppointememnt = List.from(appointmentList
                                .value!.currentAppointments!
                                .where((e) => e.status != "started" && e.status != 'reached')
                                .toList());
                            appointmentList.value!.currentAppointments = [
                              ...tempStartedAppointememnt,
                              ...tempRestAppointememnt
                            ];
                            appointmentList.notifyListeners();
                            activeAppointment.value = appointmentList.value!.currentAppointments!
                                .where((e) => e.status == "started" || e.status == 'reached')
                                .firstOrNull
                                ?.id;
                            activeAppointment.notifyListeners();
                          },
                        ),
                        StylistAppointmentHistory(
                          state: state,
                          isLoading: isLoading.value,
                          appointments: appointmentList.value,
                        ),
                        // Space for 3D View
                        SizedBox(),
                        StylistOrderFragment(),
                        StylistSettingFragment(),
                      ],
                    );
                  },
                ),
              ),
              Positioned(
                bottom: 20.h,
                left: 10.w,
                right: 10.w,
                child: ReusableBottomNavigation(
                  height: 65.h,
                  onTap: (index) {
                    if (index == -1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Stylist3DViewFragment(),
                        ),
                      );
                      return;
                    }
                    currentIndex.value = index;
                  },
                  currentIndex: currentIndex.value,
                  centerButtonSize: 60.w,
                  items: [
                    ReusableBottomNavItem(
                      icon: Icon(
                        Feather.home,
                        size: 20.sp,
                      ),
                      label: 'Home',
                    ),
                    ReusableBottomNavItem(
                      icon: Icon(
                        Ionicons.receipt_outline,
                        size: 20.sp,
                      ),
                      label: 'History',
                    ),
                    ReusableBottomNavItem(
                      icon: Container(
                        width: 60.w,
                        height: 60.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.pinkButton,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 10.r,
                              offset: Offset(0, -5.h),
                            ),
                          ],
                        ),
                        child: Icon(
                          MaterialCommunityIcons.rotate_3d,
                          size: 32.sp,
                          color: Colors.white,
                        ),
                      ),
                      label: '',
                      isDocked: true,
                    ),
                    ReusableBottomNavItem(
                      icon: Icon(
                        Feather.shopping_bag,
                        size: 20.sp,
                      ),
                      label: 'Orders',
                    ),
                    ReusableBottomNavItem(
                      icon: Icon(
                        AntDesign.setting,
                        size: 20.sp,
                      ),
                      label: 'Settings',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
