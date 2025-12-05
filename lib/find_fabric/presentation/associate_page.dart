import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';

final _formKey = GlobalKey<FormState>();

class AssociatePage extends StatelessWidget {
  AssociatePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        onPressed: () {
          Navigator.pop(context);
        },
        title: ReusableText(
          text: 'Associate Apply',
          fontSize: 20.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                child: Wrap(
                  runSpacing: 10,
                  children: [
                    ReusableText(
                      text: 'Designer Name',
                      textStyle: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    ReusableTextField(
                      fillColor: Color(0xffFFFFFF),
                    ),
                    ReusableText(
                      text: 'Add Address',
                      textStyle: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    ReusableTextField(
                      fillColor: Color(0xffFFFFFF),
                      hintText: 'House / Flat / Floor No.',
                      hintColor: Color(0xff636363),
                    ),
                    ReusableTextField(
                      fillColor: Color(0xffFFFFFF),
                      hintText: 'Apartment / Road / Area (Optional)',
                      hintColor: Color(0xff636363),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.43,
                          child: ReusableTextField(
                            fillColor: Color(0xffFFFFFF),
                            hintText: 'City',
                            hintColor: Color(0xff636363),
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.43,
                          child: ReusableTextField(
                            fillColor: Color(0xffFFFFFF),
                            hintText: 'Pin Code',
                            hintColor: Color(0xff636363),
                          ),
                        ),
                      ],
                    ),
                    ReusableText(
                      text: 'Upload Documents',
                      textStyle: TextStyle(
                          color: Color(0xff000000),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    ReusableTextField(
                      fillColor: Color(0xffFFFFFF),
                      hintText: 'Aadhaar Card',
                      hintColor: Color(0xff0172B6),
                      suffixIcon: Icon(
                        Icons.check_circle_outline,
                        color: Color(0xff0172B6),
                      ),
                    ),
                    ReusableTextField(
                      fillColor: Color(0xffFFFFFF),
                      hintText: 'Pan Card',
                      hintColor: Color(0xff636363),
                      suffixIcon: Icon(
                        Icons.add_circle_outline,
                        color: Color(0xff636363),
                      ),
                    ),
                    ReusableTextField(
                      fillColor: Color(0xffFFFFFF),
                      hintText: 'Security Cheque',
                      hintColor: Color(0xff636363),
                      suffixIcon: Icon(
                        Icons.add_circle_outline,
                        color: Color(0xff636363),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      child: Radio(
                        value: 0,
                        groupValue: 0,
                        onChanged: (value) {},
                      ),
                    ),
                    SizedBox(
                      child: ReusableText(
                        text: 'Accept Agreement Terms & Conditions',
                        textStyle: TextStyle(
                            color: Color(0xff636363),
                            fontSize: 16,
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: ReusableButton(
                    text: 'Submit',
                    onPressed: () {},
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
