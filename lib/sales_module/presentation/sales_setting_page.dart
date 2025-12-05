// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/sales_module/widget/sales_setting_data.dart';

class SalesSettingPage extends StatefulWidget {
  SalesSettingPage();

  @override
  State<SalesSettingPage> createState() => _SalesSettingPageState();
}

class _SalesSettingPageState extends State<SalesSettingPage> {
  List<int> selectedIndices = List.generate(5, (index) => -1);

  ValueNotifier<List<int>> data = ValueNotifier<List<int>>([-1, -1]);

  ValueNotifier<bool> d = ValueNotifier<bool>(false);

  void _pageChange(String item) {
    print("Changing page to ==> ${item}");
    switch (item) {
      case 'couponstax':
        GoRouter.of(context).push(AppRouteName.animatedButtonBarPageRouteName);
        break;

      case 'currency':
        GoRouter.of(context).push(AppRouteName.currencyPageRouteName);
        break;
      case 'language':
        GoRouter.of(context).push(AppRouteName.languagePageRouteName);
        break;
      case 'report':
        GoRouter.of(context).push(AppRouteName.reportsPageRouteName);
        break;
      case 'Customer':
        GoRouter.of(context).push(AppRouteName.customerListpage);
        break;
      case 'support':
        GoRouter.of(context).push(AppRouteName.supportPage);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: ListView.separated(
        padding: EdgeInsets.zero,
        separatorBuilder: (context, index) => SizedBox(
          height: 20,
        ),
        shrinkWrap: true,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReusableText(
                    text: index == 0
                        ? getTranslated('store', context)
                        : index == 1
                            ? getTranslated('setup', context)
                            : index == 2
                                ? getTranslated('general_settings', context)
                                : index == 3
                                    ? getTranslated('customer_suport', context)
                                    : '',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                    fontFamily: AppFont.roboto,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 20),
                    itemCount: index == 0
                        ? 3
                        : index == 1
                            ? 3
                            : index == 2
                                ? 3
                                : index == 3
                                    ? 4
                                    : 0,
                    itemBuilder: (BuildContext context, int gridIndex) {
                      return ValueListenableBuilder(
                          valueListenable: d,
                          builder: (context, value, child) {
                            return InkWell(
                              onTap: () {
                                _pageChange(saleSettingItems[index][gridIndex].title.toString());
                                setState(() {
                                  selectedIndices[index] = gridIndex;
                                });
                              },
                              child: Card(
                                shadowColor: Color(0xff0000001A).withValues(alpha: 0.5),
                                color: AppColor.whiteText,
                                elevation: 8,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(32),
                                  ),
                                  side: BorderSide(
                                    width: 2,
                                    color: selectedIndices[index] == gridIndex ? AppColor.pinkText : AppColor.white,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      saleSettingItems[index][gridIndex].image,
                                    ),
                                    SizedBox(
                                      height: 8,
                                    ),
                                    ReusableText(
                                      text: getTranslated(
                                        '${saleSettingItems[index][gridIndex].title}',
                                        context,
                                      ),
                                      textAlign: TextAlign.center,
                                      color: AppColor.black,
                                      maxLines: 2,
                                    )
                                  ],
                                ),
                              ),
                            );
                          });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
