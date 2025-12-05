import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_order_measurement_alteration.dart';
import 'package:lovoj/quick_order/presentation/quick_order_measurements/quick_order_measurement_product.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

class QuickOrderMeasurmentsPage extends HookWidget {
  QuickOrderMeasurmentsPage();

 
  @override
  Widget build(BuildContext context) {
    var _currentIndex = useState<int>(0);

    useEffect(() {
      Future.microtask(() {
        if (QuickOrderFormState().order.value.orderProduct != null &&
            QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
          _currentIndex.value = 0;
        } else {
          _currentIndex.value = 1;
        }
      });
      return null;
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick Order/Measurments',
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
                          _currentIndex.value = 0;
                          _currentIndex.notifyListeners();
                        },
                        child: AnimatedContainer(
                          width: 160.w,
                          height: 47.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              12.r,
                            ),
                            color: _currentIndex.value == 0 ? AppColor.pinkButton : Colors.white,
                            border: Border.all(
                              width: 1.w,
                              color: _currentIndex.value == 0 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                          duration: Duration(milliseconds: 700),
                          child: Center(
                            child: ReusableText(
                              text: 'Product',
                              color: _currentIndex.value == 0 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(12.r),
                        onTap: () {
                          _currentIndex.value = 1;
                          _currentIndex.notifyListeners();
                        },
                        child: AnimatedContainer(
                          width: 160.w,
                          height: 47.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              12.r,
                            ),
                            color: _currentIndex.value == 1 ? AppColor.pinkButton : Colors.white,
                            border: Border.all(
                              width: 1.w,
                              color: _currentIndex.value == 1 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                          duration: Duration(milliseconds: 700),
                          child: Center(
                            child: ReusableText(
                              text: 'Alteration',
                              color: _currentIndex.value == 1 ? AppColor.white : AppColor.pinkButton,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex.value,
                    children: [
                      QuickOrderMeasurementProduct(
                        state: state,
                      ),
                      QuickOrderMeasurementAlteration(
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
