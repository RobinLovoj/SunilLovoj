// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_response.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class catalogImageUpload with ValidationMixin {
  BuildContext context;
  Function(ProductSubcategory value) onSave;
  final String? imageitle;
  final String? lable;
  final String? lable1;
  final String? hinttext;
  final String? hinttext1;
  final bool isSubStyle;
  catalogImageUpload({
    required this.context,
    required this.onSave,
    this.imageitle,
    this.lable,
    this.lable1,
    this.hinttext,
    this.hinttext1,
    this.isSubStyle = false,
  });
  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _form = useState<ProductSubcategory>(ProductSubcategory(subCatImage: '', name: '', subCatNumber: '001'));
          return Dialog(
            insetPadding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(10)),
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32))),
            child: SingleChildScrollView(
              child: Container(
                width: ScreenUtil().setWidth(354),
                height: ScreenUtil().setHeight(610),
                alignment: Alignment.topCenter,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
                ),
                child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
                  listener: (context, state) {
                    if (state is QuickOrderSetupImageUploadedState) {
                      _form.value.subCatImage = state.imageUrl;
                      _form.notifyListeners();
                    }
                  },
                  builder: (context, state) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: ScreenUtil().setHeight(35),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: 'Add Catalog Item',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textStyle: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: AppFont.poppins,
                                  ),
                                ),
                                ReusableCloseIcon(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  iconColor: AppColor.pinkButton,
                                  size: 18.sp,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Container(
                            width: double.maxFinite,
                            height: 270.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.w),
                              border: Border.all(
                                width: 0.8.w,
                                color: Colors.black.withValues(alpha: 0.20),
                              ),
                              image: _form.value.subCatImage!.isNotEmpty
                                  ? DecorationImage(
                                      fit: BoxFit.contain,
                                      image: CachedNetworkImageProvider(
                                        _form.value.subCatImage.toString(),
                                      ),
                                    )
                                  : null,
                            ),
                            child: state is QuickOrderSetupImageUploadingState
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: AppColor.pinkButton,
                                    ),
                                  )
                                : _form.value.subCatImage!.isEmpty
                                    ? GestureDetector(
                                        onTap: () {
                                          ReusableImagePicker().imagePicker(context: context).then((file) {
                                            if (file != null) {
                                              BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                                QuickOrderSetupImageUploadEvent(
                                                  file: file,
                                                  isProduct: false,
                                                  isSubProduct: !isSubStyle,
                                                ),
                                              );
                                            }
                                          });
                                        },
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            ReusableSvg(
                                              imageName: SvgImages.addImgIcon,
                                              fit: BoxFit.cover,
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            ReusableText(
                                              text: "Upload Catalog Item Image",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textStyle: TextStyle(
                                                fontSize: 16.sp,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: AppFont.poppins,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : Stack(
                                        children: [
                                          Positioned(
                                            top: 5,
                                            right: 5,
                                            child: ReusableCloseIcon(
                                              onTap: () {
                                                _form.value.subCatImage = '';
                                                _form.notifyListeners();
                                              },
                                            ),
                                          )
                                        ],
                                      ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableTextField(
                            textFormFiledHeight: 52.h,
                            isLabelExcluded: true,
                            excludedLabelText: lable1 ?? "Catalog Item Price",
                            boderRadius: 15.w,
                            hintText: hinttext1 ?? "Catalog Item Price",
                            hintColor: Color(0xff747474),
                            focusedBorderColor: AppColor.pinkButton,
                            keyboard: TextInputType.number,
                            validationType: TextFormFieldInputValidationType.Number,
                            color: Colors.black.withValues(alpha: 0.3),
                            onChanged: (value) {
                              _form.value.subCatNumber = value;
                              _form.notifyListeners();
                            },
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: ReusableButton(
                              isBoxDecoration: false,
                              shadowColor: WidgetStatePropertyAll(Colors.transparent),
                              onPressed: () {
                                onSave(_form.value);
                                Navigator.pop(context);
                              },
                              width: 137.w,
                              text: 'Save',
                              style: TextStyle(
                                  color: AppColor.pinkText,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600),
                              buttonBackgroundColor:
                                  _form.value.subCatImage!.isNotEmpty && _form.value.subCatNumber!.isNotEmpty
                                      ? AppColor.pinkButton
                                      : Colors.grey.withAlpha(90),
                              textColor: Colors.white,
                              borderSideColor:
                                  _form.value.subCatImage!.isNotEmpty && _form.value.subCatNumber!.isNotEmpty
                                      ? AppColor.pinkButton
                                      : Colors.grey.withValues(alpha: 0.4),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
