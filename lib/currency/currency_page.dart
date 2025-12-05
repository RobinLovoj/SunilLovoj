import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/currency/currency.dart';
import 'package:lovoj/currency/currency_picker.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';;

class CurrencyPage extends StatefulWidget {
  const CurrencyPage({super.key});

  @override
  State<CurrencyPage> createState() => _CurrencyPageState();
}

class _CurrencyPageState extends State<CurrencyPage> {
  Currency? selectedCurrency;
  List<Currency> selectedCurrencies = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: 'Currency',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24)),
          child: Column(
            children: [
              SizedBox(
                height: ScreenUtil().setHeight(20),
              ),
              ReusableButton(
                isBoxDecoration: true,
                onPressed: () {
                  CountryPickerSheet(context).show(
                    onselect: (currency) {
                      setState(() {
                        selectedCurrencies.add(currency);
                      });
                    },
                  );
                },
                text: "Add New Currency",
                style: TextStyle(
                    fontFamily: AppFont.poppins,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(
                height: ScreenUtil().setHeight(20),
              ),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(
                    height: ScreenUtil().setHeight(10),
                  ),
                  itemCount: selectedCurrencies.length,
                  itemBuilder: (context, index) {
                    Currency currentCurrency = selectedCurrencies[index];
                    return ListTile(
                      tileColor: Colors.white,
                      leading: ReusableText(
                        fontFamily: AppFont.poppins,
                        text: selectedCurrencies[index].flag,
                        fontSize: ScreenUtil().setSp(25),
                        fontWeight: FontWeight.w500,
                        color: Color(0xff252836),
                      ),
                      title: ReusableText(
                        fontFamily: AppFont.poppins,
                        text: currentCurrency.code,
                        fontSize: ScreenUtil().setSp(18),
                        fontWeight: FontWeight.w500,
                        color: Color(0xff252836),
                      ),
                      trailing: ReusableText(
                        fontFamily: AppFont.poppins,
                        text: currentCurrency.symbol,
                        fontSize: ScreenUtil().setSp(18),
                        fontWeight: FontWeight.w500,
                        color: Color(0xff252836),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
