// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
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

class PayPalPage extends HookWidget {
  PayPalPage({
    required this.payPalId,
  });
  final List<Paypal> payPalId;

  @override
  Widget build(BuildContext context) {
    final _payPalController = useTextEditingController();

    useEffect(() {
      if (payPalId.isNotEmpty) {
        _payPalController.text = payPalId.last.paypalNumber!;
      }
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: 'PayPal ID',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(
          onPress: () {
            GoRouter.of(context).pop(_payPalController.text);
          },
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<PaymentSetupBloc, PaymentSetupState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Container(
              padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 24.w, vertical: 20.h),
              child: Column(
                children: [
                  ReusableTextField(
                    controller: _payPalController,
                    excludedLabelText: 'PayPal ID',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    isLabelExcluded: true,
                    boderRadius: 15.w,
                    hintText: 'Enter Paypal ID',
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
                    height: 30.h,
                  ),
                  ReusableButton(
                    width: 129.w,
                    onPressed: () {
                      if (_payPalController.text.isNotEmpty) {
                        BlocProvider.of<PaymentSetupBloc>(context).add(
                          PaymentAddEvent(
                            paypalNumber: _payPalController.text,
                          ),
                        );
                      } else {
                        ReusableSnackbar(
                                message: "Invalid PayPal Id",
                                isDefault: false,
                                isError: true)
                            .showSnackMessage();
                      }
                    },
                    isLoading: state is PaymentSetupLoadingState,
                    text: 'Save',
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
