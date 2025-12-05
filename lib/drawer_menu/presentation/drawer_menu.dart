import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_images/app_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/drawer_menu/widget/drawer_menu_option_widget.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_state.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class DrawerMenu extends HookWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final globalDataCubit = useMemoized(() => context.read<GlobalDataCubit>(), []);
    final drawerCubit = useMemoized(() => context.read<DrawerCubit>(), []);
    final profileBloc = useMemoized(() => sl<ProfileBloc>(), []);

    final userInfo =
        useMemoized(() => _getUserInfo(globalDataCubit), [globalDataCubit.storeImage, globalDataCubit.storeType]);
    final screenSize = useMemoized(() => MediaQuery.of(context).size, []);
    final tablet = useListenable(isTablet);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          profileBloc.add(CompleteProfileEvent(context: context));
        }
      });
      return null;
    }, []);

    return BlocConsumer<DrawerCubit, DrawerOpenState>(
      listenWhen: (previous, current) => previous.isOpenDrawer != current.isOpenDrawer,
      listener: (context, state) {},
      buildWhen: (previous, current) => previous.isOpenDrawer != current.isOpenDrawer,
      builder: (context, drawerState) {
        return Stack(
          children: [
            _buildMainContent(
              context,
              drawerState,
              userInfo,
              screenSize,
              globalDataCubit,
              drawerCubit,
              tablet.value,
            ),
            _buildLogoOverlay(tablet.value),
          ],
        );
      },
    );
  }

  UserInfoModel _getUserInfo(GlobalDataCubit globalDataCubit) {
    final loginModel = globalDataCubit.loginModel;
    final user = loginModel?.user;
    final worker = loginModel?.worker;

    return UserInfoModel(
      storeType: (user?.storeType ?? worker?.storeType)?.trim().toLowerCase() ?? '',
      role: user?.role ?? worker?.role ?? 'admin',
      storeImage: globalDataCubit.storeImage,
      storeNumber: globalDataCubit.storeNumber ?? '',
    );
  }

  Widget _buildMainContent(
    BuildContext context,
    DrawerOpenState drawerState,
    UserInfoModel userInfo,
    Size screenSize,
    GlobalDataCubit globalDataCubit,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return SizedBox(
      width: double.maxFinite,
      height: double.maxFinite,
      child: Wrap(
        alignment: WrapAlignment.start,
        runAlignment: WrapAlignment.spaceEvenly,
        crossAxisAlignment: WrapCrossAlignment.start,
        runSpacing: ScreenUtil().setWidth(7.5),
        spacing: ScreenUtil().setWidth(4),
        children: [
          _buildUserProfile(context, drawerState, userInfo, drawerCubit, isTablet),
          SizedBox(height: ScreenUtil().setHeight(20)),
          DrawerMenuOptionWidget(
            role: userInfo.role,
            storeType: userInfo.storeType.isNotEmpty ? userInfo.storeType : 'Designer',
          ),
          SizedBox(height: ScreenUtil().setHeight(40)),
        ],
      ),
    );
  }

  Widget _buildUserProfile(
    BuildContext context,
    DrawerOpenState drawerState,
    UserInfoModel userInfo,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return Padding(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(40)),
      child: ListTile(
        minVerticalPadding: 0,
        leading: _buildProfileAvatar(context, userInfo, drawerCubit, isTablet),
        title: ReusableText(
          text: userInfo.storeType.toCapitalized(),
          fontSize: isTablet ? 20.sp : 16.sp,
          fontWeight: FontWeight.w600,
          color: const Color(0xff252836),
        ),
        subtitle: _buildProfileSubtitle(userInfo, isTablet),
        trailing: _buildCloseButton(drawerState, drawerCubit, isTablet),
      ),
    );
  }

  Widget _buildProfileAvatar(
    BuildContext context,
    UserInfoModel userInfo,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return GestureDetector(
      onTap: () {
        drawerCubit.closeDrawerCubit();
        context.push(AppRouteName.myProfileRouteName);
      },
      child: CircleAvatar(
        radius: isTablet ? 45.r : 30.r,
        backgroundColor: AppColor.pinkButton,
        foregroundImage: _getProfileImage(userInfo.storeImage, isTablet),
      ),
    );
  }

  ImageProvider? _getProfileImage(String? storeImage, bool isTablet) {
    if (storeImage == null || storeImage.isEmpty) {
      return AssetImage(AppImages.beauty);
    }

    return CachedNetworkImageProvider(
      storeImage,
      maxWidth: isTablet ? 160 : 130,
      maxHeight: isTablet ? 160 : 130,
    );
  }

  Widget _buildProfileSubtitle(UserInfoModel userInfo, bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: userInfo.storeNumber,
          fontSize: isTablet ? 14.sp : 10.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xff666666),
        ),
      ],
    );
  }

  Widget _buildCloseButton(
    DrawerOpenState drawerState,
    DrawerCubit drawerCubit,
    bool isTablet,
  ) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColor.pinkButtonShadowColor,
            blurRadius: 60.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _toggleDrawer(drawerState, drawerCubit),
        child: Icon(
          MaterialIcons.cancel,
          color: AppColor.pinkButton,
          size: isTablet ? 28.sp : 24.sp,
        ),
      ),
    );
  }

  void _toggleDrawer(DrawerOpenState drawerState, DrawerCubit drawerCubit) {
    if (drawerState.isOpenDrawer) {
      drawerCubit.closeDrawerCubit();
    } else {
      drawerCubit.openDrawerCubit();
    }
  }

  Widget _buildLogoOverlay(bool isTablet) {
    return Positioned(
      bottom: 0,
      right: 0,
      child: SizedBox(
        width: isTablet ? 263.w : 163.w,
        height: isTablet ? 229.h : 129.h,
        child: SvgPicture.asset(
          SvgImages.lovojLogo,
          fit: BoxFit.none,
          width: isTablet ? 263.w : 163.w,
          height: isTablet ? 229.h : 129.h,
        ),
      ),
    );
  }
}

class UserInfoModel {
  final String storeType;
  final String role;
  final String? storeImage;
  final String storeNumber;

  const UserInfoModel({
    required this.storeType,
    required this.role,
    this.storeImage,
    required this.storeNumber,
  });
}
