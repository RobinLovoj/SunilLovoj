import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reuable_image_viewer/reusable_image_viewer.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_phone_field/reusable_phone_field.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/business_profile_event.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/profile/preseantation/business_profile_documents.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class BusinessProfilePage extends HookWidget with ValidationMixin {
  BusinessProfilePage({
    this.businessProfileDatum,
    super.key,
  });

  final BusinessProfileDatum? businessProfileDatum;

  @override
  Widget build(BuildContext context) {
    final name = useTextEditingController();
    final email = useTextEditingController();
    final phone = useTextEditingController();
    final address = useTextEditingController();
    final registrationNo = useTextEditingController();
    final gstNumber = useTextEditingController();
    final panNumber = useTextEditingController();
    var _form = useState<BusinessProfileDatum>(BusinessProfileDatum());
    final _formKey = useFormKey();

    final street = useTextEditingController();
    final tablet = useListenable(isTablet);
    useEffect(() {
      _form.value = businessProfileDatum ?? BusinessProfileDatum();
      name.text = businessProfileDatum?.businessName ?? '';
      email.text = businessProfileDatum?.businessEmail ?? '';
      phone.text = (businessProfileDatum?.mobNumber?.toString().contains('null') ?? false) &&
              (businessProfileDatum?.mobNumber ?? '').isNotEmpty
          ? ''
          : (businessProfileDatum?.mobNumber ?? '').toString();
      address.text = businessProfileDatum?.businessAddress1 ?? '';
      street.text = businessProfileDatum?.businessAddress2 ?? '';
      registrationNo.text = businessProfileDatum?.registrationNumber ?? '';
      gstNumber.text = businessProfileDatum?.gstNumber ?? '';
      panNumber.text = businessProfileDatum?.panNumber ?? '';

      return () {};
    }, []);

    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: getTranslated('businessprofile', context),
          fontSize: 20.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10.h,
              ),
              Center(
                child: Container(
                  alignment: Alignment.topLeft,
                  height: tablet.value ? 130.h : 100.h,
                  width: tablet.value ? 130.w : 100.w,
                  child: Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (_form.value.businessShopPicture != null) {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReusableImageView(image: _form.value.businessShopPicture),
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
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: ReusableImage(
                              imageUrl: _form.value.businessShopPicture,
                              height: tablet.value ? 130.h : 100.h,
                              width: tablet.value ? 130.w : 100.w,
                              assetsImageName: PngImages.personal_profile,
                              boxFit: BoxFit.cover,
                              gaplessPlayback: true,
                              reusableImageType: _form.value.businessShopPicture != null
                                  ? ReusableImageType.Network
                                  : ReusableImageType.Assets,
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
                                BlocProvider.of<ProfileBloc>(context).personalPhoto(file, false, (img) {
                                  _form.value.businessShopPicture = img;
                                  _form.notifyListeners();
                                });
                              }
                            }).catchError((e) {});
                          },
                          child: Container(
                            width: tablet.value ? 40.w : 34.w,
                            height: tablet.value ? 40.h : 34.h,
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
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                child: Wrap(
                  runSpacing: 10,
                  children: [
                    ReusableText(
                      text: getTranslated('businessname', context),
                      textStyle: TextStyle(
                          color: Color(0xff000000),
                          fontSize: tablet.value ? 18.sp : 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    ReusableTextField(
                      textFormFiledHeight: tablet.value ? 58.h : 52.h,
                      controller: name,
                      onChanged: (value) {
                        _form.value..businessName = value;
                        _form.notifyListeners();
                      },
                      validator: (p0) => isEmptyText(text: p0),
                      fillColor: Color(0xffFFFFFF),
                      hintText: getTranslated('enteryourname', context),
                      hintColor: Color(0xff636363),
                      boderRadius: 15.r,
                    ),
                    ReusableText(
                      text: getTranslated('businessemail', context),
                      textStyle: TextStyle(
                          color: Color(0xff000000),
                          fontSize: tablet.value ? 18.sp : 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    ReusableTextField(
                      textFormFiledHeight: tablet.value ? 58.h : 52.h,
                      controller: email,
                      onChanged: (value) {
                        _form.value.businessEmail = value;
                        _form.notifyListeners();
                      },
                      fillColor: Color(0xffFFFFFF),
                      hintText: getTranslated('enter_your_email', context),
                      hintColor: Color(0xff636363),
                      validator: (p0) => isEmailValid(email: p0),
                      boderRadius: 15.r,
                    ),
                    ReusableText(
                      text: getTranslated('alternatemobile', context),
                      textStyle: TextStyle(
                        color: Color(0xff000000),
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ReusablePhoneField(
                      textFormFiledHeight: tablet.value ? 58.h : 52.h,
                      initialCode: '91',
                      controller: phone,
                      onChanged: (value) {
                        _form.value.mobNumber = value;
                        _form.notifyListeners();
                      },
                    ),
                    ReusableText(
                      text: getTranslated('businessaddress', context),
                      textStyle: TextStyle(
                        color: Color(0xff000000),
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ReusableTextField(
                      textFormFiledHeight: tablet.value ? 58.h : 52.h,
                      controller: address,
                      onChanged: (value) {
                        _form.value.businessAddress1 = value;
                        _form.notifyListeners();
                      },
                      validator: (p0) => isEmptyText(text: p0),
                      fillColor: Color(0xffFFFFFF),
                      hintText: getTranslated('hintaddress1', context),
                      hintColor: Color(0xff636363),
                      boderRadius: 15.r,
                    ),
                    ReusableText(
                      text: getTranslated('businessaddress2', context),
                      textStyle: TextStyle(
                        color: Color(0xff000000),
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ReusableTextField(
                      textFormFiledHeight: tablet.value ? 58.h : 52.h,
                      boderRadius: 15.r,
                      controller: street,
                      onChanged: (value) {
                        _form.value.businessAddress2 = value;
                        _form.notifyListeners();
                      },
                      validator: (p0) => isEmptyText(text: p0),
                      fillColor: Color(0xffFFFFFF),
                      hintText: getTranslated('appartmentroad', context),
                      hintColor: Color(0xff636363),
                    ),
                    CscWidget(
                      city: _form.value.city,
                      country: _form.value.country,
                      pincode: _form.value.cityPinCode ?? '',
                      state: _form.value.state,
                      onPincodeChange: (value) {
                        _form.value.cityPinCode = value;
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
                        _form.value.city = value;
                        _form.notifyListeners();
                      },
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    BusinessProfileDocument(form: _form),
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
                          child: Theme(
                            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              initiallyExpanded: true,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              iconColor: AppColor.pinkButton,
                              collapsedIconColor: AppColor.pinkButton,
                              title: ReusableText(
                                text: getTranslated('businessDetail', context),
                                textStyle: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: tablet.value ? 18.sp : 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: 'Business Registration Number',
                                        textStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableTextField(
                                        textFormFiledHeight: tablet.value ? 58.h : 52.h,
                                        controller: registrationNo,
                                        onChanged: (value) {
                                          _form.value.registrationNumber = value;
                                          _form.notifyListeners();
                                        },
                                        validator: (p0) => validateMobile(p0),
                                        validationType: TextFormFieldInputValidationType.MobileNumber,
                                        inputFormatters: [LengthLimitingTextInputFormatter(10)],
                                        fillColor: Color(0xffFFFFFF),
                                        hintText: 'Business Registration Number',
                                        hintStyle: TextStyle(
                                          color: Color(0xffA4A4A4),
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        hintColor: Color(0xff636363),
                                        boderRadius: 15.r,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableText(
                                        text: 'GST Number',
                                        textStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableTextField(
                                        textFormFiledHeight: tablet.value ? 58.h : 52.h,
                                        controller: gstNumber,
                                        onChanged: (value) {
                                          _form.value.gstNumber = value;
                                          _form.notifyListeners();
                                        },
                                        validator: (p0) => isEmptyText(text: p0),
                                        fillColor: Color(0xffFFFFFF),
                                        hintText: 'GST Number',
                                        hintStyle: TextStyle(
                                          color: Color(0xffA4A4A4),
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        hintColor: Color(0xff636363),
                                        boderRadius: 15.r,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableText(
                                        text: 'PAN',
                                        textStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableTextField(
                                        textFormFiledHeight: tablet.value ? 58.h : 52.h,
                                        controller: panNumber,
                                        onChanged: (value) {
                                          _form.value.panNumber = value;
                                          _form.notifyListeners();
                                        },
                                        validator: (p0) => isEmptyText(text: p0),
                                        fillColor: Color(0xffFFFFFF),
                                        hintText: 'PAN Number',
                                        hintStyle: TextStyle(
                                          color: Color(0xffA4A4A4),
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        hintColor: Color(0xff636363),
                                        boderRadius: 15.r,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Center(
                      child: Container(
                        width: 295.w,
                        child: BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            return ReusableButton(
                              isLoading: state.apiStatusEnum == ApiStatusEnum.loading ? true : false,
                              loadingColorLeftDot: AppColor.white,
                              loadingColorRightDot: AppColor.white,
                              text: getTranslated('Save', context),
                              onPressed: () {
                                if (_formKey.currentState?.validate() ?? false) {
                                  // print(_form.value.toJson());
                                  BlocProvider.of<ProfileBloc>(context).add(BusinessProfileEvent(
                                    context: context,
                                    request: _form.value,
                                    isForUpdate:
                                        context.read<GlobalDataCubit>().loginModel!.user!.businessProfileStatus,
                                  ));
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DocumentModel {
  DocumentModel({
    required this.name,
    required this.image,
    this.imageType = ReusableImageType.File,
  });

  String image;
  ReusableImageType imageType;
  String name;
}
