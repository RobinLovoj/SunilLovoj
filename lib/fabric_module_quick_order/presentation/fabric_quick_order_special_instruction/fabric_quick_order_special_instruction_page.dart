// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: must_be_immutable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/fabric_module_quick_order/mock_data/fabric_mock_data.dart';

class FabricQuickOrderSpecialInstructionPage extends HookWidget {
  FabricQuickOrderSpecialInstructionPage();

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick Order/Spec..Instru..',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40),
          height: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              children: [
                ReusableSearchBox(
                  textController: _productName,
                  searchHint: "Search Product Name",
                  onSearchTap: (query) {},
                  onSearchQuery: (value) {},
                ),
                ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(
                    height: 20.h,
                  ),
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return HookBuilder(
                      builder: (context) {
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
                                                  fit: BoxFit.cover,
                                                  image: NetworkImage(
                                                      fabricCustomerProductList[index].imageUrl.toString())),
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
                                                text: fabricCustomerProductList[index].productName,
                                                fontSize: 16.sp,
                                                color: Colors.white,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            ReusableText(
                                              text: 'Fabric Name: ${fabricCustomerProductList[index].fabricName}',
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
                                              text:
                                                  'Fabric Material: ${fabricCustomerProductList[index].fabricMaterial}',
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
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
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
                                                  text: "${fabricCustomerProductList[index].fabricQuantity}",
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
                                ReusableButton(
                                  borderRadius: 10.w,
                                  onPressed: () {
                                    GoRouter.of(context)
                                        .push("${AppRouteName.fabricQuickOrderAddSpecialInstructionPage}");
                                  },
                                  hight: 38.h,
                                  width: 309.w,
                                  buttonBackgroundColor: Color(0xffF603D0),
                                  text: "Add Special Instructions",
                                  textColor: Color(0xffFFFFFF),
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
