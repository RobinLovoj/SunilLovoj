// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reuable_image_viewer/reusable_image_viewer.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_design.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class PersonalProfileDocuments extends HookWidget {
  final ValueNotifier<PersonalProfileDatum> form;
  const PersonalProfileDocuments({
    required this.form,
  });

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(form);
    final tablet = useListenable(isTablet);
    useEffect(() {
      print("Other Doxs ---> ${form.value.uploadOtherDetails?.length}");
      return () {};
    }, const []);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 0),
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
      ),
      child: ExpansionTile(
        clipBehavior: Clip.antiAlias,
        collapsedIconColor: AppColor.pinkButton,
        iconColor: AppColor.pinkButton,
        childrenPadding: EdgeInsets.symmetric(horizontal: 8.w),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
          side: BorderSide(
            color: AppColor.pinkButton,
          ),
        ),
        initiallyExpanded: true,
        title: ReusableText(
            text: getTranslated(
              'upload_document_proof',
              context,
            ),
            color: Color(0xff000000),
            fontSize: tablet.value ? 18.sp : 16.sp,
            fontWeight: FontWeight.w700,
            fontFamily: AppFont.poppins),
        children: [
          SizedBox(
            height: 10.h,
          ),
          ReusableText(
            text: "Aadhar Card",
            fontSize: tablet.value ? 16.sp : 12.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: HookBuilder(builder: (context) {
                  var isLoadingFront = useState<bool>(false);
                  return ReusableImageDesign(
                    onTap: () {
                      if (_form.value.uploadAdharCardFront != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReusableImageView(image: _form.value.uploadAdharCardFront),
                            ));
                      }
                    },
                    height: tablet.value ? 137.h : 98.h,
                    uploadoption: false,
                    image: _form.value.uploadAdharCardFront,
                    text: 'Front',
                    isLoading: isLoadingFront.value,
                    isNetwork: true,
                    closeOnTap: () {
                      _form.value.uploadAdharCardFront = null;
                      _form.notifyListeners();
                    },
                    onChanged: (value) {
                      isLoadingFront.value = true;
                      BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                        isLoadingFront.value = false;
                        _form.value.uploadAdharCardFront = img;
                        _form.notifyListeners();
                      });
                    },
                  );
                }),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 1,
                child: HookBuilder(builder: (context) {
                  var isLoadingBack = useState<bool>(false);
                  return ReusableImageDesign(
                    onTap: () {
                      if (_form.value.uploadAdharCardBack != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReusableImageView(image: _form.value.uploadAdharCardBack),
                            ));
                      }
                    },
                    height: tablet.value ? 137.h : 98.h,
                    uploadoption: false,
                    image: _form.value.uploadAdharCardBack,
                    text: 'Back',
                    isLoading: isLoadingBack.value,
                    isNetwork: true,
                    closeOnTap: () {
                      _form.value.uploadAdharCardBack = null;
                      _form.notifyListeners();
                    },
                    onChanged: (value) {
                      isLoadingBack.value = true;
                      BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                        isLoadingBack.value = false;
                        _form.value.uploadAdharCardBack = img;
                        _form.notifyListeners();
                      });
                    },
                  );
                }),
              )
            ],
          ),
          SizedBox(
            height: 20.h,
          ),
          HookBuilder(builder: (context) {
            var _isPanLoading = useState<bool>(false);
            return ReusableImageDesign(
              onTap: () {
                if (_form.value.uploadPanCard != null) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReusableImageView(image: _form.value.uploadPanCard),
                      ));
                }
              },
              isLabelExcluded: true,
              excludedLabelText: 'Pan Card',
              excludedLabelStyle: TextStyle(
                fontSize: tablet.value ? 16.sp : 12.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
              ),
              uploadoption: false,
              image: _form.value.uploadPanCard,
              text: 'Front',
              height: tablet.value ? 167.h : 138.h,
              isLoading: _isPanLoading.value,
              isNetwork: true,
              closeOnTap: () {
                _form.value.uploadPanCard = null;
                _form.notifyListeners();
              },
              onChanged: (value) {
                _isPanLoading.value = true;
                BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                  _isPanLoading.value = false;
                  _form.value.uploadPanCard = img;
                  _form.notifyListeners();
                });
              },
            );
          }),
          SizedBox(
            height: 20.h,
          ),
          ReusableText(
            text: "Other ID Proofs",
            fontSize: tablet.value ? 16.sp : 12.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: HookBuilder(builder: (context) {
                  var isLoadingPass = useState<bool>(false);
                  return ReusableImageDesign(
                    onTap: () {
                      if (_form.value.uploadVoterPassportId != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReusableImageView(image: _form.value.uploadVoterPassportId),
                            ));
                      }
                    },
                    height: tablet.value ? 137.h : 98.h,
                    uploadoption: false,
                    image: _form.value.uploadVoterPassportId,
                    text: 'Voter ID/Passport',
                    isLoading: isLoadingPass.value,
                    isNetwork: true,
                    closeOnTap: () {
                      _form.value.uploadVoterPassportId = null;
                      _form.notifyListeners();
                    },
                    onChanged: (value) {
                      isLoadingPass.value = true;
                      BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                        isLoadingPass.value = false;
                        _form.value.uploadVoterPassportId = img;
                        _form.notifyListeners();
                      });
                    },
                  );
                }),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 1,
                child: HookBuilder(builder: (context) {
                  var isLoadigDrive = useState<bool>(false);
                  return ReusableImageDesign(
                    onTap: () {
                      if (_form.value.uploadDrivingLicense != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReusableImageView(image: _form.value.uploadDrivingLicense),
                            ));
                      }
                    },
                    height: tablet.value ? 137.h : 98.h,
                    uploadoption: false,
                    image: _form.value.uploadDrivingLicense,
                    text: 'Driving License',
                    isLoading: isLoadigDrive.value,
                    isNetwork: true,
                    closeOnTap: () {
                      _form.value.uploadDrivingLicense = null;
                      _form.notifyListeners();
                    },
                    onChanged: (value) {
                      isLoadigDrive.value = true;
                      BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                        isLoadigDrive.value = false;
                        _form.value.uploadDrivingLicense = img;
                        _form.notifyListeners();
                      });
                    },
                  );
                }),
              )
            ],
          ),
          SizedBox(
            height: 20.h,
          ),
          ReusableText(
            text: "Address Proofs",
            fontSize: tablet.value ? 16.sp : 12.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: HookBuilder(builder: (context) {
                  var isLoadElectricBill = useState<bool>(false);
                  return ReusableImageDesign(
                    onTap: () {
                      if (_form.value.uploadElectricWaterBill != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReusableImageView(image: _form.value.uploadElectricWaterBill),
                            ));
                      }
                    },
                    height: tablet.value ? 137.h : 98.h,
                    uploadoption: false,
                    image: _form.value.uploadElectricWaterBill,
                    text: 'Electricity/Water Bill',
                    isLoading: isLoadElectricBill.value,
                    isNetwork: true,
                    closeOnTap: () {
                      _form.value.uploadElectricWaterBill = null;
                      _form.notifyListeners();
                    },
                    onChanged: (value) {
                      isLoadElectricBill.value = true;
                      BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                        isLoadElectricBill.value = false;
                        _form.value.uploadElectricWaterBill = img;
                        _form.notifyListeners();
                      });
                    },
                  );
                }),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 1,
                child: HookBuilder(builder: (context) {
                  var isLoadBankPass = useState<bool>(false);
                  return ReusableImageDesign(
                    onTap: () {
                      if (_form.value.uploadBankPassbook != null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReusableImageView(image: _form.value.uploadBankPassbook),
                            ));
                      }
                    },
                    height: tablet.value ? 137.h : 98.h,
                    uploadoption: false,
                    image: _form.value.uploadBankPassbook,
                    text: 'Bank Passbook',
                    isLoading: isLoadBankPass.value,
                    isNetwork: true,
                    closeOnTap: () {
                      _form.value.uploadBankPassbook = null;
                      _form.notifyListeners();
                    },
                    onChanged: (value) {
                      isLoadBankPass.value = true;
                      BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                        isLoadBankPass.value = false;
                        _form.value.uploadBankPassbook = img;
                        _form.notifyListeners();
                      });
                    },
                  );
                }),
              )
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 140.h,
            ),
            itemCount: _form.value.uploadOtherDetails?.length ?? 0,
            itemBuilder: (BuildContext context, int gridIndex) {
              return HookBuilder(builder: (context) {
                var _isLoadOther = useState<bool>(false);
                return ReusableImageDesign(
                  onTap: () {
                    if (_form.value.uploadOtherDetails != null) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReusableImageView(image: _form.value.uploadOtherDetails![gridIndex]),
                          ));
                    }
                  },
                  height: tablet.value ? 137.h : 98.h,
                  uploadoption: false,
                  image: _form.value.uploadOtherDetails![gridIndex],
                  text: 'Other Documents',
                  isLoading: _isLoadOther.value,
                  isNetwork: true,
                  closeOnTap: () {
                    _form.value.uploadOtherDetails!.removeAt(gridIndex);
                    _form.notifyListeners();
                  },
                  onChanged: (value) {
                    _isLoadOther.value = true;
                    BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                      _isLoadOther.value = false;
                      _form.value.uploadOtherDetails![gridIndex] = img;
                      _form.notifyListeners();
                    });
                  },
                );
              });
            },
          ),
          Center(
            child: ReusableButton(
              isBoxDecoration: false,
              hight: tablet.value ? 48.h : 43.h,
              borderRadius: 6.r,
              width: double.maxFinite,
              elevation: WidgetStatePropertyAll(0),
              shadowColor: WidgetStatePropertyAll(Colors.transparent),
              onPressed: () {
                if (_form.value.uploadOtherDetails == null) {
                  _form.value.uploadOtherDetails = ['No'];
                  _form.notifyListeners();
                } else {
                  _form.value.uploadOtherDetails = [..._form.value.uploadOtherDetails!, 'No'];
                  _form.notifyListeners();
                }
              },
              prefixIcon: Icon(
                Icons.add,
                color: Colors.white,
                size: 24.sp,
              ),
              text: " Add More",
              style: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
