// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_bloc.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_event.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_state.dart';
import 'package:lovoj/payment_setup/mock_data/payment_setup_mock_data.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';

class PaymentSetupPage extends HookWidget {
  const PaymentSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _paymentMethods = useState<PaymentMethods>(PaymentMethods());

    useEffect(() {
      BlocProvider.of<PaymentSetupBloc>(context).add(PaymentSetupGetMethodsEvent());
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Payment Setup',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: BlocConsumer<PaymentSetupBloc, PaymentSetupState>(
          listener: (context, state) {
            if (state is PaymentSetupMethodGetState &&
                state.list.data != null &&
                state.list.data!.paymentMethods != null) {
              _paymentMethods.value = state.list.data!.paymentMethods!;
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24)),
                child: Column(
                  children: [
                    state is PaymentSetupMethodsLoadingState
                        ? Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: ReusableCircularProgress.circularProgressIndicator(),
                            ),
                          )
                        : ListView.separated(
                            padding: EdgeInsets.only(top: ScreenUtil().setHeight(20)),
                            separatorBuilder: (context, index) => SizedBox(
                                  height: 20,
                                ),
                            shrinkWrap: true,
                            itemCount: paymentSetupList.length,
                            physics: BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Card(
                                elevation: 0,
                                child: ListTile(
                                  onTap: () async {
                                    switch (index) {
                                      case 0:
                                        GoRouter.maybeOf(context)
                                            ?.push(
                                          AppRouteName.payPalPage,
                                          extra: _paymentMethods.value.paypal != null &&
                                                  _paymentMethods.value.paypal!.isNotEmpty
                                              ? _paymentMethods.value.paypal
                                              : List<Paypal>.from([]),
                                        )
                                            .whenComplete(() {
                                          BlocProvider.of<PaymentSetupBloc>(context).add(PaymentSetupGetMethodsEvent());
                                        });
                                        break;
                                      case 1:
                                        GoRouter.maybeOf(context)
                                            ?.push(
                                          AppRouteName.ibanNumberPage,
                                          extra: _paymentMethods.value.iban != null &&
                                                  _paymentMethods.value.iban!.isNotEmpty
                                              ? _paymentMethods.value.iban
                                              : List<Iban>.from([]),
                                        )
                                            .whenComplete(() {
                                          BlocProvider.of<PaymentSetupBloc>(context).add(PaymentSetupGetMethodsEvent());
                                        });

                                        break;
                                      case 2:
                                        GoRouter.maybeOf(context)
                                            ?.push(
                                          AppRouteName.banckAccount,
                                          extra: _paymentMethods.value.account != null &&
                                                  _paymentMethods.value.account!.isNotEmpty
                                              ? _paymentMethods.value.account!
                                              : List<Account>.from([]),
                                        )
                                            .whenComplete(() {
                                          BlocProvider.of<PaymentSetupBloc>(context).add(PaymentSetupGetMethodsEvent());
                                        });
                                        break;
                                      case 3:
                                        GoRouter.maybeOf(context)
                                            ?.push(
                                          AppRouteName.upiIdPage,
                                          extra:
                                              _paymentMethods.value.upi != null && _paymentMethods.value.upi!.isNotEmpty
                                                  ? _paymentMethods.value.upi
                                                  : List<Upi>.from([]),
                                        )
                                            .whenComplete(() {
                                          BlocProvider.of<PaymentSetupBloc>(context).add(PaymentSetupGetMethodsEvent());
                                        });
                                        break;
                                      case 4:
                                        GoRouter.maybeOf(context)
                                            ?.push(
                                          AppRouteName.paymentQrCode,
                                          extra: _paymentMethods.value.qrCode != null &&
                                                  _paymentMethods.value.qrCode!.isNotEmpty
                                              ? _paymentMethods.value.qrCode
                                              : List<QrCode>.from([]),
                                        )
                                            .whenComplete(() {
                                          BlocProvider.of<PaymentSetupBloc>(context).add(PaymentSetupGetMethodsEvent());
                                        });
                                        break;
                                    }
                                  },
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(width: 2, color: Color(0xffE8E6EA)),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  leading: Container(
                                    width: 42.w,
                                    height: 42.h,
                                    decoration: BoxDecoration(
                                      color: AppColor.pinkButton.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: Center(
                                      child: paymentSetupList[index].image,
                                    ),
                                  ),
                                  title: ReusableText(
                                    text: paymentSetupList[index].title,
                                    textStyle: TextStyle(
                                      fontSize: ScreenUtil().setSp(16),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                  trailing: Icon(
                                    Icons.arrow_forward_rounded,
                                    color: AppColor.pinkButton,
                                  ),
                                ),
                              );
                            }),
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
