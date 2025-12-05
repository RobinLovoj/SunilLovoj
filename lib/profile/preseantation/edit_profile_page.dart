// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/edit_profile_event.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class EditProfilePage extends HookWidget {
  final ProfileModel? profileData;
  final String phoneNumber;
  final String image;

  EditProfilePage({
    super.key,
    this.profileData,
    required this.phoneNumber,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final name = useTextEditingController();

    final email = useTextEditingController();

    final phone = useTextEditingController();
    var _selectedImage = useState<String>("");
    var _imageType = useState<ReusableImageType>(ReusableImageType.Assets);
    final tablet = useListenable(isTablet);
    useEffect(() {
      if (profileData != null) {
        name.text = profileData!.user?.name ?? '';
        email.text = profileData!.user?.email ?? '';
        phone.text = phoneNumber != "null" ? phoneNumber : '';
      }

      return () {};
    }, []);
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        centerTitle: true,
        leading: ReusablebackButton(),
        title: ReusableText(
          text: getTranslated('editprofile', context),
          fontFamily: AppFont.poppins,
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Stack(
                  children: [
                    SizedBox(
                      width: tablet.value ? 120.w : 100,
                      height: tablet.value ? 120.h : 100,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: ReusableImage(
                          imagePath: _selectedImage.value,
                          width: tablet.value ? 120.w : 100.w,
                          height: tablet.value ? 120.h : 100.h,
                          imageUrl: image,
                          assetsImageName: PngImages.personal_profile,
                          boxFit: BoxFit.cover,
                          gaplessPlayback: true,
                          reusableImageType: _selectedImage.value.isNotEmpty
                              ? ReusableImageType.File
                              : (image.isEmpty)
                                  ? ReusableImageType.Assets
                                  : ReusableImageType.Network,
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
                              _selectedImage.value = file.toString();
                              _imageType.value = ReusableImageType.File;
                            }
                          }).catchError((e) {
                            print("Error capturing image $e");
                          });
                        },
                        child: Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), color: Colors.white),
                          child: ReusableSvg(imageName: SvgImages.camera),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReusableTextField(
                    fillColor: Color(0xffFFFFFF),
                    isLabelExcluded: true,
                    excludedLabelText: getTranslated('enteryourname', context),
                    excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 16.sp, fontWeight: FontWeight.w500),
                    hintText: getTranslated('', context),
                    controller: name,
                    hintColor: Color(0xffA4A4A4),
                    boderRadius: 15.r,
                    color: Color(0xffA4A4A4),
                    readOnly: true,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ReusableTextField(
                    prefixIcon: ReusableSvg(imageName: SvgImages.personIcon),
                    fillColor: Color(0xffFFFFFF),
                    isLabelExcluded: true,
                    excludedLabelText: getTranslated('your_email_address_here', context),
                                        excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 16.sp, fontWeight: FontWeight.w500),

                    hintText: getTranslated('enter_your_email', context),
                    controller: email,
                    hintColor: Color(0xffA4A4A4),
                    boderRadius: 15.r,
                    color: Color(0xffA4A4A4),
                    readOnly: true,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ReusableTextField(
                    fillColor: Color(0xffFFFFFF),
                    hintText: getTranslated('enteryournumber', context),
                    isLabelExcluded: true,
                    excludedLabelText: getTranslated('phomenumber', context),
                    excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 16.sp, fontWeight: FontWeight.w500),

                    controller: phone,
                    hintColor: Color(0xffA4A4A4),
                    boderRadius: 15,
                    color: Color(0xffA4A4A4),
                    readOnly: true,
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Center(
                    child: SizedBox(
                      width: 295,
                      height: 50.h,
                      child: ReusableButton(
                        onPressed: () {
                          BlocProvider.of<ProfileBloc>(context).add(EditProfileEvent(
                            forUpdate: image.isEmpty ? false : true,
                            imagePath: _selectedImage.value,
                            context: context,
                            token: context.read<GlobalDataCubit>().token,
                            email: email.text,
                            password: phone.text,
                          ));
                        },
                        text: getTranslated('savechanges', context),
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
