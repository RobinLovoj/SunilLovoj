// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/csc_list/bloc/csc_bloc.dart';
import 'package:lovoj/app/csc_list/bloc/csc_event.dart';
import 'package:lovoj/app/csc_list/bloc/csc_state.dart';
import 'package:lovoj/app/csc_list/model/csc_model.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class CscWidget extends HookWidget with ValidationMixin {
  const CscWidget({
    this.country,
    this.state,
    this.city,
    this.pincode,
    this.onCountryChange,
    this.onStateChange,
    this.onCityChange,
    this.onPincodeChange,
    this.axis = Axis.horizontal,
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.showPincode = true,
    this.gap,
    this.height,
  });
  final Axis? axis;
  final String? country;
  final String? state;
  final String? city;
  final String? pincode;
  final ValueChanged? onCountryChange;
  final ValueChanged? onStateChange;
  final ValueChanged? onCityChange;
  final ValueChanged? onPincodeChange;
  final Color? borderColor;
  final double? borderWidth;
  final double? borderRadius;
  final bool showPincode;
  final double? gap;
  final double? height;

  @override
  Widget build(BuildContext context) {
    var _country = useState<List<CscModel>>([]);
    var _selectedCountry = useState<CscModel>(CscModel());
    var _selectedState = useState<CSState>(CSState());
    var _SelectedCity = useState<City>(City());
    var _pincode = useTextEditingController();
    var _loading = useState<bool>(false);
    final _list = useListenable(countryList);
    final tablet = useListenable(isTablet);

    useEffect(() {
      if (_list.value.isEmpty) {
        BlocProvider.of<CscBloc>(context).add(CscListEvent());
        _loading.value = true;
      } else {
        _country.value = List.from(_list.value);
        if (country != null && country!.isNotEmpty) {
          CscModel? _temp =
              _country.value.where((e) => e.name == country).firstOrNull;
          if (_temp != null) {
            _selectedCountry.value = _temp;
            _selectedCountry.notifyListeners();
          }
          if (state != null && state!.isNotEmpty) {
            CSState? _temp = _selectedCountry.value.state!
                .where((e) => e.name == state)
                .firstOrNull;
            if (_temp != null) {
              _selectedState.value = _temp;
              _selectedState.notifyListeners();
            }
            if (city != null && city!.isNotEmpty) {
              City? _temp = _selectedState.value.city!
                  .where((e) => e.name == city)
                  .firstOrNull;
              if (_temp != null) {
                _SelectedCity.value = _temp;
                _SelectedCity.notifyListeners();
              }
            }
          }
        }
      }

      if (pincode != null) {
        _pincode.text = pincode ?? '';
      }
      return () {};
    }, []);

    void showSheet(
        {Function(String value)? onChange,
        List<String>? items,
        String title = 'Choose Country',
        String hintText = 'Search Country'}) {
      showModalBottomSheet(
          context: context,
          backgroundColor: Colors.white,
          enableDrag: false,
          barrierColor: Colors.black.withValues(alpha: 0.6),
          showDragHandle: false,
          useSafeArea: true,
          useRootNavigator: true,
          isDismissible: true,
          isScrollControlled: true,
          elevation: 5,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.w),
            topRight: Radius.circular(16.w),
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
          )),
          builder: (_) {
            return HookBuilder(builder: (context) {
              var _filterCountry =
                  useState<List<String>>(List.from(items ?? []));
              return Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                  height: 550.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: title,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                          ReusableCloseIcon(
                            size: 16.sp,
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      ReusableTextField(
                        boderRadius: 15.w,
                        inputType: TextInputType.text,
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            List<String> _temp =
                                List.from(_filterCountry.value);
                            _filterCountry.value = _temp
                                .where((e) => e
                                    .toString()
                                    .trim()
                                    .toLowerCase()
                                    .contains(value.trim().toLowerCase()))
                                .toList();
                            _filterCountry.notifyListeners();
                          } else {
                            _filterCountry.value = List.from(items ?? []);
                          }
                        },
                        focusedBorderColor: AppColor.pinkButton,
                        color: Color(0xffe8e6ea),
                        enableBorderColor: Color(0xffe8e6ea),
                        hintColor: Color(0xff8C8C8C),
                        borderWidth: 1.w,
                        hintText: hintText,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.w),
                          borderSide: BorderSide(
                            width: 1.w,
                            color: Color(0xffe8e6ea),
                          ),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child:
                              Container(height: 58.h, child: SizedBox.shrink()),
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: _filterCountry.value.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              child: Container(
                                height: 30.h,
                                padding: EdgeInsets.symmetric(horizontal: 12.w),
                                margin: EdgeInsets.only(bottom: 10.h),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: ReusableText(
                                  text: _filterCountry.value[index],
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                              onTap: () {
                                if (onChange != null) {
                                  onChange(_filterCountry.value[index]);
                                }
                                Navigator.pop(context);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ));
            });
          });
    }

    return BlocConsumer<CscBloc, CscState>(
      listener: (context, cscstate) {
        if (cscstate is CscListState) {
          _country.value = cscstate.cscModel;
          _country.notifyListeners();
          _loading.value = false;
          _loading.notifyListeners();
          if (country != null && country!.isNotEmpty) {
            CscModel? _temp =
                _country.value.where((e) => e.name == country).firstOrNull;
            if (_temp != null) {
              _selectedCountry.value = _temp;
              _selectedCountry.notifyListeners();
            }
            if (state != null && state!.isNotEmpty) {
              CSState? _temp = _selectedCountry.value.state!
                  .where((e) => e.name == state)
                  .firstOrNull;
              if (_temp != null) {
                _selectedState.value = _temp;
                _selectedState.notifyListeners();
              }
              if (city != null && city!.isNotEmpty) {
                City? _temp = _selectedState.value.city!
                    .where((e) => e.name == city)
                    .firstOrNull;
                if (_temp != null) {
                  _SelectedCity.value = _temp;
                  _SelectedCity.notifyListeners();
                }
              }
            }
          }
        }
        if (cscstate is FullAddressState &&
            cscstate.addressModel.address != null) {
          if (cscstate.addressModel.address!.country != null) {
            CscModel? _temp = _country.value
                .where((e) => e.name == cscstate.addressModel.address!.country)
                .firstOrNull;
            if (_temp != null) {
              _selectedCountry.value = _temp;
              _selectedCountry.notifyListeners();
              if (onCountryChange != null) {
                onCountryChange!(_temp.name);
              }
              if (cscstate.addressModel.address!.state != null) {
                CSState? _temp = _selectedCountry.value.state!
                    .where(
                        (e) => e.name == cscstate.addressModel.address!.state)
                    .firstOrNull;
                if (_temp != null) {
                  _selectedState.value = _temp;
                  _selectedState.notifyListeners();
                  if (onStateChange != null) {
                    onStateChange!(_temp.name);
                  }

                  if (cscstate.addressModel.address!.city != null) {
                    City? _temp = _selectedState.value.city!
                        .where((e) =>
                            e.name == cscstate.addressModel.address!.city)
                        .firstOrNull;
                    if (_temp != null) {
                      _SelectedCity.value = _temp;
                      _SelectedCity.notifyListeners();
                      if (onCityChange != null) {
                        onCityChange!(_temp.name);
                      }
                    }
                    if (cscstate.addressModel.address!.postcode != null) {
                      _pincode.text =
                          cscstate.addressModel.address!.postcode ?? '';
                      if (onPincodeChange != null) {
                        onPincodeChange!(_pincode.text);
                      }
                    }
                  }
                }
              }
            }
          }
        }
      },
      builder: (context, cscstate) {
        return _loading.value
            ? Center(
                child: Column(
                  children: [
                    ReusableCircularProgress.dotProgressIndicator(),
                    SizedBox(
                      height: 5.h,
                    ),
                    ReusableText(
                      text: "Fetching Available Countries",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColor.black,
                    )
                  ],
                ),
              )
            : axis == Axis.horizontal
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: GestureDetector(
                              onTap: () {
                                showSheet(
                                  items: _country.value.isEmpty
                                      ? []
                                      : _country.value
                                          .map((e) => e.name ?? '??')
                                          .toList(),
                                  onChange: (value) {
                                    CscModel _temp = _country.value
                                        .where((e) => e.name == value)
                                        .first;
                                    _selectedCountry.value = _temp;
                                    _selectedCountry.notifyListeners();
                                    if (onCountryChange != null) {
                                      onCountryChange!(value);
                                    }
                                    _selectedState.value = CSState();
                                    _selectedState.notifyListeners();
                                    if (onStateChange != null) {
                                      onStateChange!(null);
                                    }
                                    _SelectedCity.value = City();
                                    _SelectedCity.notifyListeners();
                                    if (onCityChange != null) {
                                      onCityChange!(null);
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height: tablet.value ? 54.h : 47.h,
                                width: 170.w,
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  border: Border.all(
                                      color: Color(0xff000000)
                                          .withValues(alpha: 0.3),
                                      width: 1.w),
                                  borderRadius:
                                      BorderRadiusDirectional.circular(
                                          borderRadius ?? 15.r),
                                ),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12.w, vertical: 12.h),
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: _selectedCountry.value.name ??
                                          'Country',
                                      textStyle: TextStyle(
                                        fontSize: 14.sp,
                                        color:
                                            _selectedCountry.value.name != null
                                                ? AppColor.black
                                                : Color(0xff747474),
                                        fontWeight: FontWeight.w400,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                    Icon(
                                      MaterialIcons.arrow_forward_ios,
                                      color: AppColor.pinkButton,
                                      size: 16.sp,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: showPincode ? 10.w : 0,
                          ),
                          showPincode
                              ? Expanded(
                                  flex: 1,
                                  child: ReusableTextField(
                                    fillColor: Color(0xffFFFFFF),
                                    hintText: getTranslated('pincode', context),
                                    textFormFiledHeight:
                                        tablet.value ? 57.h : 47.h,
                                    controller: _pincode,
                                    hintColor: Color(0xffA4A4A4),
                                    boderRadius: borderRadius ?? 15.r,
                                    keyboard: TextInputType.number,
                                    validationType:
                                        TextFormFieldInputValidationType
                                            .PinCode,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(6),
                                    ],
                                    // validator: (p0) => validateMPin(p0),
                                    onChanged: onPincodeChange,
                                  ),
                                )
                              : SizedBox.shrink(),
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: GestureDetector(
                              onTap: () {
                                showSheet(
                                  items: _selectedCountry.value.name == null
                                      ? []
                                      : _selectedCountry.value.state!
                                          .map((e) => e.name ?? '??')
                                          .toList(),
                                  title: 'Choose State',
                                  hintText: 'Search State',
                                  onChange: (value) {
                                    CSState _temp = _selectedCountry
                                        .value.state!
                                        .where((e) => e.name == value)
                                        .first;
                                    _selectedState.value = _temp;
                                    _selectedState.notifyListeners();
                                    if (onStateChange != null) {
                                      onStateChange!(value);
                                    }
                                    _SelectedCity.value = City();
                                    _SelectedCity.notifyListeners();
                                    if (onCityChange != null) {
                                      onCityChange!(null);
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height: tablet.value ? 54.h : 47.h,
                                width: 170.w,
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  border: Border.all(
                                      color: Color(0xff000000)
                                          .withValues(alpha: 0.3),
                                      width: 1.w),
                                  borderRadius:
                                      BorderRadiusDirectional.circular(
                                          borderRadius ?? 15.r),
                                ),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12.w, vertical: 12.h),
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text:
                                          _selectedState.value.name ?? 'State',
                                      textStyle: TextStyle(
                                        fontSize: 14.sp,
                                        color: _selectedState.value.name != null
                                            ? AppColor.black
                                            : Color(0xff747474),
                                        fontWeight: FontWeight.w400,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                    Icon(
                                      MaterialIcons.arrow_forward_ios,
                                      color: AppColor.pinkButton,
                                      size: 16.sp,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            flex: 1,
                            child: GestureDetector(
                              onTap: () {
                                showSheet(
                                  items: _selectedState.value.name == null
                                      ? []
                                      : _selectedState.value.city!
                                          .map((e) => e.name ?? '??')
                                          .toList(),
                                  title: 'Choose City',
                                  hintText: 'Search City',
                                  onChange: (value) {
                                    City _temp = _selectedState.value.city!
                                        .where((e) => e.name == value)
                                        .first;
                                    _SelectedCity.value = _temp;
                                    _SelectedCity.notifyListeners();
                                    if (onCityChange != null) {
                                      onCityChange!(value);
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height: tablet.value ? 54.h : 47.h,
                                width: 170.w,
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  border: Border.all(
                                      color: Color(0xff000000)
                                          .withValues(alpha: 0.3),
                                      width: 1.w),
                                  borderRadius:
                                      BorderRadiusDirectional.circular(
                                          borderRadius ?? 15.r),
                                ),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12.w, vertical: 12.h),
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: _SelectedCity.value.name ?? 'City',
                                      textStyle: TextStyle(
                                        fontSize: 14.sp,
                                        color: _SelectedCity.value.name != null
                                            ? AppColor.black
                                            : Color(0xff747474),
                                        fontWeight: FontWeight.w400,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                    Icon(
                                      MaterialIcons.arrow_forward_ios,
                                      color: AppColor.pinkButton,
                                      size: 16.sp,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                : Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Country',
                            textStyle: TextStyle(
                              fontSize: 14.sp,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              showSheet(
                                items: _country.value.isEmpty
                                    ? []
                                    : _country.value
                                        .map((e) => e.name ?? '??')
                                        .toList(),
                                onChange: (value) {
                                  CscModel _temp = _country.value
                                      .where((e) => e.name == value)
                                      .first;
                                  _selectedCountry.value = _temp;
                                  _selectedCountry.notifyListeners();
                                  if (onCountryChange != null) {
                                    onCountryChange!(value);
                                  }
                                  _selectedState.value = CSState();
                                  _selectedState.notifyListeners();
                                  if (onStateChange != null) {
                                    onStateChange!(null);
                                  }
                                  _SelectedCity.value = City();
                                  _SelectedCity.notifyListeners();
                                  if (onCityChange != null) {
                                    onCityChange!(null);
                                  }
                                },
                              );
                            },
                            child: Container(
                              height: height ?? 47.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                border: Border.all(
                                    color: Color(0xff000000)
                                        .withValues(alpha: 0.3),
                                    width: 1.w),
                                borderRadius: BorderRadiusDirectional.circular(
                                    borderRadius ?? 15.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 12.h),
                              alignment: Alignment.centerLeft,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: _selectedCountry.value.name ??
                                        'Country',
                                    textStyle: TextStyle(
                                      fontSize: 14.sp,
                                      color: _selectedCountry.value.name != null
                                          ? AppColor.black
                                          : Color(0xff747474),
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                  Icon(
                                    MaterialIcons.arrow_forward_ios,
                                    color: AppColor.pinkButton,
                                    size: 16.sp,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: showPincode ? (gap ?? 20.h) : 0,
                      ),
                      showPincode
                          ? ReusableTextField(
                              textFormFiledHeight: 55.h,
                              isLabelExcluded: true,
                              excludedLabelText: 'Pincode',
                              excludedLabelStyle: TextStyle(
                                fontSize: 14.sp,
                                color: Color(0xff000000),
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                              ),
                              fillColor: Color(0xffFFFFFF),
                              hintText: getTranslated('pincode', context),
                              controller: _pincode,
                              hintColor: Color(0xffA4A4A4),
                              boderRadius: borderRadius ?? 15.r,
                              // border: OutlineInputBorder(
                              //     borderSide: BorderSide(
                              //   color: borderColor ?? Color(0xffE8E6EA),
                              // )),

                              keyboard: TextInputType.number,
                              validationType:
                                  TextFormFieldInputValidationType.PinCode,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(6),
                              ],
                              validator: (p0) => validateMPin(p0),
                              onChanged: onPincodeChange,
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        height: (gap ?? 20.h),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'State',
                            textStyle: TextStyle(
                              fontSize: 14.sp,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              if (_selectedCountry.value.name != null) {
                                showSheet(
                                  items: _selectedCountry.value.state!
                                      .map((e) => e.name ?? '??')
                                      .toList(),
                                  title: 'Choose State',
                                  hintText: 'Search State',
                                  onChange: (value) {
                                    CSState _temp = _selectedCountry
                                        .value.state!
                                        .where((e) => e.name == value)
                                        .first;
                                    _selectedState.value = _temp;
                                    _selectedState.notifyListeners();
                                    if (onStateChange != null) {
                                      onStateChange!(value);
                                    }
                                    _SelectedCity.value = City();
                                    _SelectedCity.notifyListeners();
                                    if (onCityChange != null) {
                                      onCityChange!(null);
                                    }
                                  },
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Please select country first',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: AppFont.poppins,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    backgroundColor: AppColor.pinkButton,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                            child: Container(
                              height: height ?? 47.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                border: Border.all(
                                    color: Color(0xff000000)
                                        .withValues(alpha: 0.3),
                                    width: 1.w),
                                borderRadius: BorderRadiusDirectional.circular(
                                    borderRadius ?? 15.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 12.h),
                              alignment: Alignment.centerLeft,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: _selectedState.value.name ?? 'State',
                                    textStyle: TextStyle(
                                      fontSize: 14.sp,
                                      color: _selectedState.value.name != null
                                          ? AppColor.black
                                          : Color(0xff747474),
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                  Icon(
                                    MaterialIcons.arrow_forward_ios,
                                    color: AppColor.pinkButton,
                                    size: 16.sp,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: (gap ?? 20.h),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'City',
                            textStyle: TextStyle(
                              fontSize: 14.sp,
                              color: AppColor.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              showSheet(
                                items: _selectedState.value.name == null
                                    ? []
                                    : _selectedState.value.city!
                                        .map((e) => e.name ?? '??')
                                        .toList(),
                                title: 'Choose City',
                                hintText: 'Search City',
                                onChange: (value) {
                                  City _temp = _selectedState.value.city!
                                      .where((e) => e.name == value)
                                      .first;
                                  _SelectedCity.value = _temp;
                                  _SelectedCity.notifyListeners();
                                  if (onCityChange != null) {
                                    onCityChange!(value);
                                  }
                                },
                              );
                            },
                            child: Container(
                              height: height ?? 47.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                border: Border.all(
                                    color: Color(0xff000000)
                                        .withValues(alpha: 0.3),
                                    width: 1.w),
                                borderRadius: BorderRadiusDirectional.circular(
                                    borderRadius ?? 15.r),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.w, vertical: 12.h),
                              alignment: Alignment.centerLeft,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: _SelectedCity.value.name ?? 'City',
                                    textStyle: TextStyle(
                                      fontSize: 14.sp,
                                      color: _SelectedCity.value.name != null
                                          ? AppColor.black
                                          : Color(0xff747474),
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                  Icon(
                                    MaterialIcons.arrow_forward_ios,
                                    color: AppColor.pinkButton,
                                    size: 16.sp,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
      },
    );
  }
}
