import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/edit_profile_event.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/profile/state/business_profile_state.dart';
import 'package:lovoj/profile/state/complete_profile_state.dart';
import 'package:lovoj/profile/state/personal_profile_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class MyProfilePage extends HookWidget {
  const MyProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    var _profile = useState<ProfileModel>(ProfileModel());
    var _selectedImage = useState<String>("");
    final tablet = useListenable(isTablet);
    int profileStatus() {
      int status = 0;
      if ((_profile.value.personalProfileData != null &&
          _profile.value.personalProfileData!.isNotEmpty &&
          (_profile.value.personalProfileData?[0].email?.isNotEmpty ?? false))) {
        status++;
      }
      if ((_profile.value.businessProfileData != null &&
          _profile.value.businessProfileData!.isNotEmpty &&
          (_profile.value.businessProfileData?[0].businessEmail?.isNotEmpty ?? false))) {
        status++;
      }
      if (context.read<GlobalDataCubit>().loginModel!.user!.profileFactoryStatus == true) {
        status++;
      }
      if (context.read<GlobalDataCubit>().loginModel!.user!.profileSignatureStatus == true) {
        status++;
      }
      debugPrint(status.toString());
      return status;
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        BlocProvider.of<ProfileBloc>(context).add(CompleteProfileEvent(context: context));
      });
      return () {};
    }, []);

    return Scaffold(
        backgroundColor: Color(0xffFFFFFF),
        appBar: ReusableAppBar(
          leading: ReusablebackButton(),
          centerTitle: true,
          title: ReusableText(
            text: getTranslated('editprofile', context),
            fontSize: tablet.value ? 20.sp : 18.sp,
            fontWeight: FontWeight.w500,
            fontFamily: AppFont.poppins,
          ),
        ),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is CompleteProfileState) {
              debugPrint("Profile State ${state.personalProfileCompleteDataMode?.toJson()}");
              _profile.value = state.personalProfileCompleteDataMode ?? ProfileModel();
              context.read<GlobalDataCubit>().update(profileImage: state.personalProfileCompleteDataMode != null &&
                          state.personalProfileCompleteDataMode!.profileImageData != null
                      ? state.personalProfileCompleteDataMode!.profileImageData!.imageUrl
                      : null);
              BlocProvider.of<ProfileBloc>(context).add(StoreDetailsEvent(context: context));
              _profile.notifyListeners();
            }
            if (state is PersonalProfileState &&
                state.personalProfileModel != null &&
                state.personalProfileModel!.personalDetails != null) {
              _profile.value.personalProfileData = [
                PersonalProfileDatum.fromJson(state.personalProfileModel!.personalDetails!.toJson())
              ];
              _profile.notifyListeners();
            }
            if (state is BusinessProfileState &&
                state.businessProfileModel != null &&
                state.businessProfileModel!.data != null) {
              _profile.value.businessProfileData = [
                BusinessProfileDatum.fromJson(state.businessProfileModel!.data!.toJson())
              ];
              _profile.notifyListeners();
            }
          },
          builder: (context, state) {
            return state.apiStatusEnum == ApiStatusEnum.loading
                ? Center(
                    child: ReusableCircularProgress.circularProgressIndicator(),
                  )
                : Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
                    child: Column(
                      children: [
                        Expanded(
                          flex: 9,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  spacing: 10.h,
                                  children: [
                                    Container(
                                      alignment: Alignment.topLeft,
                                      height: tablet.value ? 120.h : 100.h,
                                      width: tablet.value ? 120.w : 100.w,
                                      child: Stack(
                                        children: [
                                          SizedBox(
                                            height: tablet.value ? 120.h : 100.h,
                                            width: tablet.value ? 120.w : 100.w,
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(20.r),
                                              child: state.apiStatusEnum == ApiStatusEnum.loading
                                                  ? Center(
                                                      child: ReusableCircularProgress.circularProgressIndicator(),
                                                    )
                                                  : GestureDetector(
                                                      onTap: () {
                                                        if (context.read<GlobalDataCubit>().storeImage != null) {
                                                          displayLargeImage(
                                                            context,
                                                            path: context.read<GlobalDataCubit>().storeImage!,
                                                            type: FullScreenType.IMAGE,
                                                            imageType: ReusableImageType.Network,
                                                          );
                                                        }
                                                      },
                                                      child: ReusableImage(
                                                        height: tablet.value ? 120.h : 100.h,
                                                        width: tablet.value ? 120.w : 100.w,
                                                        imageUrl: context.read<GlobalDataCubit>().storeImage,
                                                        assetsImageName: PngImages.personal_profile,
                                                        imagePath: _selectedImage.value,
                                                        boxFit: BoxFit.cover,
                                                        gaplessPlayback: true,
                                                        reusableImageType: _selectedImage.value.isNotEmpty
                                                            ? ReusableImageType.File
                                                            : (context.read<GlobalDataCubit>().storeImage == null)
                                                                ? ReusableImageType.Assets
                                                                : ReusableImageType.Network,
                                                      ),
                                                    ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 0,
                                            right: 0,
                                            child: InkWell(
                                              onTap: () {
                                                ReusableImagePicker()
                                                    .imagePicker(context: context, isPDF: false)
                                                    .then((file) {
                                                  if (file != null) {
                                                    _selectedImage.value = file.toString();
                                                    BlocProvider.of<ProfileBloc>(context).add(StoreProfileUpdateEvent(
                                                      file: file,
                                                      isImage: true,
                                                      id: context.read<GlobalDataCubit>().loginModel?.user?.storeId ??
                                                          '',
                                                      context: context,
                                                    ));
                                                    BlocProvider.of<ProfileBloc>(context).add(EditProfileEvent(
                                                      imagePath: file,
                                                      forUpdate: (context
                                                                  .read<GlobalDataCubit>()
                                                                  .loginModel
                                                                  ?.user
                                                                  ?.personalProfileStatus ??
                                                              false) ==
                                                          true,
                                                      context: context,
                                                    ));
                                                  }
                                                }).catchError((e) {
                                                  debugPrint("Error capturing image $e");
                                                });
                                              },
                                              child: Container(
                                                width: 35.w,
                                                height: 35.w,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(100.r),
                                                  color: Colors.white,
                                                ),
                                                child: ReusableSvg(
                                                  imageName: SvgImages.camera,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      spacing: 10.h,
                                      children: [
                                        ReusableText(
                                          text: context.read<GlobalDataCubit>().storeName,
                                          maxLines: 2,
                                          fontSize: tablet.value ? 18.sp : 16.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xff0E0E0E),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.sizeOf(context).width * 0.58,
                                          child: ReusableText(
                                            text: context.read<GlobalDataCubit>().storeEmail,
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            maxLines: 2,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff989898),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 3.h,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Stack(
                                      children: [
                                        Container(
                                          height: tablet.value ? 22.h : 20.h,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(68.w),
                                            color: Color(0xffEDEDED),
                                          ),
                                          width: MediaQuery.sizeOf(context).width * 0.68,
                                        ),
                                        Positioned(
                                          top: 1.5,
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: AppColor.black, borderRadius: BorderRadius.circular(68.w)),
                                            height: tablet.value ? 18.h : 17.h,
                                            width: (((MediaQuery.sizeOf(context).width * 0.68) / 4) * profileStatus()),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      child: ReusableText(
                                        text: '${profileStatus()}  ${getTranslated('outof 4', context)} ',
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff0000000),
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30.h),
                                Wrap(
                                  runSpacing: 20,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(top: 20),
                                      child: Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Visibility(
                                              visible: (_profile.value.personalProfileData != null &&
                                                  _profile.value.personalProfileData!.isNotEmpty &&
                                                  (_profile.value.personalProfileData?[0].email?.isNotEmpty ?? false)),
                                              child: ReusableSvg(imageName: SvgImages.done)),
                                          ListTile(
                                            contentPadding: EdgeInsets.symmetric(
                                              vertical: 10.h,
                                              horizontal: 10.w,
                                            ),
                                            onTap: () {
                                              GoRouter.maybeOf(context)!
                                                  .push(AppRouteName.personalProfileRouteName, extra: [
                                                _profile.value.personalProfileData != null &&
                                                        _profile.value.personalProfileData!.isNotEmpty
                                                    ? _profile.value.personalProfileData![0]
                                                    : PersonalProfileDatum(
                                                        email: _profile.value.user?.email,
                                                        name: _profile.value.user?.name,
                                                      ),
                                                _profile.value.profileImageData
                                              ]).whenComplete(() => BlocProvider.of<ProfileBloc>(context)
                                                      .add(CompleteProfileEvent(context: context)));
                                            },
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(width: 1, color: Color(0xffCBCBCB)),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            title: ReusableText(
                                              text: getTranslated('personalprofile', context),
                                              fontSize: tablet.value ? 16.sp : 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xff8C8C8C),
                                              fontFamily: AppFont.poppins,
                                            ),
                                            trailing: Icon(
                                              Icons.arrow_forward_ios_outlined,
                                              size: tablet.value ? 20.sp : 18.sp,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Stack(
                                      alignment: Alignment.topRight,
                                      children: [
                                        Visibility(
                                            visible: (_profile.value.businessProfileData != null &&
                                                _profile.value.businessProfileData!.isNotEmpty &&
                                                (_profile.value.businessProfileData?[0].businessEmail?.isNotEmpty ??
                                                    false)),
                                            child: ReusableSvg(
                                              imageName: SvgImages.done,
                                            )),
                                        ListTile(
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 10.h,
                                            horizontal: 10.w,
                                          ),
                                          onTap: () => GoRouter.maybeOf(context)!
                                              .push(AppRouteName.businessProfileRouteName,
                                                  extra: _profile.value.businessProfileData != null &&
                                                          _profile.value.businessProfileData!.isNotEmpty
                                                      ? _profile.value.businessProfileData![0]
                                                      : BusinessProfileDatum())
                                              .whenComplete(() => BlocProvider.of<ProfileBloc>(context)
                                                  .add(CompleteProfileEvent(context: context))),
                                          shape: RoundedRectangleBorder(
                                            side: BorderSide(width: 1, color: Color(0xffCBCBCB)),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          title: ReusableText(
                                            text: getTranslated('businessprofile', context),
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff8C8C8C),
                                            fontFamily: AppFont.poppins,
                                          ),
                                          trailing: Icon(
                                            Icons.arrow_forward_ios_outlined,
                                            size: tablet.value ? 20.sp : 18.sp,
                                            color: AppColor.pinkButton,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Stack(
                                      alignment: Alignment.topRight,
                                      children: [
                                        Visibility(
                                            visible: (_profile.value.signatureImageData != null &&
                                                _profile.value.signatureImageData!.isNotEmpty &&
                                                (_profile.value.signatureImageData?[0].signatureFile1?.isNotEmpty ??
                                                    false)),
                                            child: ReusableSvg(
                                              imageName: SvgImages.done,
                                            )),
                                        ListTile(
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 10.h,
                                            horizontal: 10.w,
                                          ),
                                          onTap: () => GoRouter.maybeOf(context)!
                                              .push(AppRouteName.signaturePage,
                                                  extra: _profile.value.signatureImageData != null &&
                                                          _profile.value.signatureImageData!.isNotEmpty
                                                      ? _profile.value.signatureImageData![0]
                                                      : SignatureData())
                                              .whenComplete(() => BlocProvider.of<ProfileBloc>(context)
                                                  .add(CompleteProfileEvent(context: context))),
                                          shape: RoundedRectangleBorder(
                                            side: BorderSide(width: 1, color: Color(0xffCBCBCB)),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          title: ReusableText(
                                            text: getTranslated('signature', context),
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff8C8C8C),
                                            fontFamily: AppFont.poppins,
                                          ),
                                          trailing: Icon(
                                            Icons.arrow_forward_ios_outlined,
                                            size: tablet.value ? 20.sp : 18.sp,
                                            color: AppColor.pinkButton,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Stack(
                                      alignment: Alignment.topRight,
                                      children: [
                                        Visibility(visible: false, child: ReusableSvg(imageName: SvgImages.done)),
                                        ListTile(
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 10.h,
                                            horizontal: 10.w,
                                          ),
                                          onTap: () {
                                            GoRouter.maybeOf(context)
                                                ?.push(AppRouteName.storeInformationPage)
                                                .whenComplete(() => BlocProvider.of<ProfileBloc>(context)
                                                    .add(CompleteProfileEvent(context: context)));
                                          },
                                          shape: RoundedRectangleBorder(
                                            side: BorderSide(width: 1, color: Color(0xffCBCBCB)),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          title: ReusableText(
                                            text: getTranslated('storeinformation', context),
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff8C8C8C),
                                            fontFamily: AppFont.poppins,
                                          ),
                                          trailing: Icon(
                                            Icons.arrow_forward_ios_outlined,
                                            size: tablet.value ? 20.sp : 18.sp,
                                            color: AppColor.pinkButton,
                                          ),
                                        ),
                                      ],
                                    ),
                                    ListTile(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10.h,
                                        horizontal: 10.w,
                                      ),
                                      onTap: () => GoRouter.maybeOf(context)
                                          ?.push(AppRouteName.myProfileUpdatePassworfRouteName),
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(width: 1, color: Color(0xffCBCBCB)),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      title: ReusableText(
                                        text: getTranslated('changepassword', context),
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff8C8C8C),
                                        fontFamily: AppFont.poppins,
                                      ),
                                      trailing: Icon(
                                        Icons.arrow_forward_ios_outlined,
                                        size: tablet.value ? 20.sp : 18.sp,
                                        color: AppColor.pinkButton,
                                      ),
                                    ),
                                    ListTile(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10.h,
                                        horizontal: 10.w,
                                      ),
                                      onTap: () => GoRouter.maybeOf(context)?.push(AppRouteName.accountStatus),
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(width: 1, color: Color(0xffCBCBCB)),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      title: ReusableText(
                                        text: 'Account Status',
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff8C8C8C),
                                        fontFamily: AppFont.poppins,
                                      ),
                                      trailing: Icon(
                                        Icons.arrow_forward_ios_outlined,
                                        size: tablet.value ? 20.sp : 18.sp,
                                        color: AppColor.pinkButton,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
          },
        ));
  }
}
