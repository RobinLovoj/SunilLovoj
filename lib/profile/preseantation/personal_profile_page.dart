import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/csc_list/bloc/csc_bloc.dart';
import 'package:lovoj/app/csc_list/bloc/csc_event.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reuable_image_viewer/reusable_image_viewer.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_phone_field/reusable_phone_field.dart';
import 'package:lovoj/app/use_geolocation/use_geo_location.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/edit_profile_event.dart';
import 'package:lovoj/profile/event/personal_profile_event.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/profile/model/store_details_model.dart';
import 'package:lovoj/profile/preseantation/personal_profile_documents.dart';
import 'package:lovoj/profile/state/business_profile_state.dart';
import 'package:lovoj/profile/state/edit_profile_state.dart';
import 'package:lovoj/profile/state/personal_profile_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class PersonalProfilePage extends HookWidget with ValidationMixin {
  final StoreDetails? store;
  final PersonalProfileDatum? personalProfileDatum;
  final ProfileImageData? profileImageData;
  PersonalProfilePage({
    super.key,
    this.personalProfileDatum,
    this.profileImageData,
    this.store,
  });

  @override
  Widget build(BuildContext context) {
    final name = useTextEditingController();
    final storeName = useTextEditingController();
    final email = useTextEditingController();
    final phone = useTextEditingController();
    final ownerAddress1 = useTextEditingController();
    final ownerAddress2 = useTextEditingController();
    final nomineePhoneNumber = useTextEditingController();
    final nomineeName = useTextEditingController();
    final adharCardNumber = useTextEditingController();
    final address = useTextEditingController();
    final _experience = useTextEditingController();
    final _location = useTextEditingController();
    var _form = useState<PersonalProfileDatum>(PersonalProfileDatum());
    var _store = useState<StoreDetails>(StoreDetails());
    var street = useState<String>('');
    var _selectedImage = useState<String>("");
    var _imageType = useState<ReusableImageType>(ReusableImageType.Assets);
    final _formKey = useFormKey();
    final tablet = useListenable(isTablet);
    Future<void> _getCurrentLocation() async {
      late Position _currentPosition;
      try {
        LocationPermission permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          return;
        }
        Position? position = await GeoLocationInstance().getCurrentPosition(context);
        if (position == null) return;
        _currentPosition = position;
        List<Placemark> placemarks = await placemarkFromCoordinates(
          _currentPosition.latitude,
          _currentPosition.longitude,
        );
        BlocProvider.of<CscBloc>(context).add(
          FullAddressEvent(
              latitude: _currentPosition.latitude.toString(), longitude: _currentPosition.longitude.toString()),
        );
        Placemark placemark = placemarks.first;
        street.value = placemark.street ?? '';
        address.text = placemark.subAdministrativeArea ?? '';
        _form.value.country = placemark.country;
        _form.notifyListeners();
      } catch (e) {
        print(e);
      }
    }

    useEffect(() {
      print("init state");
      // Clear Previus state
      _store.value = StoreDetails();
      _store.value = store ?? StoreDetails();
      _form.value = PersonalProfileDatum();
      _form.value = personalProfileDatum ?? PersonalProfileDatum();

      _experience.text = context.read<GlobalDataCubit>().storeExperience ?? '';
      _location.text = context.read<GlobalDataCubit>().storeCity ?? '';
      email.text = context.read<GlobalDataCubit>().storeEmail ?? '';
      storeName.text = context.read<GlobalDataCubit>().shopName ?? '';
      _form.value.email = context.read<GlobalDataCubit>().storeEmail;
      _form.value.phoneNumber = context.read<GlobalDataCubit>().storeMobile;
      _form.value.ownerCityName = context.read<GlobalDataCubit>().storeCity;
      _form.value.storeType = context.read<GlobalDataCubit>().storeType;
      _form.notifyListeners();

      name.text = personalProfileDatum?.name ?? '';
      _form.value.name =
          (personalProfileDatum?.name?.contains('null') ?? false) ? "" : personalProfileDatum?.name ?? '';
      phone.text =
          (personalProfileDatum?.phoneNumber?.contains('null') ?? false) ? "" : personalProfileDatum?.phoneNumber ?? '';
      ownerAddress1.text = personalProfileDatum?.ownerAddress1 ?? '';
      ownerAddress2.text = personalProfileDatum?.ownerAddress2 ?? '';
      nomineePhoneNumber.text = (personalProfileDatum?.nomineePhoneNumber?.contains('null') ?? false)
          ? ""
          : personalProfileDatum?.nomineePhoneNumber ?? '';
      nomineeName.text = personalProfileDatum?.nominee ?? '';
      adharCardNumber.text = (personalProfileDatum?.nomineeAdharNumber?.contains('null') ?? false)
          ? ""
          : personalProfileDatum?.nomineeAdharNumber ?? '';
      return () {};
    }, []);
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: getTranslated('personalprofile', context),
          fontFamily: AppFont.poppins,
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is StoreDetailsGetState) {
            _experience.text = state.storeData.store?.experience ?? '';
            _location.text = state.storeData.store?.location ?? '';
            email.text = state.storeData.store?.email ?? '';
            name.text = state.storeData.store?.name ?? '';
            _form.value.email = state.storeData.store?.email;
            _form.value.name = state.storeData.store?.name;
            _form.value.phoneNumber = state.storeData.store?.mobileNumber;
            _form.value.ownerCityName = state.storeData.store?.location;
            _form.notifyListeners();
          }
          if (state is PersonalProfileState &&
              state.apiStatusEnum == ApiStatusEnum.success &&
              (state.personalProfileModel?.personalProfileStatus ?? false) == true) {
            context.read<GlobalDataCubit>().loginModel!.user!.personalProfileStatus = true;
            ReusableSnackbar(message: state.personalProfileModel?.message ?? "", isDefault: false).showSnackMessage();
            GoRouter.maybeOf(context)?.pop();
          }
          if (state is BusinessProfileState &&
              state.apiStatusEnum == ApiStatusEnum.success &&
              (state.businessProfileModel?.success ?? false) == true) {
            ReusableSnackbar(message: state.businessProfileModel?.message ?? "", isDefault: false).showSnackMessage();
            context.read<GlobalDataCubit>().loginModel!.user!.businessProfileStatus = true;
            GoRouter.maybeOf(context)?.pop();
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 24.h),
                width: double.maxFinite,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      runSpacing: 10,
                      children: [
                        Center(
                          child: Container(
                            alignment: Alignment.topLeft,
                            height: 100.h,
                            width: 100.w,
                            child: Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (context.read<GlobalDataCubit>().profileImage != null) {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                ReusableImageView(image: context.read<GlobalDataCubit>().profileImage),
                                          ));
                                    }
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1.w,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    width: tablet.value ? 300.w : 100.w,
                                    height: tablet.value ? 300.h : 100.h,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: state is EditProfileLoadingState
                                          ? Center(
                                              child: ReusableCircularProgress.circularProgressIndicator(),
                                            )
                                          : ReusableImage(
                                              imagePath: _selectedImage.value,
                                              width: tablet.value ? 300.w : 100.w,
                                              height: tablet.value ? 300.h : 100.h,
                                              imageUrl: context.read<GlobalDataCubit>().storeImage,
                                              assetsImageName: PngImages.personal_profile,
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
                                      ReusableImagePicker().imagePicker(context: context, isPDF: false).then((file) {
                                        if (file != null) {
                                          BlocProvider.of<ProfileBloc>(context).add(EditProfileEvent(
                                            forUpdate: profileImageData != null &&
                                                profileImageData!.imageUrl != null &&
                                                profileImageData!.imageUrl!.isNotEmpty,
                                            context: context,
                                            imagePath: file,
                                          ));
                                          BlocProvider.of<ProfileBloc>(context).add(StoreProfileUpdateEvent(
                                            file: file,
                                            isImage: true,
                                            id: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                                            context: context,
                                          ));
                                          _selectedImage.value = file.toString();
                                          _imageType.value = ReusableImageType.File;
                                        }
                                      }).catchError((e) {
                                        print("Error capturing image $e");
                                      });
                                    },
                                    child: Container(
                                      width: tablet.value ? 35.w : 33.w,
                                      height: tablet.value ? 35.h : 33.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: Colors.white,
                                      ),
                                      child: ReusableSvg(imageName: SvgImages.camera),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        ReusableTextField(
                          fillColor: Color(0xffFFFFFF),
                          hintText: getTranslated('username', context),
                          controller: name,
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          isLabelExcluded: true,
                          excludedLabelText: getTranslated('ownername', context),
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                          ),
                          hintColor: Color(0xffA4A4A4),
                          boderRadius: 15.r,
                          color: Color(0xffA4A4A4),
                          validator: (p0) => isEmptyText(text: p0),
                          onChanged: (value) {
                            _form.value.name = value;
                            _form.notifyListeners();
                          },
                        ),
                        ReusableTextField(
                          fillColor: Color(0xffFFFFFF),
                          hintText: 'Enter Store Name',
                          controller: storeName,
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          isLabelExcluded: true,
                          excludedLabelText: 'Store Name',
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                          ),
                          hintColor: Color(0xffA4A4A4),
                          boderRadius: 15.r,
                          color: Color(0xffA4A4A4),
                          validator: (p0) => isEmptyText(text: p0),
                        ),
                        ReusableTextField(
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          prefixIcon: ReusableSvg(imageName: SvgImages.personIcon),
                          fillColor: Color(0xffFFFFFF),
                          hintText: getTranslated('enter_your_email', context),
                          controller: email,
                          readOnly: personalProfileDatum != null,
                          onChanged: (value) {
                            _form.value.email = value;
                            _form.notifyListeners();
                          },
                          isLabelExcluded: true,
                          excludedLabelText: getTranslated('adminemail', context),
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                          ),
                          hintColor: Color(0xffA4A4A4),
                          boderRadius: 15.r,
                          color: Color(0xffA4A4A4),
                          validator: (p0) => isEmailValid(email: p0),
                        ),
                        ReusableTextField(
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          prefixIcon: Icon(
                            Feather.tag,
                            size: 20.sp,
                            color: AppColor.black,
                          ),
                          fillColor: Color(0xffFFFFFF),
                          hintText: 'Enter experience',
                          controller: _experience,
                          isLabelExcluded: true,
                          excludedLabelText: 'Experience',
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                          ),
                          hintColor: Color(0xffA4A4A4),
                          boderRadius: 15.r,
                          color: Color(0xffA4A4A4),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        PopOverDropDown(
                          height: tablet.value ? 58.h : 52.h,
                          items: <String>[
                            'Ladies Specialist',
                            'Gents Specialist',
                            'Both Ladies & Gents',
                            'Alteration',
                          ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                          value: _form.value.storeType ?? '',
                          itemHeight: tablet.value ? 52.h : 47.h,
                          hintText: 'Select Store Type',
                          isLabelExcluded: true,
                          excludedLabelText: "Store Type",
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                          ),
                          borderDecoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xffA4A4A4),
                                width: 1.w,
                              ),
                              borderRadius: BorderRadius.circular(15.r)),
                          onChange: (value) {
                            _form.value.storeType = value;
                            _form.notifyListeners();
                          },
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        ReusablePhoneField(
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          initialCode: '91',
                          controller: phone,
                          isLabelExcluded: true,
                          excludedLabelText: 'Phone Number',
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Colors.black,
                          ),
                          onChanged: (value) {
                            _form.value.phoneNumber = value;
                            _form.notifyListeners();
                            validateMobile(value);
                            // validator: (p0) => aadharValidate(p0),
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ReusableText(
                              text: 'Owner Address Line #1',
                              textStyle: TextStyle(
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                            IconButton(
                                onPressed: () {
                                  _getCurrentLocation();
                                },
                                icon: Icon(
                                  Icons.location_on,
                                  size: tablet.value ? 24.sp : 20.sp,
                                ))
                          ],
                        ),
                        ReusableTextField(
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          fillColor: Color(0xffFFFFFF),
                          hintText: 'Enter House/flat/Floor No.',
                          controller: ownerAddress1,
                          onChanged: (value) {
                            _form.value.ownerAddress1 = value;
                            _form.notifyListeners();
                          },
                          hintColor: Color(0xffA4A4A4),
                          boderRadius: 15.r,
                          color: Color(0xffA4A4A4),
                        ),
                        ReusableTextField(
                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                          isLabelExcluded: true,
                          excludedLabelText: 'Owner Address Line #2',
                          excludedLabelStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                              color: Colors.black),
                          fillColor: Color(0xffFFFFFF),
                          hintText: getTranslated('Apartment/Road/Area(Optional)', context),
                          controller: ownerAddress2,
                          onChanged: (value) {
                            _form.value.ownerAddress2 = value;
                            _form.notifyListeners();
                          },
                          hintColor: Color(0xffA4A4A4),
                          boderRadius: 15.r,
                          color: Color(0xffA4A4A4),
                        ),
                        CscWidget(
                          city: _form.value.ownerCityName,
                          country: _form.value.country,
                          pincode: _form.value.ownerAreaPinCode ?? '',
                          state: _form.value.state,
                          onPincodeChange: (value) {
                            _form.value.ownerAreaPinCode = value;
                            _form.notifyListeners();
                          },
                          onCountryChange: (value) {
                            _form.value.country = value;
                            _form.notifyListeners();
                          },
                          onStateChange: (value) {
                            _form.value.state = value;
                            _form.notifyListeners();
                          },
                          onCityChange: (value) {
                            _form.value.ownerCityName = value;
                            _form.notifyListeners();
                          },
                        ),
                        PersonalProfileDocuments(
                          form: _form,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xff000000).withValues(alpha: 0.3),
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15.r),
                                ),
                              ),
                              child: ExpansionTile(
                                initiallyExpanded: true,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.r),
                                  side: BorderSide(color: AppColor.pinkButton),
                                ),
                                clipBehavior: Clip.antiAlias,
                                iconColor: AppColor.pinkButton,
                                collapsedIconColor: AppColor.pinkButton,
                                title: ReusableText(
                                  text: getTranslated('nominee_details', context),
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w700,
                                  fontSize: tablet.value ? 18.sp : 16.sp,
                                  color: Colors.black,
                                ),
                                children: [
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ReusableTextField(
                                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                                          isLabelExcluded: true,
                                          excludedLabelText: getTranslated('nomineename', context),
                                          excludedLabelStyle: TextStyle(
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: AppFont.poppins,
                                            color: Colors.black,
                                          ),
                                          fillColor: Color(0xffFFFFFF),
                                          hintText: getTranslated('fullname', context),
                                          controller: nomineeName,
                                          onChanged: (value) {
                                            _form.value.nominee = value;
                                            _form.notifyListeners();
                                          },
                                          hintColor: Color(0xffA4A4A4),
                                          boderRadius: 15.r,
                                          color: Color(0xffA4A4A4),
                                          // validator: (p0) => isEmptyText(text: p0),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableTextField(
                                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                                          isLabelExcluded: true,
                                          excludedLabelText: getTranslated('nomineephonenumber', context),
                                          excludedLabelStyle: TextStyle(
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: AppFont.poppins,
                                            color: Colors.black,
                                          ),
                                          fillColor: Color(0xffFFFFFF),
                                          hintText: getTranslated('enteryournumber', context),
                                          controller: nomineePhoneNumber,
                                          onChanged: (value) {
                                            _form.value.nomineePhoneNumber = value;
                                            _form.notifyListeners();
                                          },
                                          hintColor: Color(0xffA4A4A4),
                                          boderRadius: 15.r,
                                          color: Color(0xffA4A4A4),
                                          keyboard: TextInputType.number,
                                          validationType: TextFormFieldInputValidationType.MobileNumber,
                                          inputFormatters: [LengthLimitingTextInputFormatter(10)],
                                          // validator: (p0) => validateMobile(p0),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableTextField(
                                          textFormFiledHeight: tablet.value ? 58.h : 52.h,
                                          isLabelExcluded: true,
                                          excludedLabelText: getTranslated('aadharcardnumber', context),
                                          excludedLabelStyle: TextStyle(
                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: AppFont.poppins,
                                            color: Colors.black,
                                          ),
                                          fillColor: Color(0xffFFFFFF),
                                          hintText: getTranslated('enteradharcardnumber', context),

                                          controller: adharCardNumber,
                                          onChanged: (value) {
                                            _form.value.nomineeAdharNumber = value;
                                            _form.notifyListeners();
                                          },
                                          // validator: (p0) => aadharValidate(p0),
                                          hintColor: Color(0xffA4A4A4),
                                          boderRadius: 15.r,
                                          color: Color(0xffA4A4A4),
                                          keyboard: TextInputType.number,
                                          validationType: TextFormFieldInputValidationType.AdharCard,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Center(
                          child: Container(
                              width: 295.w,
                              height: tablet.value ? 52.h : 48.h,
                              child: BlocBuilder<ProfileBloc, ProfileState>(
                                builder: (context, profileState) => ReusableButton(
                                  text: getTranslated('Save', context),
                                  loadingColorLeftDot: AppColor.white,
                                  loadingColorRightDot: AppColor.white,
                                  isLoading: profileState.apiStatusEnum == ApiStatusEnum.loading ? true : false,
                                  buttonBackgroundColor: Color(0xffF603D0),
                                  onPressed: () {
                                    if (_formKey.currentState?.validate() ?? false) {
                                      print("${_form.value.toJson()}");
                                      BlocProvider.of<ProfileBloc>(context).add(PersonalProfileEvent(
                                        request: _form.value,
                                        isForUpdate:
                                            context.read<GlobalDataCubit>().loginModel!.user!.personalProfileStatus,
                                        context: context,
                                      ));
                                      BlocProvider.of<ProfileBloc>(context).add(StoreProfileUpdateEvent(
                                        isImage: false,
                                        name: _form.value.name,
                                        shopName: storeName.text,
                                        mobileNumber: _form.value.phoneNumber,
                                        city: _form.value.ownerCityName,
                                        experience: _experience.text,
                                        storeType: _form.value.storeType,
                                        shopAdress:
                                            "${_form.value.ownerCityName},${_form.value.state},${_form.value.country},${_form.value.ownerAreaPinCode}",
                                        id: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                                        context: context,
                                      ));
                                    }
                                  },
                                ),
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
