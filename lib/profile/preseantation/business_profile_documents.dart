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

class BusinessProfileDocument extends HookWidget {
  final ValueNotifier<BusinessProfileDatum> form;
  const BusinessProfileDocument({super.key, required this.form});

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(form);
    final tablet = useListenable(isTablet);
    return Column(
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
                text: getTranslated('uploadbusinessdocumentsproof', context),
                textStyle: TextStyle(
                  fontSize: tablet.value ? 18.sp : 16.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w700,
                ),
              ),
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 8.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HookBuilder(builder: (context) {
                        var _isIncorporationLoading = useState<bool>(false);
                        return ReusableImageDesign(
                          onTap: () {
                            if (_form.value.businessInformationCetificate != null) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ReusableImageView(image: _form.value.businessInformationCetificate),
                                  ));
                            }
                          },
                          isRequired: true,
                          isLabelExcluded: true,
                          excludedLabelText: 'Incorporation Certificate',
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 14.sp : 12.sp,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: AppColor.black,
                          ),
                          uploadoption: false,
                          image: _form.value.businessInformationCetificate,
                          text: 'Incorporation Certificate',
                          height: tablet.value ? 235.h : 150.h,
                          isLoading: _isIncorporationLoading.value,
                          isNetwork: true,
                          closeOnTap: () {
                            _form.value.businessInformationCetificate = null;
                            _form.notifyListeners();
                          },
                          onChanged: (value) {
                            _isIncorporationLoading.value = true;
                            BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                              _isIncorporationLoading.value = false;
                              _form.value.businessInformationCetificate = img;
                              _form.notifyListeners();
                            });
                          },
                        );
                      }),
                      SizedBox(
                        height: 10.h,
                      ),
                      HookBuilder(builder: (context) {
                        var _isGstLoading = useState<bool>(false);
                        return ReusableImageDesign(
                          onTap: () {
                            if (_form.value.businessGstCertificate != null) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ReusableImageView(image: _form.value.businessGstCertificate),
                                  ));
                            }
                          },
                          isRequired: true,
                          isLabelExcluded: true,
                          excludedLabelText: 'GST Certificate',
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 14.sp : 12.sp,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: AppColor.black,
                          ),
                          height: tablet.value ? 235.h : 160.h,
                          uploadoption: false,
                          image: _form.value.businessGstCertificate,
                          text: 'GST Certificate',
                          isLoading: _isGstLoading.value,
                          isNetwork: true,
                          closeOnTap: () {
                            _form.value.businessGstCertificate = null;
                            _form.notifyListeners();
                          },
                          onChanged: (value) {
                            _isGstLoading.value = true;
                            BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                              _isGstLoading.value = false;
                              _form.value.businessGstCertificate = img;
                              _form.notifyListeners();
                            });
                          },
                        );
                        // Container(
                        //     height: 150.h,
                        //     width: double.maxFinite,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.all(
                        //         Radius.circular(6.r),
                        //       ),
                        //       border: Border.all(
                        //         width: 1.w,
                        //         color: Color(0xffA4A4A4),
                        //       ),
                        //     ),
                        //     child: _isGstLoading.value
                        //         ? Container(
                        //             height: 20.h,
                        //             width: 20.w,
                        //             child: Center(
                        //               child: ReusableCircularProgress.circularProgressIndicator(),
                        //             ),
                        //           )
                        //         : _form.value.businessGstCertificate == null || _form.value.businessGstCertificate == 'null'
                        //             ? GestureDetector(
                        //                 onTap: () {
                        //                   ReusableImagePicker().imagePicker(context: context)?.then((file) {
                        //                     if (file != null) {
                        //                       _isGstLoading.value = true;
                        //                       BlocProvider.of<ProfileBloc>(context).personalPhoto(file, false, (img) {
                        //                         _isGstLoading.value = false;
                        //                         _form.value.businessGstCertificate = img;
                        //                         _form.notifyListeners();
                        //                       });
                        //                     }
                        //                   }).catchError((e) {
                        //                     print("Error capturing image $e");
                        //                   });
                        //                 },
                        //                 child: Column(
                        //                   mainAxisAlignment: MainAxisAlignment.center,
                        //                   children: [
                        //                     ReusableSvg(
                        //                       imageName: SvgImages.camera,
                        //                       fit: BoxFit.none,
                        //                     ),
                        //                     SizedBox(
                        //                       height: 2.h,
                        //                     ),
                        //                     ReusableText(
                        //                       text: "businessGstCertificate",
                        //                       color: Color(0xff636363),
                        //                       fontFamily: AppFont.roboto,
                        //                       fontSize: 14.sp,
                        //                     ),
                        //                   ],
                        //                 ),
                        //               )
                        //             : Stack(
                        //                 fit: StackFit.expand,
                        //                 children: [
                        //                   ClipRRect(
                        //                       child: ReusableImage(
                        //                     reusableImageType: ReusableImageType.Network,
                        //                     imageUrl: _form.value.businessGstCertificate,
                        //                     boxFit: BoxFit.cover,
                        //                   )),
                        //                   Positioned(
                        //                     right: 5,
                        //                     top: 5,
                        //                     child: InkWell(
                        //                       onTap: () {
                        //                         _form.value.businessGstCertificate = null;
                        //                         _form.notifyListeners();
                        //                       },
                        //                       child: Icon(
                        //                         AntDesign.closecircle,
                        //                         size: 14.sp,
                        //                         color: AppColor.pinkButton,
                        //                       ),
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ));
                      }),
                      SizedBox(
                        height: 10.h,
                      ),
                      HookBuilder(builder: (context) {
                        var _isBusinessPanLoading = useState<bool>(false);
                        return ReusableImageDesign(
                          onTap: () {
                            if (_form.value.businessPancard != null) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ReusableImageView(image: _form.value.businessPancard),
                                  ));
                            }
                          },
                          isRequired: true,
                          isLabelExcluded: true,
                          excludedLabelText: 'Business PAN',
                          excludedLabelStyle: TextStyle(
                            fontSize: tablet.value ? 14.sp : 12.sp,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: AppColor.black,
                          ),
                          height: tablet.value ? 235.h : 160.h,
                          uploadoption: false,
                          image: _form.value.businessPancard,
                          text: 'Business PAN',
                          isLoading: _isBusinessPanLoading.value,
                          isNetwork: true,
                          closeOnTap: () {
                            _form.value.businessPancard = null;
                            _form.notifyListeners();
                          },
                          onChanged: (value) {
                            _isBusinessPanLoading.value = true;
                            BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                              _isBusinessPanLoading.value = false;
                              _form.value.businessPancard = img;
                              _form.notifyListeners();
                            });
                          },
                        );
                        // Container(
                        //     height: 150.h,
                        //     width: double.maxFinite,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.all(
                        //         Radius.circular(6.r),
                        //       ),
                        //       border: Border.all(
                        //         width: 1.w,
                        //         color: Color(0xffA4A4A4),
                        //       ),
                        //     ),
                        //     child: _isBusinessPanLoading.value
                        //         ? Container(
                        //             height: 20.h,
                        //             width: 20.w,
                        //             child: Center(
                        //               child: ReusableCircularProgress.circularProgressIndicator(),
                        //             ),
                        //           )
                        //         : _form.value.businessPancard == null || _form.value.businessPancard == 'null'
                        //             ? GestureDetector(
                        //                 onTap: () {
                        //                   ReusableImagePicker().imagePicker(context: context)?.then((file) {
                        //                     if (file != null) {
                        //                       _isBusinessPanLoading.value = true;
                        //                       BlocProvider.of<ProfileBloc>(context).personalPhoto(file, false, (img) {
                        //                         _isBusinessPanLoading.value = false;
                        //                         _form.value.businessPancard = img;
                        //                         _form.notifyListeners();
                        //                       });
                        //                     }
                        //                   }).catchError((e) {
                        //                     print("Error capturing image $e");
                        //                   });
                        //                 },
                        //                 child: Column(
                        //                   mainAxisAlignment: MainAxisAlignment.center,
                        //                   children: [
                        //                     ReusableSvg(
                        //                       imageName: SvgImages.camera,
                        //                       fit: BoxFit.none,
                        //                     ),
                        //                     SizedBox(
                        //                       height: 2.h,
                        //                     ),
                        //                     ReusableText(
                        //                       text: "Business PAN",
                        //                       color: Color(0xff636363),
                        //                       fontFamily: AppFont.roboto,
                        //                       fontSize: 14.sp,
                        //                     ),
                        //                   ],
                        //                 ),
                        //               )
                        //             : Stack(
                        //                 fit: StackFit.expand,
                        //                 children: [
                        //                   ClipRRect(
                        //                       child: ReusableImage(
                        //                     reusableImageType: ReusableImageType.Network,
                        //                     imageUrl: _form.value.businessPancard,
                        //                     boxFit: BoxFit.cover,
                        //                   )),
                        //                   Positioned(
                        //                     right: 5,
                        //                     top: 5,
                        //                     child: InkWell(
                        //                       onTap: () {
                        //                         _form.value.businessPancard = null;
                        //                         _form.notifyListeners();
                        //                       },
                        //                       child: Icon(
                        //                         AntDesign.closecircle,
                        //                         size: 14.sp,
                        //                         color: AppColor.pinkButton,
                        //                       ),
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ));
                      }),
                      SizedBox(
                        height: 20.h,
                      ),
                      ReusableText(
                        text: 'Other Documents',
                        fontFamily: AppFont.poppins,
                        fontSize: tablet.value ? 14.sp : 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF000000),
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
                                  if (_form.value.businessElectricWater != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.businessElectricWater),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.businessElectricWater,
                                text: 'Electricity',
                                isLoading: isLoadingFront.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.businessElectricWater = null;
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  isLoadingFront.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    isLoadingFront.value = false;
                                    _form.value.businessElectricWater = img;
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
                                  if (_form.value.businessBankStatementPdf != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.businessBankStatementPdf),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.businessBankStatementPdf,
                                text: 'Bank Passbook',
                                isLoading: isLoadBankPass.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.businessBankStatementPdf = null;
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  isLoadBankPass.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    isLoadBankPass.value = false;
                                    _form.value.businessBankStatementPdf = img;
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
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: HookBuilder(builder: (context) {
                              var isLoadVisitCard = useState<bool>(false);
                              return ReusableImageDesign(
                                onTap: () {
                                  if (_form.value.businessVisitingCard != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.businessVisitingCard),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.businessVisitingCard,
                                text: 'Visiting Card',
                                isLoading: isLoadVisitCard.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.businessVisitingCard = null;
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  isLoadVisitCard.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    isLoadVisitCard.value = false;
                                    _form.value.businessVisitingCard = img;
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
                              var isLoadSalesBill = useState<bool>(false);
                              return ReusableImageDesign(
                                onTap: () {
                                  if (_form.value.businessSaleBillRecord != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.businessSaleBillRecord),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.businessSaleBillRecord,
                                text: 'Sale Bill/Sales Record',
                                isLoading: isLoadSalesBill.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.businessSaleBillRecord = null;
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  isLoadSalesBill.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    isLoadSalesBill.value = false;
                                    _form.value.businessSaleBillRecord = img;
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
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: HookBuilder(builder: (context) {
                              var isLoadingFront = useState<bool>(false);
                              return ReusableImageDesign(
                                onTap: () {
                                  if (_form.value.businessShopPicture != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.businessShopPicture),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.businessShopPicture,
                                text: 'Shop Picture',
                                isLoading: isLoadingFront.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.businessShopPicture = null;
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  isLoadingFront.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    isLoadingFront.value = false;
                                    _form.value.businessShopPicture = img;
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
                              var isLoadOwnerShop = useState<bool>(false);
                              return ReusableImageDesign(
                                onTap: () {
                                  if (_form.value.uploadSelfieWithShop != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.uploadSelfieWithShop),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.uploadSelfieWithShop,
                                text: 'Owner with Shop',
                                isLoading: isLoadOwnerShop.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.uploadSelfieWithShop = null;
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  isLoadOwnerShop.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    isLoadOwnerShop.value = false;
                                    _form.value.uploadSelfieWithShop = img;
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
                            crossAxisSpacing: 2,
                            mainAxisSpacing: 0,
                            mainAxisExtent: 140.h,
                          ),
                          itemCount: _form.value.businessOtherDocment?.length ?? 0,
                          itemBuilder: (BuildContext context, int gridIndex) {
                            return HookBuilder(builder: (context) {
                              var _isLoadOther = useState<bool>(false);
                              return ReusableImageDesign(
                                onTap: () {
                                  if (_form.value.businessOtherDocment != null) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReusableImageView(image: _form.value.businessOtherDocment![gridIndex]),
                                        ));
                                  }
                                },
                                height: tablet.value ? 130.h : 98.h,
                                uploadoption: false,
                                image: _form.value.businessOtherDocment![gridIndex],
                                text: 'Other Documents',
                                isLoading: _isLoadOther.value,
                                isNetwork: true,
                                closeOnTap: () {
                                  _form.value.businessOtherDocment!.removeAt(gridIndex);
                                  _form.notifyListeners();
                                },
                                onChanged: (value) {
                                  _isLoadOther.value = true;
                                  BlocProvider.of<ProfileBloc>(context).personalPhoto(value, true, (img) {
                                    _isLoadOther.value = false;
                                    _form.value.businessOtherDocment![gridIndex] = img;
                                    _form.notifyListeners();
                                  });
                                },
                              );
                            });
                          }),
                      Center(
                        child: ReusableButton(
                          isBoxDecoration: false,
                          hight: tablet.value ? 53.h : 43.h,
                          borderRadius: 6.r,
                          width: double.maxFinite,
                          elevation: WidgetStatePropertyAll(0),
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          onPressed: () {
                            if (_form.value.businessOtherDocment == null) {
                              _form.value.businessOtherDocment = ['No'];
                            } else {
                              _form.value.businessOtherDocment?.add('No');
                            }
                            _form.notifyListeners();
                          },
                          prefixIcon: Icon(
                            Icons.add,
                            color: const Color.fromRGBO(255, 255, 255, 1),
                            size: 24.sp,
                          ),
                          text: " Add More",
                          style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
