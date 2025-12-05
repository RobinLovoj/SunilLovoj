import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/custom_dropdown/reusable_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_invoice_form_model.dart';

class FabricReadyMadeOrder extends HookWidget {
  const FabricReadyMadeOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => SizedBox(
              height: 20.h,
            ),
            itemCount: readyMadeList.length,
            itemBuilder: (context, index) {
              return Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(23.w),
                    border: Border.all(
                      color: Color(0xffCBCBCB),
                    ),
                    color: Colors.white),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 11.w),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        color: Colors.white,
                        width: double.maxFinite,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                                flex: 1,
                                child: Container(
                                  height: 109.h,
                                  width: 109.w,
                                  alignment: Alignment.topRight,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16.w),
                                    image: DecorationImage(
                                        fit: BoxFit.fitHeight,
                                        image: NetworkImage(readyMadeList[index].image.toString())),
                                  ),
                                )),
                            SizedBox(
                              width: 25.w,
                            ),
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 92.w,
                                    decoration: BoxDecoration(
                                        color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    child: ReusableText(
                                      textAlign: TextAlign.center,
                                      text: readyMadeList[index].productName,
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "Size :",
                                        maxLines: 1,
                                        fontSize: 20.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      ReusableText(
                                        text: readyMadeList[index].size,
                                        maxLines: 1,
                                        fontSize: 20.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 19.h,
                      ),
                      Container(
                        // color: Colors.red,
                        width: double.maxFinite,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: ReusableTextField(
                                boderRadius: 15.w,
                                keyboard: TextInputType.emailAddress,
                                hintText: 'Enter Price',
                                onChanged: (text) {},
                                onFieldSubmitted: (p0) {},
                                inputType: TextInputType.name,
                                focusedBorderColor: AppColor.pinkButton,
                                color: Color(0xffe8e6ea),
                                enableBorderColor: Color(0xffe8e6ea),
                                hintColor: Color(0xff8C8C8C),
                                borderWidth: 1.w,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15.w),
                                    borderSide: BorderSide(
                                      width: 1.w,
                                      color: Color(0xffe8e6ea),
                                    )),
                              ),
                            ),
                            Icon(
                              Icons.add,
                              color: AppColor.pinkButton,
                              size: 24,
                            ),
                            Expanded(
                              child: ReusableDropdown(
                                hight: 20.h,
                                suffixIcon: Icon(
                                  Icons.keyboard_arrow_down,
                                  size: 28.sp,
                                  color: AppColor.pinkButton,
                                ),
                                hintText: "Enter GST",
                                hintStyle: TextStyle(
                                  color: Color(0xff2C3A4B).withValues(alpha: 0.5),
                                ),
                                borderWidth: 1.w,
                                boderRadius: 12.w,
                                color: Color(0xffE7e7e7),
                                onChanged: (value) {},
                                items: <String>[
                                  'IGST0',
                                  'IGST5',
                                  'IGST12',
                                  'IGST18',
                                ]
                                    .map((e) => DropdownMenuItem<String>(
                                          value: e,
                                          child: ReusableText(
                                            text: e,
                                            textStyle: TextStyle(
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xff2c3a4b)),
                                          ),
                                        ))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          SizedBox(
            height: 20.h,
          ),
        ],
      ),
    );
  }
}
