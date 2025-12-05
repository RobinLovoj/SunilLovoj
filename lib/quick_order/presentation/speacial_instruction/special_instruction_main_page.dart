import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_inst_product.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_int_alteration.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

class SpecialInstrictionMainPage extends StatefulWidget {
  SpecialInstrictionMainPage();

  @override
  State<SpecialInstrictionMainPage> createState() => _SpecialInstrictionMainPageState();
}

class _SpecialInstrictionMainPageState extends State<SpecialInstrictionMainPage> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Set initial value immediately
    final hasOrderProducts = QuickOrderFormState().order.value.orderProduct != null &&
        QuickOrderFormState().order.value.orderProduct!.isNotEmpty;
    _currentIndex = hasOrderProducts ? 0 : 1;
  }

  @override
  Widget build(BuildContext context) {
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
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 10.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(12.r),
                        onTap: () {
                          setState(() {
                            _currentIndex = 0;
                          });
                        },
                        child: AnimatedContainer(
                          width: 160.w,
                          height: 47.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              12.r,
                            ),
                            color: _currentIndex == 0 ? AppColor.pinkButton : Colors.white,
                            border: Border.all(
                              width: 1.w,
                              color: _currentIndex == 0 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                          duration: Duration(milliseconds: 700),
                          child: Center(
                            child: ReusableText(
                              text: 'Product',
                              color: _currentIndex == 0 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(12.r),
                        onTap: () {
                          setState(() {
                            _currentIndex = 1;
                          });
                        },
                        child: AnimatedContainer(
                          width: 160.w,
                          height: 47.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              12.r,
                            ),
                            color: _currentIndex == 1 ? AppColor.pinkButton : Colors.white,
                            border: Border.all(
                              width: 1.w,
                              color: _currentIndex == 1 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                          duration: Duration(milliseconds: 700),
                          child: Center(
                            child: ReusableText(
                              text: 'Alteration',
                              color: _currentIndex == 1 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: [
                      SpecialInstructionProduct(
                        state: state,
                      ),
                      SpecialInstructuinAlteration(
                        state: state,
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
