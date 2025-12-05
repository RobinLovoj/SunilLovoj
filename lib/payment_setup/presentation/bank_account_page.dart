import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_bloc.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_event.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_state.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';

class BanckAccount extends HookWidget with ValidationMixin {
  final List<Account> accounts;

  BanckAccount({super.key, required this.accounts});

  @override
  Widget build(BuildContext context) {
    final _accountNumberController = useTextEditingController();
    final _bankNameController = useTextEditingController();
    final _ifscNumberController = useTextEditingController();
    final _accountHolderController = useTextEditingController();

    useEffect(() {
      if (accounts.isNotEmpty) {
        _accountNumberController.text = accounts.last.accNumber!;
        _bankNameController.text = accounts.last.bankName!;
        _ifscNumberController.text = accounts.last.ifscCode!;
        _accountHolderController.text = accounts.last.accHolderName!;
      }
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: 'Banck Account',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(
          onPress: () {
            Account accountDetails = Account(
              accNumber: _accountNumberController.text,
              bankName: _bankNameController.text,
              ifscCode: _ifscNumberController.text,
              accHolderName: _accountHolderController.text,
            );

            GoRouter.of(context).pop(accountDetails);
          },
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<PaymentSetupBloc, PaymentSetupState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Container(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w, vertical: 20.h),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ReusableTextField(
                      controller: _accountNumberController,
                      excludedLabelText: 'Account Number',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      keyboard: TextInputType.number,
                      isLabelExcluded: true,
                      boderRadius: 15.w,
                      hintText: 'Enter Account Number',
                      onChanged: (value) {},
                      onFieldSubmitted: (p0) {},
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
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      controller: _bankNameController,
                      excludedLabelText: 'Bank Name',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      isLabelExcluded: true,
                      boderRadius: 15.w,
                      hintText: 'Enter Bank Name',
                      onChanged: (value) {},
                      onFieldSubmitted: (p0) {},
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
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      controller: _ifscNumberController,
                      excludedLabelText: 'IFSC/Routing Number',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      isLabelExcluded: true,
                      boderRadius: 15.w,
                      hintText: 'Enter IFSC/Routing Number',
                      onChanged: (value) {},
                      onFieldSubmitted: (p0) {},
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
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      controller: _accountHolderController,
                      excludedLabelText: 'Account Holder Name',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      isLabelExcluded: true,
                      boderRadius: 15.w,
                      hintText: 'Enter IFSC/Routing Number',
                      onChanged: (value) {},
                      onFieldSubmitted: (p0) {},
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
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableButton(
                      width: 129.w,
                      onPressed: () {
                        if (_accountHolderController.text.isNotEmpty &&
                            _accountNumberController.text.isNotEmpty &&
                            _bankNameController.text.isNotEmpty &&
                            _ifscNumberController.text.isNotEmpty) {
                          BlocProvider.of<PaymentSetupBloc>(context).add(PaymentAddEvent(
                            accNumber: _accountNumberController.text,
                            accHolderName: _accountHolderController.text,
                            bankName: _bankNameController.text,
                            ifscCode: _ifscNumberController.text,
                          ));
                        } else {
                          ReusableSnackbar(message: "Invalid Bank Account Details", isDefault: false, isError: true).showSnackMessage();
                        }
                      },
                      isLoading: state is PaymentSetupLoadingState,
                      text: 'Save',
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
