import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/coupons_and_tax/widget/animated_switch.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/widget/modal_texile.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class SetupModelStepPage extends HookWidget with ValidationMixin {
  SetupModelStepPage();

  @override
  Widget build(BuildContext context) {
    var _fabrImage = useState<String>('');

    var _dropdownList = useState<List<GettingFabItem>>([]);
    final _dashNumber = useTextEditingController();
    final _givenController = useTextEditingController();
    final _fabNameController = useTextEditingController();
    var _form = useListenable(addFabricForm);
    final _formkey = useFormKey();
    final tablet = useListenable(isTablet);
    useEffect(() {
      Future.microtask(() {
        _fabNameController.text = _form.value.fabName ?? '';
        _givenController.text = _form.value.fabNumber ?? '';
        _dashNumber.text = _form.value.fabDashNumber ?? '';
        _fabrImage.value = _form.value.fabImage ?? '';
        BlocProvider.of<AddFabricBloc>(context).add(GetFabricEvent());
        if (_form.value.tilex == null) {
          _form.value.tilex = '5';
        }
        if (_form.value.tiley == null) {
          _form.value.tiley = '5';
        }
        if (_form.value.rotation == null) {
          _form.value.rotation = '0';
        }
      });
      return () {};
    }, []);

    void modelStyleSheet() {
      showModalBottomSheet(
        context: context,
        elevation: 10,
        isScrollControlled: true,
        showDragHandle: false,
        barrierColor: Colors.black.withValues(alpha: 0.7),
        enableDrag: false,
        backgroundColor: AppColor.white,
        useSafeArea: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12.r),
            topRight: Radius.circular(12.r),
          ),
        ),
        builder: (context) {
          return HookBuilder(builder: (context) {
            var modelController = useState<InAppWebViewController?>(null);
            var _fromData = useListenable(_form);
            var _isModelLoaded = useState<bool>(false);
            void updateTexture({String tileX = '5', String tileY = '5', String rotation = '0'}) {
              if (modelController.value != null) {
                try {
                  modelController.value?.evaluateJavascript(source: '''
                  testFunc("${_fabrImage.value}",$tileX,$tileY,$rotation,"${_fromData.value.fabricCategory}",${_fromData.value.glossy})
                  ''');
                  // debugPrint("Executing: ${'''testFunc("${_fabrImage.value}",$tileX,$tileY,$rotation,"${_form.value.fabricCategory}",${_form.value.glossy})'''}");
                } catch (e) {
                  debugPrint("Error in Model Controller : $e");
                }
              }
            }

            return Container(
              width: double.maxFinite,
              height: tablet.value ? 830.h : 780.h,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: "3D Setup",
                          fontSize: tablet.value ? 20.sp : 18.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        ),
                        ReusableCloseIcon(
                          onTap: () => context.pop(),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: _isModelLoaded.value ? 10.h : 0,
                  ),
                  _isModelLoaded.value
                      ? Padding(
                          padding: EdgeInsets.only(
                            left: 12.w,
                            right: 12.w,
                          ),
                          child: Column(
                            spacing: 10.h,
                            children: [
                              PopOverDropDown(
                                itemMenuBackgroundColor: Color(0xffffffff),
                                height: tablet.value ? 60.h : 50.h,
                                itemHeight: 54.h,
                                itemMenuWidth: tablet.value ? 360.w : 340.w,
                                itemMenuHeight: (54.h * _dropdownList.value.length) < 600.h
                                    ? 54.h * _dropdownList.value.length
                                    : 340.h,
                                isLabelExcluded: false,
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                ),
                                excludedLabelText: 'Fabric Category',
                                hintText: 'Select Fabric Category',
                                hintTextStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  color: Color(0xff747474),
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                ),
                                borderDecoration: BoxDecoration(
                                  border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                                  borderRadius: BorderRadiusDirectional.circular(12.w),
                                ),
                                items: _dropdownList.value
                                    .map((e) => e.fabricCategory.toString())
                                    .toList()
                                    .map((e) => PopOverMenuItem(value: e, title: e))
                                    .toList(),
                                selectedColor: AppColor.pinkButton,
                                selectedTextColor: Colors.white,
                                value: _form.value.fabricCategory ?? '',
                                onChange: (value) {
                                  _form.value.fabricCategory = value;
                                  _form.notifyListeners();
                                  updateTexture(
                                      tileX: _form.value.tilex ?? '5',
                                      tileY: _form.value.tiley ?? '5',
                                      rotation: _form.value.rotation ?? '0');
                                },
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: "Glossy",
                                    fontSize: tablet.value ? 18.sp : 16.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  ResuableSwitch(
                                    height: tablet.value ? 35.h : 30.h,
                                    width: 55.w,
                                    shadowColor: Colors.transparent,
                                    activeColor: AppColor.pinkButton,
                                    inactiveColor: AppColor.greyText,
                                    isActive: _form.value.glossy,
                                    thumbHeight: 22.w,
                                    thumbWidth: 22.w,
                                    onChanged: (value) {
                                      _form.value.glossy = !_form.value.glossy;
                                      _form.notifyListeners();
                                      updateTexture(
                                          tileX: _form.value.tilex ?? '5',
                                          tileY: _form.value.tiley ?? '5',
                                          rotation: _form.value.rotation ?? '0');
                                    },
                                    showIcon: false,
                                  )
                                ],
                              ),
                            ],
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(height: 15.h),
                  Container(
                    width: tablet.value ? 380.w : 360.w,
                    height: tablet.value ? 390.h : 360.h,
                    decoration: BoxDecoration(
                        color: Color(0xff000000).withAlpha(2),
                        borderRadius: BorderRadiusDirectional.circular(9),
                        border: Border.all(color: Color(0xffE7E7F6), width: 1.w)),
                    child: ModalTexileView(
                      height: tablet.value ? 380.h : 360.h,
                      imageUrl: _fabrImage.value,
                      onWebViewCreated: (ctrl) {
                        modelController.value = ctrl;
                      },
                      onLoadFinished: (ctrl) {
                        _isModelLoaded.value = true;
                        debugPrint("Update texture ${_fabrImage.value}");
                        updateTexture(
                            tileX: _form.value.tilex ?? '5',
                            tileY: _form.value.tiley ?? '5',
                            rotation: _form.value.rotation ?? '0');
                      },
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    child: Column(
                      children: [
                        HookBuilder(builder: (ctx) {
                          var _tileX = useState<double>(5.0);
                          var parsedTileX = useState<double>(5.0);
                          useEffect(() {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              String tilexValue = _form.value.tilex ?? '5';
                              try {
                                parsedTileX.value = double.parse(tilexValue);
                                _tileX.value = parsedTileX.value;
                                _tileX.notifyListeners();
                              } catch (e) {
                                print('Error parsing tilex value: $e');
                              }
                            });
                            return () {};
                          }, [_tileX.value]);

                          return Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: "Tile X",
                                    fontSize: tablet.value ? 16.sp : 14.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  ReusableText(
                                    text: _tileX.value.toStringAsFixed(0),
                                    fontSize: tablet.value ? 16.sp : 14.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: double.maxFinite,
                                child: Slider(
                                  min: 0,
                                  max: 100,
                                  label: _tileX.value.toStringAsFixed(0),
                                  activeColor: AppColor.pinkText,
                                  inactiveColor: Color(0xffFDDEF8),
                                  thumbColor: AppColor.pinkButton,
                                  value: parsedTileX.value,
                                  onChanged: (value) {
                                    _form.value.tilex = value.toStringAsFixed(0);
                                    _form.notifyListeners();
                                    _tileX.value = value;
                                    _tileX.notifyListeners();
                                    updateTexture(
                                        tileY: _form.value.tiley ?? '5',
                                        tileX: _form.value.tilex ?? '5',
                                        rotation: _form.value.rotation ?? '0');
                                  },
                                ),
                              ),
                            ],
                          );
                        }),
                        SizedBox(height: 4.h),
                        HookBuilder(builder: (ctx) {
                          var _tileY = useState<double>(5.0);
                          var parsedTileY = useState<double>(5.0);
                          useEffect(() {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              String tileyValue = _form.value.tiley ?? '5';
                              try {
                                parsedTileY.value = double.parse(tileyValue);
                                _tileY.value = parsedTileY.value;
                                _tileY.notifyListeners();
                              } catch (e) {
                                print('Error parsing tilex value: $e');
                              }
                            });
                            return () {};
                          }, [_tileY.value]);
                          return Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: "Tile Y",
                                    fontSize: tablet.value ? 16.sp : 14.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  ReusableText(
                                    text: _tileY.value.toStringAsFixed(0),
                                    fontSize: 14.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                  )
                                ],
                              ),
                              SizedBox(
                                width: double.maxFinite,
                                child: Slider(
                                  min: 0,
                                  max: 100,
                                  label: _tileY.value.toStringAsFixed(0),
                                  activeColor: AppColor.pinkText,
                                  inactiveColor: Color(0xffFDDEF8),
                                  thumbColor: AppColor.pinkButton,
                                  value: parsedTileY.value,
                                  onChanged: (value) {
                                    _form.value.tiley = value.toStringAsFixed(0);
                                    _form.notifyListeners();
                                    _tileY.value = value;

                                    updateTexture(
                                        tileY: _form.value.tiley ?? '5',
                                        tileX: _form.value.tilex ?? '5',
                                        rotation: _form.value.rotation ?? '0');
                                  },
                                ),
                              ),
                            ],
                          );
                        }),
                        SizedBox(height: 4.h),
                        HookBuilder(
                          builder: (ctx) {
                            var _rotation = useState<double>(0.0);
                            var parsedRotation = useState<double>(0.0);
                            useEffect(() {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                String rotationValue = _form.value.rotation ?? '0';

                                try {
                                  parsedRotation.value = double.parse(rotationValue);
                                  _rotation.value = parsedRotation.value;
                                  _rotation.notifyListeners();
                                } catch (e) {
                                  print('Error parsing tilex value: $e');
                                }
                              });
                              return () {};
                            }, [_rotation.value]);
                            return Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: "Rotation",
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    ReusableText(
                                      text: _rotation.value.toStringAsFixed(0),
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: Slider(
                                    min: 0,
                                    max: 180,
                                    label: _rotation.value.toStringAsFixed(0),
                                    activeColor: AppColor.pinkText,
                                    inactiveColor: Color(0xffFDDEF8),
                                    thumbColor: AppColor.pinkButton,
                                    value: parsedRotation.value,
                                    onChanged: (value) {
                                      _form.value.rotation = value.toStringAsFixed(0);
                                      _form.notifyListeners();
                                      _rotation.value = value;
                                      _rotation.notifyListeners();
                                      updateTexture(
                                          tileY: _form.value.tiley ?? '5',
                                          tileX: _form.value.tilex ?? '5',
                                          rotation: _form.value.rotation ?? '0');
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          });
        },
      );
    }

    void fabricDetailSheet() {
      showModalBottomSheet(
        context: context,
        elevation: 10,
        showDragHandle: true,
        barrierColor: Colors.black.withValues(alpha: 0.7),
        enableDrag: false,
        backgroundColor: AppColor.white,
        useSafeArea: true,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12.r),
            topRight: Radius.circular(12.r),
          ),
        ),
        builder: (context) {
          return HookBuilder(builder: (context) {
            final tablet = useListenable(isTablet);
            return Container(
              width: double.maxFinite,
              height: tablet.value ? 518.h : 420.h + MediaQuery.of(context).viewInsets.bottom,
              padding: MediaQuery.of(context).viewInsets,
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: "Fabric Details",
                          fontSize: tablet.value ? 20.sp : 18.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        ),
                        ReusableCloseIcon(
                          onTap: () => context.pop(),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    child: HookBuilder(builder: (context) {
                      var _generatingDash = useState<bool>(false);
                      return Column(
                        children: [
                          ReusableTextField(
                            controller: _fabNameController,
                            hintText: "Enter Fabric Name",
                            hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                            validator: (p0) => isEmptyText(text: p0),
                            maxLine: 1,
                            isLabelExcluded: true,
                            color: AppColor.pinkButton,
                            hintStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                              color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            boderRadius: 12.w,
                            enableBorderColor: Color(0xffE7E7F6),
                            borderWidth: 1.w,
                            excludedLabelText: "Enter Fabric Name",
                            excludedLabelStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                            ),
                            textFormFiledHeight: tablet.value ? 59.h : 54.h,
                            onChanged: (value) {
                              _form.value.fabName = value;
                              _form.notifyListeners();
                            },
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          ReusableTextField(
                            onChanged: (value) {
                              _form.value.fabNumber = value;
                              _form.notifyListeners();
                            },
                            readOnly: _form.value.isCopy,
                            controller: _givenController,
                            hintText: "Enter Fabric Number",
                            hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                            validator: (p0) => isEmptyText(text: p0),
                            maxLine: 1,
                            isLabelExcluded: true,
                            color: AppColor.pinkButton,
                            hintStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                              color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            boderRadius: 12.w,
                            enableBorderColor: Color(0xffE7E7F6),
                            borderWidth: 1.w,
                            excludedLabelText: "Enter Fabric Number",
                            excludedLabelStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                            ),
                            textFormFiledHeight: tablet.value ? 59.h : 54.h,
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          ReusableTextField(
                            readOnly: true,
                            controller: _dashNumber,
                            hintText: "Generate Fabric Dash Number",
                            hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                            validator: (p0) => isEmptyText(text: p0),
                            maxLine: 1,
                            isLabelExcluded: true,
                            color: AppColor.pinkButton,
                            hintStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                              color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            boderRadius: 12.w,
                            enableBorderColor: Color(0xffE7E7F6),
                            borderWidth: 1.w,
                            excludedLabelText: "Enter Fabric Dash Number",
                            excludedLabelStyle: TextStyle(
                              fontSize: tablet.value ? 16.sp : 14.sp,
                            ),
                            textFormFiledHeight: tablet.value ? 59.h : 54.h,
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableButton(
                                width: tablet.value ? 224.w : 217.w,
                                hight: tablet.value ? 46.h : 43.h,
                                isLoading: _generatingDash.value,
                                elevation: WidgetStatePropertyAll(0),
                                shadowColor: WidgetStatePropertyAll(Colors.transparent),
                                onPressed: () {
                                  if (_givenController.text.trim().isNotEmpty &&
                                      _dashNumber.text.trim().isEmpty &&
                                      !_generatingDash.value &&
                                      _form.value.isCopy == false) {
                                    _generatingDash.value = true;
                                    BlocProvider.of<AddFabricBloc>(context)
                                        .generateDashNumber(DashNumberEvent(
                                      dashNumber:
                                          '${context.read<GlobalDataCubit>().storeNumber}${_givenController.text.toString()}',
                                    ))
                                        .then((value) {
                                      _generatingDash.value = false;
                                      _dashNumber.text = value;
                                      _form.value.fabDashNumber = value;
                                      _form.notifyListeners();
                                    }).catchError((e) {
                                      _generatingDash.value = false;
                                      print(e);
                                    });
                                  }
                                },
                                text: "GENERATE FABRIC NUMBER",
                                textColor: Colors.white,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                              ),
                              ReusableButton(
                                width: tablet.value ? 98.w : 89.w,
                                hight: tablet.value ? 46.h : 43.h,
                                elevation: WidgetStatePropertyAll(0),
                                shadowColor: WidgetStatePropertyAll(Colors.transparent),
                                onPressed: () {
                                  if (!_form.value.isCopy) _dashNumber.clear();
                                },
                                text: "CLEAR",
                                textColor: Colors.black,
                                buttonBackgroundColor: Color(0xffd9d9d9),
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            );
          });
        },
      );
    }

    return BlocConsumer<AddFabricBloc, GetFabricState>(
      listener: (context, state) {
        if (state is GetFabricDropDownState &&
            state.dropdowns.gettingFabItem != null &&
            state.dropdowns.gettingFabItem!.isNotEmpty) {
          _dropdownList.value = state.dropdowns.gettingFabItem ?? [];
          _dropdownList.notifyListeners();
        }
      },
      builder: (context, state) => state is GetFabricLoading
          ? Center(
              child: CircularProgressIndicator(
                color: AppColor.pinkButton,
              ),
            )
          : Form(
              key: _formkey,
              child: Container(
                width: double.maxFinite,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    PopOverDropDown(
                      itemMenuBackgroundColor: Color(0xffffffff),
                      height: tablet.value ? 56.sp : 50.h,
                      itemHeight: tablet.value ? 56.h : 54.h,
                      itemMenuWidth: 340.w,
                      itemMenuHeight:
                          (54.h * _dropdownList.value.length) < 550.h ? 54.h * _dropdownList.value.length : 340.h,
                      isLabelExcluded: true,
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                      excludedLabelText: 'Fabric Category',
                      hintText: 'Select Fabric Category',
                      hintTextStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      borderDecoration: BoxDecoration(
                        border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                        borderRadius: BorderRadiusDirectional.circular(12.w),
                      ),
                      items: _dropdownList.value
                          .map((e) => e.fabricCategory.toString())
                          .toList()
                          .map((e) => PopOverMenuItem(value: e, title: e))
                          .toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      value: _form.value.fabricCategory ?? '',
                      onChange: (value) {
                        _form.value.fabricCategory = value;
                        _form.notifyListeners();
                      },
                    ),
                    SizedBox(
                      height: tablet.value ? 28.sp : 12.h,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: Color(0xff000000).withAlpha(2),
                          borderRadius: BorderRadiusDirectional.circular(9),
                          border: Border.all(color: Color(0xffE7E7F6), width: 1.w)),
                      width: tablet.value ? double.maxFinite : 340.w,
                      height: tablet.value ? 550.h : 380.h,
                      alignment: Alignment.center,
                      child: _form.value.fabImage == null && _fabrImage.value.isEmpty
                          ? GestureDetector(
                              onTap: () {
                                ReusableImagePicker().imagePicker(context: context, isFabric: true).then((file) {
                                  if (file != null) {
                                    BlocProvider.of<AddFabricBloc>(context).addFabricRepo.uploadImage(file).then((url) {
                                      if (url != null) {
                                        _form.value.fabImage = url;
                                        _form.notifyListeners();
                                        _fabrImage.value = url;
                                        _fabrImage.notifyListeners();
                                      }
                                    });
                                  }
                                }).catchError((e) {
                                  print("Error capturing image $e");
                                });
                              },
                              child: Container(
                                width: 110.w,
                                height: tablet.value ? 98.h : 91.h,
                                decoration: BoxDecoration(
                                  color: Color(0xfffddef8),
                                  borderRadius: BorderRadius.circular(7.w),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: Colors.black,
                                      size: 26.sp,
                                    ),
                                    ReusableText(
                                      text: "Add File",
                                      textAlign: TextAlign.center,
                                      textStyle: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: AppFont.manrope,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : Stack(
                              children: [
                                ReusableImage(
                                  imagePath: _form.value.fabImage,
                                  imageUrl: _form.value.fabImage,
                                  reusableImageType: _form.value.fabImage!.contains('http')
                                      ? ReusableImageType.Network
                                      : ReusableImageType.File,
                                  boxFit: BoxFit.cover,
                                  width: tablet.value ? double.maxFinite : 340.w,
                                  height: tablet.value ? 550.h : 380.h,
                                ),

                                (_form.value.isCopy == false || _form.value.id != null)
                                    ? Positioned(
                                        top: 5,
                                        right: 5,
                                        child: ReusableCloseIcon(
                                          size: 24.sp,
                                          onTap: () {
                                            _form.value.fabImage = null;
                                            _form.notifyListeners();
                                            _fabrImage.value = '';
                                            _fabrImage.notifyListeners();
                                          },
                                        ),
                                      )
                                    : SizedBox.shrink(),
                                // Positioned(
                                //   top: 0,
                                //   left: 5,
                                //   child: Container(
                                //     width: 60.w,
                                //     color: Colors.white,
                                //     child: Column(
                                //       children: [
                                //         SizedBox(
                                //           height: 5.h,
                                //         ),
                                //         ReusableText(
                                //           text: "Glossy",
                                //           fontSize: 14.sp,
                                //         ),
                                //         SizedBox(
                                //           height: 5.h,
                                //         ),
                                //         ResuableSwitch(
                                //           height: 30.h,
                                //           width: 55.w,
                                //           shadowColor: Colors.transparent,
                                //           activeColor: AppColor.pinkButton,
                                //           inactiveColor: AppColor.greyText,
                                //           isActive: _form.value.glossy,
                                //           thumbHeight: 22.w,
                                //           thumbWidth: 22.w,
                                //           onChanged: (value) {
                                //             _form.value.glossy = !_form.value.glossy;
                                //             _form.notifyListeners();
                                //             updateTexture(tileX: _form.value.tilex ?? '5', tileY: _form.value.tiley ?? '5', rotation: _form.value.rotation ?? '0');
                                //           },
                                //           showIcon: false,
                                //         )
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                Positioned(
                                  bottom: 0,
                                  right: 5,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          fabricDetailSheet();
                                        },
                                        child: HookBuilder(builder: (context) {
                                          final _vsync = useSingleTickerProvider();
                                          final _animationcontroller = useAnimationController(
                                              duration: Duration(milliseconds: 500), vsync: _vsync);
                                          final _opacity = useAnimation<double>(_animationcontroller);
                                          useEffect(() {
                                            if (!(_form.value.fabName != null && _form.value.fabName!.isNotEmpty)) {
                                              _animationcontroller.repeat(
                                                period: Duration(milliseconds: 800),
                                                min: 0.6,
                                                max: 1,
                                                reverse: true,
                                              );
                                            }
                                            return () {};
                                          }, const []);
                                          return Container(
                                            width: tablet.value ? 275.w : 150.w,
                                            height: tablet.value ? 60.h : 40.h,
                                            decoration: BoxDecoration(
                                              color: AppColor.white,
                                              borderRadius: BorderRadius.circular(12.r),
                                              border: Border.all(width: 1.w, color: AppColor.pinkButton),
                                            ),
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  width: tablet.value ? 250.w : 150.w,
                                                  height: tablet.value ? 60.h : 40.h,
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(
                                                        AntDesign.edit,
                                                        size: tablet.value ? 24.sp : 18.sp,
                                                        color: AppColor.pinkButton,
                                                      ),
                                                      SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      ReusableText(
                                                        text: "Fabric Details",
                                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                                        color: AppColor.pinkButton,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                _form.value.fabName != null && _form.value.fabName!.isNotEmpty
                                                    ? SizedBox.shrink()
                                                    : Positioned(
                                                        top: -20,
                                                        right: -20,
                                                        child: Icon(
                                                          Entypo.dot_single,
                                                          color: AppColor.pinkButton.withValues(alpha: _opacity),
                                                          size: 48.sp,
                                                        ),
                                                      )
                                              ],
                                            ),
                                          );
                                        }),
                                      ),
                                      SizedBox(
                                        width: 16.w,
                                      ),
                                      InkWell(
                                        onTap: () {
                                          modelStyleSheet();
                                        },
                                        child: Container(
                                          width: tablet.value ? 280.w : 150.w,
                                          height: tablet.value ? 60.h : 40.h,
                                          decoration: BoxDecoration(
                                            color: AppColor.white,
                                            borderRadius: BorderRadius.circular(12.r),
                                            border: Border.all(width: 1.w, color: AppColor.pinkButton),
                                          ),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                MaterialCommunityIcons.rotate_3d,
                                                size: tablet.value ? 24.sp : 18.sp,
                                                color: AppColor.pinkButton,
                                              ),
                                              SizedBox(
                                                width: 10.w,
                                              ),
                                              ReusableText(
                                                text: "3D Style",
                                                fontSize: tablet.value ? 16.sp : 14.sp,
                                                color: AppColor.pinkButton,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                    ),
                    SizedBox(
                      height: 11.h,
                    ),
                    // SizedBox(
                    //   height: 23.h,
                    // ),
                  ],
                ),
              ),
            ),
    );
  }
}
