import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';

class ChangeFabric {
  final BuildContext context;
  final String title;
  final Function(FabricImage image) onSave;

  ChangeFabric(this.title, {required this.context, required this.onSave});

  void change() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      useSafeArea: true,
      builder: (context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 10.w),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          child: HookBuilder(builder: (context) {
            var isSelf = useState<bool>(true);
            final _dashNumber = useTextEditingController();
            var fabricImageUrl = useState<String>('No');
            var ownImageUrl = useState<String>('No');
            var fabricName = useState<String>('');
            var fabricMaterial = useState<String>('');
            final ownFabricName = useTextEditingController(text: fabricName.value);
            final ownFabricMaterial = useTextEditingController(text: fabricMaterial.value);

            return Container(
              height: 475.w,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: BlocConsumer<StylistBloc, StylistState>(
                listener: (context, state) {
                  if (state is StylistProductFabricSearchedState && state.fabric != null) {
                    fabricImageUrl.value = state.fabric!.fabImage!;
                    fabricName.value = state.fabric!.fabName!;
                    fabricMaterial.value = state.fabric!.fabricMaterial![0];
                    fabricImageUrl.notifyListeners();
                    fabricName.notifyListeners();
                    fabricMaterial.notifyListeners();
                  }
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: double.maxFinite,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ReusableText(
                              text: "${title} Fabric",
                              fontSize: 18.sp,
                              fontFamily: AppFont.poppins,
                              color: Color(0xff252836),
                              fontWeight: FontWeight.w500,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                              child: Image.asset(
                                "assets/icon/cancel.png",
                                width: 48.w,
                                height: 48.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Expanded(
                        flex: 4,
                        child: Container(
                          width: double.maxFinite,
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 6,
                                      child: Container(
                                        width: 160.w,
                                        // height: 52.w,
                                        child: ReusableTextField(
                                          color: Color(0xffE8E6EA),
                                          controller: _dashNumber,
                                          boderRadius: 15.w,
                                          enableBorderColor: Color(0xffe8e6ea),
                                          focusedBorderColor: AppColor.pinkButton,
                                          hintText: isSelf.value == true ? "Dash Number" : "Custom Number",
                                          hintStyle: TextStyle(
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.sp,
                                            color: Color(0xff2C3A4B),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            width: 48.w,
                                            height: 48.w,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                                borderRadius: BorderRadius.all(Radius.circular(15))),
                                            child: isSelf.value == true
                                                ? ReusableSvg(
                                                    onTap: () {
                                                      BlocProvider.of<StylistBloc>(context)
                                                          .add(StylistProductFabricSearchEvent(
                                                        dashNumber: _dashNumber.text,
                                                      ));
                                                    },
                                                    imageName: SvgImages.search,
                                                    width: 48.w,
                                                    height: 48.w,
                                                    fit: BoxFit.none)
                                                : ReusableSvg(
                                                    imageName: SvgImages.camera,
                                                    fit: BoxFit.none,
                                                    onTap: () {
                                                      ReusableImagePicker()
                                                          .imagePicker(context: context)
                                                          .then((imagePath) {
                                                        if (imagePath != null) {
                                                          BlocProvider.of<QuickOrderBloc>(context)
                                                              .add(QuickOrderUploadContrastImageEvent(file: imagePath));
                                                        }
                                                      });
                                                    }),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              state is StylistFabricSearchingState
                                  ? Center(
                                      child: CircularProgressIndicator(
                                        color: AppColor.pinkButton,
                                      ),
                                    )
                                  : isSelf.value && fabricImageUrl.value != "No"
                                      ? Container(
                                          width: double.maxFinite,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Container(
                                                height: 127.w,
                                                width: 139.w,
                                                alignment: Alignment.topRight,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(16.w),
                                                ),
                                                child: Stack(
                                                  children: [
                                                    ReusableImage(
                                                      reusableImageType: ReusableImageType.Network,
                                                      imageUrl: fabricImageUrl.value,
                                                      height: 127.w,
                                                      width: 139.w,
                                                      borderRadius: BorderRadius.circular(16.w),
                                                    ),
                                                    fabricImageUrl.value != 'No'
                                                        ? Positioned(
                                                            right: 5,
                                                            child: InkWell(
                                                              child: ReusableCloseIcon(
                                                                onTap: () {
                                                                  fabricImageUrl.value = 'No';
                                                                  fabricImageUrl.notifyListeners();
                                                                  fabricMaterial.value = '';
                                                                  fabricName.value = '';
                                                                  fabricMaterial.notifyListeners();
                                                                  fabricName.notifyListeners();
                                                                },
                                                              ),
                                                            ),
                                                          )
                                                        : SizedBox.shrink(),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: 10.w,
                                              ),
                                              Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      ReusableText(
                                                        text: "Name: ${fabricName.value}",
                                                        fontSize: 14.sp,
                                                        fontFamily: AppFont.poppins,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                      SizedBox(
                                                        height: 3.h,
                                                      ),
                                                      ReusableText(
                                                        text: "Material: ${fabricMaterial.value}",
                                                        fontSize: 14.sp,
                                                        fontFamily: AppFont.poppins,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                      SizedBox(
                                                        height: 3.h,
                                                      ),
                                                    ],
                                                  )),
                                            ],
                                          ),
                                        )
                                      : isSelf.value == false && ownImageUrl.value != "No"
                                          ? Container(
                                              width: double.maxFinite,
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Container(
                                                    height: 130.w,
                                                    width: 139.w,
                                                    alignment: Alignment.topRight,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(16.w),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        ReusableImage(
                                                          reusableImageType: ReusableImageType.Network,
                                                          imageUrl: ownImageUrl.value,
                                                          height: 127.w,
                                                          width: 139.w,
                                                          borderRadius: BorderRadius.circular(16.w),
                                                        ),
                                                        ownImageUrl.value != 'No'
                                                            ? Positioned(
                                                                right: 5,
                                                                child: ReusableCloseIcon(
                                                                  onTap: () {
                                                                    ownImageUrl.value = 'No';
                                                                    ownImageUrl.notifyListeners();
                                                                    fabricMaterial.value = '';
                                                                    fabricName.value = '';
                                                                    fabricMaterial.notifyListeners();
                                                                    fabricName.notifyListeners();
                                                                  },
                                                                ),
                                                              )
                                                            : SizedBox.shrink(),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 10.w,
                                                  ),
                                                  Expanded(
                                                    flex: 5,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        ReusableTextField(
                                                          hintText: "Enter Fabric name",
                                                          excludedLabelText: "Fabric Name",
                                                          contentPadding: EdgeInsets.only(left: 4.w),
                                                          isLabelExcluded: true,
                                                          controller: ownFabricName,
                                                          textFormFiledHeight: 20.w,
                                                          enableBorderColor: Colors.transparent,
                                                          disabledBorderColor: Colors.transparent,
                                                          focusedBorderColor: Colors.transparent,
                                                          onChanged: (value) {
                                                            fabricName.value = value;
                                                            fabricName.notifyListeners();
                                                          },
                                                        ),
                                                        ReusableTextField(
                                                          hintText: "Enter Fabric Material",
                                                          excludedLabelText: "Fabric Material",
                                                          contentPadding: EdgeInsets.only(left: 4.w),
                                                          isLabelExcluded: true,
                                                          controller: ownFabricMaterial,
                                                          textFormFiledHeight: 20.w,
                                                          enableBorderColor: Colors.transparent,
                                                          disabledBorderColor: Colors.transparent,
                                                          focusedBorderColor: Colors.transparent,
                                                          onChanged: (value) {
                                                            fabricMaterial.value = value;
                                                            fabricMaterial.notifyListeners();
                                                          },
                                                        ),
                                                        SizedBox(height: 3.h),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          : SizedBox.shrink(),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          width: double.maxFinite,
                          alignment: Alignment.center,
                          child: ReusableButton(
                            width: 120.w,
                            hight: 50.w,
                            onPressed: () {
                              if (state is StylistFabricSearchingState == false) {
                                Navigator.of(context).pop();
                                onSave(FabricImage(
                                  imageUrl: isSelf.value ? fabricImageUrl.value : ownImageUrl.value,
                                  imageType: ReusableImageType.Network,
                                ));
                              }
                            },
                            isBoxDecoration: false,
                            buttonBackgroundColor: Colors.white,
                            boderWidth: 1.w,
                            borderRadius: 16.w,
                            borderSideColor: AppColor.pinkButton,
                            text: "Save",
                            textColor: AppColor.pinkButton,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          }),
        );
      },
    );
  }
}

class FabricImage {
  String imageUrl;
  ReusableImageType imageType;
  FabricImage({
    required this.imageUrl,
    this.imageType = ReusableImageType.File,
  });
}
