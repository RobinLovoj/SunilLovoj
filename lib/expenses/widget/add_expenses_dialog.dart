import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/expenses/model/expenses_category_model.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class AddExpensesDialog with ValidationMixin {
  BuildContext context;
  Function(Expensescategory value) onSave;
  final String? imageitle;
  final String? lable;
  final String? lable1;
  final String? lable2;
  final String? hinttext;
  final String? hinttext1;
  final String? hinttext2;
  final bool isSubStyle;
  AddExpensesDialog({
    required this.context,
    required this.onSave,
    this.imageitle,
    this.lable,
    this.lable1,
    this.lable2,
    this.hinttext,
    this.hinttext1,
    this.hinttext2,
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
          final today = DateTime.now();
          final formattedToday =
              "${today.day.toString().padLeft(2, '0')}-${today.month.toString().padLeft(2, '0')}-${today.year}";

          final dateController = useTextEditingController(text: formattedToday);
          var _form =
              useState<Expensescategory>(Expensescategory(Image: '', name: '', Price: '001', Date: '10-0902024'));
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
                      _form.value.Image = state.imageUrl;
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
                                  text: 'Add Expenses',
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
                            height: 15.h,
                          ),
                          Container(
                            width: double.maxFinite,
                            height: 180.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.w),
                              border: Border.all(
                                width: 0.8.w,
                                color: Colors.black.withValues(alpha: 0.20),
                              ),
                              image: _form.value.Image!.isNotEmpty
                                  ? DecorationImage(
                                      fit: BoxFit.contain,
                                      image: CachedNetworkImageProvider(
                                        _form.value.Image.toString(),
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
                                : _form.value.Image!.isEmpty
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
                                              text: "Upload Expenses Image",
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
                                                _form.value.Image = '';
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
                            excludedLabelText: lable ?? "Name",
                            boderRadius: 15.w,
                            hintText: hinttext ?? "Enter Expenses Name",
                            hintColor: Color(0xff747474),
                            focusedBorderColor: AppColor.pinkButton,
                            color: Colors.black.withValues(alpha: 0.3),
                            onChanged: (value) {
                              _form.value.name = value;
                              _form.notifyListeners();
                            },
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableTextField(
                            textFormFiledHeight: 52.h,
                            isLabelExcluded: true,
                            excludedLabelText: lable1 ?? "Price",
                            boderRadius: 15.w,
                            hintText: hinttext1 ?? "Enter Expenses Price",
                            hintColor: Color(0xff747474),
                            focusedBorderColor: AppColor.pinkButton,
                            keyboard: TextInputType.number,
                            validationType: TextFormFieldInputValidationType.Number,
                            color: Colors.black.withValues(alpha: 0.3),
                            onChanged: (value) {
                              _form.value.Price = value;
                              _form.notifyListeners();
                            },
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableText(
                            text: 'Date',
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF000000),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableDatePicker(
                            hintText: 'Enter Expenses Date',
                            borderStyle: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide(
                                  color: Colors.black.withAlpha(70),
                                )),
                            height: 47.h,
                            borderColor: Colors.black.withAlpha(70),
                            controller: dateController,
                            onDateChange: (date) {
                              _form.value.Date = date;
                              _form.notifyListeners();
                              dateController.text = date;
                            },
                            onDateChangeComplete: () {},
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
                              buttonBackgroundColor: _form.value.Image!.isNotEmpty && _form.value.Price!.isNotEmpty
                                  ? AppColor.pinkButton
                                  : Colors.grey.withAlpha(90),
                              textColor: Colors.white,
                              borderSideColor: _form.value.Image!.isNotEmpty && _form.value.Price!.isNotEmpty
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
