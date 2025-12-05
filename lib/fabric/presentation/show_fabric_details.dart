import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gal/gal.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/mock_data/mock_data.dart';
import 'package:lovoj/fabric/model/fabric_gallery_detail_model.dart';
import 'package:lovoj/fabric/widget/show_fab_roll_colors.dart';
import 'package:lovoj/fabric/widget/show_fab_roll_item.dart';
import 'package:lovoj/fabric/widget/show_fab_rolls_detail_table.dart';
import 'package:lovoj/find_fabric/mock_data/color_list.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';

class ShowFabricDetailsPage extends HookWidget {
  final String dashNumber;
  final String? storeNumber;
  final VoidCallback onDelete;

  ShowFabricDetailsPage({
    required this.dashNumber,
    this.storeNumber,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    var _fabricGalleryDetail = useState<FabricDetails>(FabricDetails());
    var _selectedColorIndex = useState<int>(0);
    var _qrString = useState<String>('');
    final tablet = useListenable(isTablet);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        BlocProvider.of<AddFabricBloc>(context).add(
          FabricGallaryDetailsEvent(
            fabDashNumber: dashNumber,
            storeNumber: context.read<GlobalDataCubit>().storeNumber!,
          ),
        );
      });
      return () {};
    }, []);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
          title: ReusableText(
            text: "Show Fabric Details",
            fontSize: tablet.value ? 20.sp : 18.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w400,
          ),
          leading: ReusablebackButton()),
      body: SafeArea(
          child: BlocConsumer<AddFabricBloc, GetFabricState>(
        listener: (context, state) {
          if (state is FabricGallaryDetilState && state.fabricGallaryDetail != null) {
            if (state.fabricGallaryDetail != null && state.fabricGallaryDetail!.fabrics!.isNotEmpty) {
              _fabricGalleryDetail.value = state.fabricGallaryDetail!.fabrics![0];
              _fabricGalleryDetail.notifyListeners();
              BlocProvider.of<AddFabricBloc>(context)
                  .add(GetFabricQREvent(dashNumber: _fabricGalleryDetail.value.fabDashNumber!));
            }
          }
          if (state is GetFabricQrState) {
            _qrString.value = state.qr;
            _qrString.notifyListeners();
          }
        },
        builder: (context, state) {
          return state is GetFabricLoading
              ? Center(child: ReusableCircularProgress.circularProgressIndicator())
              : SingleChildScrollView(
                  child: Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.symmetric(vertical: 15.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 240.w,
                                child: ReusableText(
                                  text: "Fabric Name: ${_fabricGalleryDetail.value.fabName.toString().toTitleCase()}",
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  fontFamily: AppFont.manrope,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                              ShrinkButton(
                                child: Icon(
                                  Feather.trash,
                                  color: AppColor.pinkButton,
                                ),
                                onPressed: () {
                                  ReusableDailog(
                                      context: context,
                                      alertActions: [
                                        ReusableButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          width: 80.w,
                                          hight: 36.h,
                                          buttonBackgroundColor: Colors.white,
                                          borderSideColor: AppColor.pinkButton,
                                          fontSize: 14.sp,
                                          textColor: AppColor.black,
                                          text: "No",
                                        ),
                                        HookBuilder(builder: (context) {
                                          var _isDeleting = useState<bool>(false);
                                          return ReusableButton(
                                            onPressed: () {
                                              _isDeleting.value = true;
                                              _isDeleting.notifyListeners();
                                              BlocProvider.of<AddFabricBloc>(context).add(FabricDeleteEvent(
                                                id: _fabricGalleryDetail.value.id ?? '',
                                                onDelete: () {
                                                  _isDeleting.value = false;
                                                  _isDeleting.notifyListeners();
                                                  //  remove fabric from list
                                                  onDelete();
                                                  // Close Popup
                                                  Navigator.pop(context);
                                                  // Change Page
                                                  Navigator.pop(context);
                                                },
                                              ));
                                            },
                                            isLoading: _isDeleting.value,
                                            loadingColorLeftDot: AppColor.white,
                                            loadingColorRightDot: AppColor.white,
                                            width: 80.w,
                                            hight: 36.h,
                                            fontSize: 14.sp,
                                            text: "Yes",
                                          );
                                        }),
                                      ],
                                      titlePadding: EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
                                      alertTitle: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          ReusableText(
                                            text: "Delete Fabric",
                                            fontSize: tablet.value ? 18.sp : 16.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColor.black,
                                          ),
                                          InkWell(
                                            child: Icon(
                                              AntDesign.closecircle,
                                              color: AppColor.pinkButton,
                                            ),
                                            onTap: () {
                                              Navigator.pop(context);
                                            },
                                          )
                                        ],
                                      ),
                                      borderRadius: 12.r,
                                      barrierDismiss: true,
                                      contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                                      alertContent: ReusableText(
                                        text:
                                            "Are you sure you want to delete this fabric?\nBy Deleting you will loose this fabric forever",
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        maxLines: 6,
                                        fontWeight: FontWeight.w400,
                                        color: Color.fromARGB(255, 103, 102, 102),
                                      )).alert();
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: tablet.value ? 16.h : 4.h,
                        ),
                        Container(
                            height: tablet.value ? 349.h : 209.h,
                            width: tablet.value ? 472.w : 342.w,
                            margin: EdgeInsets.symmetric(horizontal: 24.w),
                            child: ReusableImage(
                              height: tablet.value ? 349.h : 209.h,
                              width: tablet.value ? 472.w : 342.w,
                              reusableImageType: ReusableImageType.Network,
                              imageUrl: _fabricGalleryDetail.value.fabImage ?? "",
                              boxFit: BoxFit.cover,
                            )),
                        SizedBox(
                          height: 24.h,
                        ),
                        (_fabricGalleryDetail.value.fabDashNumber != null &&
                                _fabricGalleryDetail.value.fabDashNumber!.isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Fabric Dash No.",
                                isCopyEnabled: true,
                                toTileCase: false,
                                text: (_fabricGalleryDetail.value.fabDashNumber != null &&
                                        _fabricGalleryDetail.value.fabDashNumber!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabDashNumber!
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricBrand != null &&
                                  _fabricGalleryDetail.value.fabricBrand!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricBrand![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricBrand != null &&
                                _fabricGalleryDetail.value.fabricBrand!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricBrand![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Fabric Brand",
                                text: (_fabricGalleryDetail.value.fabricBrand != null &&
                                        _fabricGalleryDetail.value.fabricBrand!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricBrand![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricCategory != null &&
                                  _fabricGalleryDetail.value.fabricCategory!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricCategory![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricCategory != null &&
                                _fabricGalleryDetail.value.fabricCategory!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricCategory![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Fabric Category",
                                text: (_fabricGalleryDetail.value.fabricCategory != null &&
                                        _fabricGalleryDetail.value.fabricCategory!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricCategory![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricCharacteristics != null &&
                                  _fabricGalleryDetail.value.fabricCharacteristics!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricCharacteristics![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricCharacteristics != null &&
                                _fabricGalleryDetail.value.fabricCharacteristics!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricCharacteristics![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Characteristics",
                                isMultiLine: true,
                                isBold: true,
                                text: (_fabricGalleryDetail.value.fabricCharacteristics != null &&
                                        _fabricGalleryDetail.value.fabricCharacteristics!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricCharacteristics![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricColor != null &&
                                  _fabricGalleryDetail.value.fabricColor!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricColor![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricColor != null &&
                                _fabricGalleryDetail.value.fabricColor!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricColor![0].isNotEmpty)
                            ? ShowFabRollColors(
                                label: "Color",
                                colors: _fabricGalleryDetail.value.fabricColor != null &&
                                        _fabricGalleryDetail.value.fabricColor!.isNotEmpty
                                    ? [
                                        Color(
                                          int.parse(
                                            "0xff${colorNameToHex[_fabricGalleryDetail.value.fabricColor![0]]?.replaceAll("#", "") ?? '808080'}",
                                          ),
                                        )
                                      ]
                                    : [
                                        Color(
                                          int.parse(
                                            "0xff${colorNameToHex['Gray']?.replaceAll("#", "") ?? '808080'}",
                                          ),
                                        )
                                      ],
                                selectedColor: 0,
                                onColorChange: (index) {
                                  _selectedColorIndex.value = index;
                                  _selectedColorIndex.notifyListeners();
                                },
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricMaterial != null &&
                                  _fabricGalleryDetail.value.fabricMaterial!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricMaterial![0].isNotEmpty)
                              ? 10.h
                              : 0.h,
                        ),
                        (_fabricGalleryDetail.value.fabricMaterial != null &&
                                _fabricGalleryDetail.value.fabricMaterial!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricMaterial![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Materials",
                                text: (_fabricGalleryDetail.value.fabricMaterial != null &&
                                        _fabricGalleryDetail.value.fabricMaterial!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricMaterial![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricType != null &&
                                  _fabricGalleryDetail.value.fabricType!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricType![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricType != null &&
                                _fabricGalleryDetail.value.fabricType!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricType![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Type",
                                text: (_fabricGalleryDetail.value.fabricType != null &&
                                        _fabricGalleryDetail.value.fabricType!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricType![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricSeason != null &&
                                  _fabricGalleryDetail.value.fabricSeason!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricSeason![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricSeason != null &&
                                _fabricGalleryDetail.value.fabricSeason!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricSeason![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Season",
                                text: (_fabricGalleryDetail.value.fabricSeason != null &&
                                        _fabricGalleryDetail.value.fabricSeason!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricSeason![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricPattern != null &&
                                  _fabricGalleryDetail.value.fabricPattern!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricPattern![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricPattern != null &&
                                _fabricGalleryDetail.value.fabricPattern!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricPattern![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Pattern",
                                text: (_fabricGalleryDetail.value.fabricPattern != null &&
                                        _fabricGalleryDetail.value.fabricPattern!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricPattern![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabricSubCategory != null &&
                                  _fabricGalleryDetail.value.fabricSubCategory!.isNotEmpty &&
                                  _fabricGalleryDetail.value.fabricSubCategory![0].isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabricSubCategory != null &&
                                _fabricGalleryDetail.value.fabricSubCategory!.isNotEmpty &&
                                _fabricGalleryDetail.value.fabricSubCategory![0].isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Sub-Category",
                                text: (_fabricGalleryDetail.value.fabricSubCategory != null &&
                                        _fabricGalleryDetail.value.fabricSubCategory!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabricSubCategory![0]
                                    : '',
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: (_fabricGalleryDetail.value.fabDescription != null &&
                                  _fabricGalleryDetail.value.fabDescription!.isNotEmpty)
                              ? 10.h
                              : 0,
                        ),
                        (_fabricGalleryDetail.value.fabDescription != null &&
                                _fabricGalleryDetail.value.fabDescription!.isNotEmpty)
                            ? ShowFabRollItem(
                                label: "Description",
                                text: (_fabricGalleryDetail.value.fabDescription != null &&
                                        _fabricGalleryDetail.value.fabDescription!.isNotEmpty)
                                    ? _fabricGalleryDetail.value.fabDescription!
                                    : '',
                                isMultiLine: true,
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: 25.h,
                        ),
                        _qrString.value.isNotEmpty
                            ? Column(
                                children: [
                                  ReusableImage(
                                    reusableImageType: ReusableImageType.Memory,
                                    memoryImage: base64Decode(_qrString.value),
                                    width: tablet.value ? 289.w : 200.w,
                                    height: tablet.value ? 300.h : 200.h,
                                    boxFit: tablet.value ? BoxFit.contain : BoxFit.none,
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ReusableButton(
                                          width: tablet.value ? 185.w : 140.w,
                                          hight: tablet.value ? 44.h : 40.h,
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          borderSideColor: AppColor.pinkButton,
                                          buttonBackgroundColor: AppColor.white,
                                          prefixIcon: Icon(
                                            EvilIcons.share_apple,
                                            color: AppColor.pinkButton,
                                            size: tablet.value ? 24.sp : 22.sp,
                                          ),
                                          text: " Share QR",
                                          textColor: AppColor.pinkButton,
                                          fontWeight: FontWeight.w400,
                                          onPressed: () async {
                                            Uint8List bytes = base64.decode(_qrString.value);
                                            String dir = (await getTemporaryDirectory()).path;
                                            String fullpath = '$dir/${_fabricGalleryDetail.value.fabDashNumber}.jpeg';
                                            File file = File(fullpath);

                                            await file.writeAsBytes(bytes).then((value) {
                                              XFile _file = new XFile(value.path);
                                              Share.shareXFiles([_file],
                                                  subject: "Share Qr via",
                                                  text:
                                                      "Checkout this Amazing Fabric I found on Lovoj ${_fabricGalleryDetail.value.fabDashNumber}");
                                            });
                                          },
                                        ),
                                        ReusableButton(
                                          width: tablet.value ? 185.w : 170.w,
                                          hight: tablet.value ? 44.h : 40.h,
                                          fontSize: tablet.value ? 16.sp : 14.sp,
                                          borderSideColor: AppColor.pinkButton,
                                          buttonBackgroundColor: AppColor.white,
                                          fontWeight: FontWeight.w400,
                                          prefixIcon: Icon(
                                            Feather.download,
                                            color: AppColor.pinkButton,
                                            size: tablet.value ? 20.sp : 18.sp,
                                          ),
                                          text: " Download QR",
                                          textColor: AppColor.pinkButton,
                                          onPressed: () async {
                                            Uint8List bytes = base64.decode(_qrString.value);
                                            final hasAccess = await Gal.hasAccess();
                                            if (hasAccess) {
                                              await Gal.putImageBytes(
                                                bytes,
                                                name: _fabricGalleryDetail.value.fabName ?? 'fabric_qr',
                                              ).then((res) {
                                                ReusableSnackbar(
                                                  message: "QR Saved to gallery",
                                                  isDefault: false,
                                                ).showSnackMessage();
                                              }).catchError((e) {
                                                ReusableSnackbar(
                                                        message: "Something Went wrong While Saving QR",
                                                        isDefault: false,
                                                        isError: true)
                                                    .showSnackMessage();
                                              });
                                            } else {
                                              await Gal.requestAccess().then((res) async {
                                                await Gal.putImageBytes(
                                                  bytes,
                                                  name: _fabricGalleryDetail.value.fabName ?? 'fabric_qr',
                                                ).then((res) {
                                                  ReusableSnackbar(
                                                    message: "QR Saved to gallery",
                                                    isDefault: false,
                                                  ).showSnackMessage();
                                                }).catchError((e) {
                                                  ReusableSnackbar(
                                                          message: "Something Went wrong While Saving QR",
                                                          isDefault: false,
                                                          isError: true)
                                                      .showSnackMessage();
                                                });
                                              }).catchError((e) {
                                                ReusableSnackbar(
                                                        message: "Something Went Wrong While Aasking for Permission",
                                                        isDefault: false,
                                                        isError: true)
                                                    .showSnackMessage();
                                              });
                                            }
                                          },
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: _qrString.value.isNotEmpty ? 25.h : 0,
                        ),
                        (_fabricGalleryDetail.value.rollInfo != null && _fabricGalleryDetail.value.rollInfo!.isNotEmpty)
                            ? Container(
                                margin: EdgeInsets.symmetric(horizontal: 24.w),
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  color: Colors.white,
                                  border: Border.all(width: 1.w, color: Color(0xfff1f1f1)),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 1),
                                      blurRadius: 44,
                                      color: Color.fromARGB(10, 255, 98, 98),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 0.w),
                                      child: ReusableText(
                                        text: "Fabric Roll Details",
                                        textStyle: TextStyle(
                                          color: Color(0xff000000),
                                          fontSize: tablet.value ? 18.sp : 16.sp,
                                          fontFamily: AppFont.manrope,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ShowFabRollItem(
                                      label: "Fabric Price \n(per mtr/yard)",
                                      text: "₹${_fabricGalleryDetail.value.perMeterPrice ?? 0}",
                                      isMultiLine: true,
                                      isMargin: false,
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ShowFabRollItem(
                                      label: "Fabric Discount",
                                      text: "${_fabricGalleryDetail.value.fabricDiscount ?? 0}%",
                                      isMultiLine: true,
                                      isMargin: false,
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ShowRollsTable(
                                      rollDetails: _fabricGalleryDetail.value.rollInfo!
                                          .map(
                                            (e) => ShowFabRollDetails(
                                              fabPrice: _fabricGalleryDetail.value.perMeterPrice.toString(),
                                              disPrice: _fabricGalleryDetail.value.fabricDiscount.toString(),
                                              rollLength:
                                                  "${e.rollLength.toString()} ${(e.unit ?? "mtr").toString().toTitleCase()}",
                                              rollCount: e.rollIdentity.toString(),
                                              stockLocation: e.stockLocation,
                                              warehouse_Location: e.warehouse_location,
                                            ),
                                          )
                                          .toList(),
                                    )
                                  ],
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
                );
        },
      )),
    );
  }
}
