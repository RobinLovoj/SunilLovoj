// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/fabric_module_quick_order/mock_data/fabric_mock_data.dart';

class FabricOrder extends HookWidget {
  FabricOrder();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            separatorBuilder: (context, index) => SizedBox(
              height: 20.h,
            ),
            itemCount: fabricOrderList.length,
            itemBuilder: (context, index) {
              return HookBuilder(
                builder: (context) {
                  var _gst = useState<String>('');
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
                                    flex: 2,
                                    child: Container(
                                      height: 109.h,
                                      width: 109.w,
                                      alignment: Alignment.topRight,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(16.w),
                                        image: DecorationImage(
                                          fit: BoxFit.fitHeight,
                                          image: NetworkImage(
                                              fabricOrderList[index]
                                                  .image
                                                  .toString()),
                                        ),
                                      ),
                                    )),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableText(
                                        text: fabricOrderList[index].fabricName,
                                        fontSize: 14.sp,
                                        maxLines: 2,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        height: 3.h,
                                      ),
                                      ReusableText(
                                        text: fabricOrderList[index]
                                            .fabricMaterial,
                                        fontSize: 14.sp,
                                        maxLines: 2,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                      SizedBox(
                                        height: 3.h,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: "Fabric Quantity:",
                                            maxLines: 1,
                                            fontSize: 14.sp,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          ReusableText(
                                            text:
                                                '${fabricOrderList[index].fabricQuantity}/Mtr',
                                            maxLines: 1,
                                            fontSize: 14.sp,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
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
                            width: double.maxFinite,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  flex: 1,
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
                                        borderRadius:
                                            BorderRadius.circular(15.w),
                                        borderSide: BorderSide(
                                          width: 1.w,
                                          color: Color(0xffe8e6ea),
                                        )),
                                    suffixIcon: Container(
                                      height: 52.h,
                                      width: 10.w,
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 52.h,
                                  child: Center(
                                    child: Icon(
                                      Icons.add,
                                      color: AppColor.pinkButton,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: PopOverDropDown(
                                    itemHeight: 55.h,
                                    itemMenuWidth: 139.w,
                                    hintText: 'Select Gst Treatment',
                                    selectedTextColor: Colors.white,
                                    suffixIcon: Icon(
                                      Icons.arrow_forward_ios,
                                      color: AppColor.pinkButton,
                                      size: 18,
                                    ),
                                    height: 52.h,
                                    items: [
                                      'IGST0',
                                      'IGST5',
                                      'IGST12',
                                      'IGST18',
                                    ]
                                        .map(
                                          (e) => PopOverMenuItem(
                                            value: e,
                                            title: e,
                                          ),
                                        )
                                        .toList(),
                                    onChange: (value) {
                                      _gst.value = value;
                                      _gst.notifyListeners();
                                    },
                                    selectedColor: AppColor.pinkText,
                                    value: _gst.value,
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
