import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/currency/currency.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';;

class CountryPickerSheet {
  final BuildContext context;
  CountryPickerSheet(this.context);
  void show({Function(Currency currency)? onselect = null}) {
    List<Currency>? filteredCurrencies = currencyList;
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      isScrollControlled: true,
      showDragHandle: false,
      useRootNavigator: true,
      useSafeArea: true,
      barrierColor: Colors.black.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(ScreenUtil().setWidth(20)),
              topRight: Radius.circular(ScreenUtil().setWidth(20)),
              bottomLeft: Radius.zero,
              bottomRight: Radius.zero)),
      builder: (context) {
        return Container(
          width: double.infinity,
          height: MediaQuery.sizeOf(context).height * 0.9,
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24), vertical: ScreenUtil().setHeight(20)),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(ScreenUtil().setWidth(20)),
                  topRight: Radius.circular(ScreenUtil().setWidth(20)),
                  bottomLeft: Radius.zero,
                  bottomRight: Radius.zero)),
          child: StatefulBuilder(
            builder: (context, setState) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(12)),
                  width: double.infinity,
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.close,
                      size: ScreenUtil().setSp(24),
                      color: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(
                  height: ScreenUtil().setSp(10),
                ),
                Container(
                  width: double.infinity,
                  alignment: Alignment.topRight,
                  child: ReusableTextField(
                    hintText: "Search Currency by name",
                    boderRadius: ScreenUtil().setWidth(12),
                    onChanged: (p0) {
                      setState(() {
                        print("Searching for ==> $p0");
                        if (p0.trim().isNotEmpty) {
                          filteredCurrencies = currencyList
                              .where((element) => element.name.toLowerCase().contains(p0.toLowerCase()))
                              .toList();
                        } else {
                          filteredCurrencies = currencyList;
                        }
                      });
                    },
                  ),
                ),
                SizedBox(
                  height: ScreenUtil().setHeight(10),
                ),
                Container(
                  height: MediaQuery.sizeOf(context).height * 0.7,
                  child: ListView.separated(
                      shrinkWrap: true,
                      physics: BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            if (onselect != null) {
                              onselect(filteredCurrencies![index]);
                            }
                            Navigator.pop(context);
                          },
                          child: Container(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ReusableText(
                                  text: filteredCurrencies![index].flag,
                                  textStyle: TextStyle(
                                    fontSize: ScreenUtil().setSp(36),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(
                                  width: ScreenUtil().setWidth(10),
                                ),
                                ReusableText(
                                  text: filteredCurrencies![index].name,
                                  textStyle: TextStyle(fontSize: ScreenUtil().setSp(16)),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                            height: ScreenUtil().setHeight(10),
                          ),
                      itemCount: filteredCurrencies!.length),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
