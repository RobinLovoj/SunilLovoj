import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/language/language.dart';
import 'package:lovoj/localization/app_localization.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  List<Language> allLanguage = languageList;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: getTranslated(
            'Language',
            context,
          ),
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(
                    height: 10.h,
                  ),
                  itemCount: allLanguage.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        changeLocale(context, lncode: allLanguage[index].isoCode.toString());
                      },
                      child: Container(
                        height: 55.h,
                        width: 55.w,
                        alignment: Alignment.center,
                        color: context.locale.toString().contains(allLanguage[index].isoCode.toString())
                            ? AppColor.pinkButton
                            : Color(0xffFFFFFF),
                        child: ReusableText(
                          textAlign: TextAlign.center,
                          fontFamily: AppFont.poppins,
                          text: allLanguage[index].name,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                          color: context.locale.toString().contains(allLanguage[index].isoCode.toString())
                              ? Color(0xffFFFFFF)
                              : Color(0xff252836),
                        ),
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
