// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ChatPage extends HookWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final _messageController = useTextEditingController();
    var _messages = useState<List<String>>([
      'Have issue with one feature.',
      'Report a Issue.',
    ]);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Chat With Us',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 16.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                decoration: BoxDecoration(
                    boxShadow: [BoxShadow(blurRadius: 19, color: Color(0xff000000).withValues(alpha: 0.15))],
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(10.w), topRight: Radius.circular(10.w))),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(19.w),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), color: Color(0xfff3f3f3)),
                      child: Center(
                        child: ReusableSvg(imageName: "assets/new_svg/chat_support.svg"),
                      ),
                    ),
                    SizedBox(
                      width: 15.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: 'Lovoj',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff060606),
                          fontFamily: AppFont.jost,
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        ReusableText(
                          text: 'Support',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff060606),
                          fontFamily: AppFont.jost,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Expanded(
                flex: 9,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableImage(
                            imageUrl:
                                'https://s3-alpha-sig.figma.com/img/80bf/e3e3/5a3ffa5791268362ae19931d0e5a810d?Expires=1702252800&Signature=eluecCzgL7xmQP8HZOkjFxkSvhb6FkG9Xo0UzMwIncZ8~i2ojg21cJjOFSMiiwyUEJ9RBS1qtbgrIESPpndckvI2~IOvjbeyJnvGbohrLjUeI0E5VReIN4qF8DAHvCng~EehiIaGPXh-8uh6UOqm0U085uOieUHUNeMoHxahwbRKfHeRsPzKAhzJmCSo3PjDglCsg~tzu5DvcQflAYDL3Ciwf2eo57j1TxqEcIp29Y6L9Urzloguf~l5kjLDAsP7XIcE~PX8XgBhtsw9-LfXUyJgCv9suxZZuECBvGJNVSzb50Pb-tb9p6eJEnHUdU6xVGbTprfVhh6frcNsUDuVSw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
                            reusableImageType: ReusableImageType.Network,
                            width: 24.w,
                            height: 24.w,
                            boxFit: BoxFit.none,
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          ReusableText(
                            text: 'Got questions? We can help!',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff000000),
                            fontFamily: AppFont.poppins,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      Container(
                          height: 410.h,
                          width: double.maxFinite,
                          child: SingleChildScrollView(
                            reverse: true,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _messages.value.map((e) {
                                return Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                  margin: EdgeInsets.only(
                                    bottom: 15.h,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xff000000).withValues(alpha: 0.10),
                                    ),
                                    color: Color(0xffF3F3F3),
                                    borderRadius: BorderRadius.circular(164.w),
                                  ),
                                  child: ReusableText(
                                    text: e,
                                    textAlign: TextAlign.center,
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                );
                              }).toList(),
                            ),
                          )),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                        ),
                        decoration: BoxDecoration(
                          boxShadow: [BoxShadow(blurRadius: 19, color: Color(0xff000000).withValues(alpha: 0.15))],
                          color: Color(0xffffffff),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10.w),
                            bottomRight: Radius.circular(10.w),
                          ),
                        ),
                        child: ReusableTextField(
                          maxLine: 3,
                          hintText: 'Write a message',
                          controller: _messageController,
                          textStyle: TextStyle(
                            fontFamily: AppFont.jost,
                            color: Color(0xff606060),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          hintColor: Color(0xff8C8C8C),
                          enableBorderColor: Colors.transparent,
                          disabledBorderColor: Colors.transparent,
                          focusedBorderColor: Colors.transparent,
                          suffixIcon: InkWell(
                            onTap: () {
                              if (_messageController.text.trim().isNotEmpty) {
                                _messages.value.add(_messageController.text);
                                _messageController.clear();
                                _messages.notifyListeners();
                              }
                            },
                            child: Container(
                                padding: EdgeInsets.all(10.w),
                                width: 42.w,
                                height: 42.h,
                                decoration:
                                    BoxDecoration(color: Color(0xff000000), borderRadius: BorderRadius.circular(100)),
                                child: Center(
                                  child: Icon(
                                    Icons.arrow_upward_outlined,
                                    color: Color(0xffffffff),
                                  ),
                                )),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
