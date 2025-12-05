import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/expenses/widget/add_expenses_dialog.dart';

class ExpensesPage extends HookWidget {
  const ExpensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    void _deleteExpenses(BuildContext context, ValueNotifier<List<ExpensesItem>> catalogDetailsList, int index) {
      showDialog(
          barrierDismissible: true,
          context: context,
          builder: (_) {
            return HookBuilder(builder: (context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32.r),
                ),
                child: Container(
                  width: 380.w,
                  padding: EdgeInsets.all(24.h),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: "Delete Expenses",
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColor.black,
                          ),
                          InkWell(
                            child: Icon(
                              AntDesign.closecircle,
                              color: AppColor.pinkButton,
                              size: 24.sp,
                            ),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          )
                        ],
                      ),
                      SizedBox(height: 20.h),
                      ReusableText(
                        text: "Are you sure you want to delete this Expenses?",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff242424),
                        maxLines: 2,
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            child: ReusableButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              text: "No",
                              hight: 40.h,
                            ),
                          ),
                          SizedBox(width: 20.w),
                          Expanded(
                            child: ReusableButton(
                              onPressed: () {
                                catalogDetailsList.value.removeAt(index);
                                catalogDetailsList.value = [...catalogDetailsList.value];
                                Navigator.pop(context);
                              },
                              text: "Yes",
                              hight: 40.h,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            });
          });
    }

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableText(
          text: 'Expenses',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: HookBuilder(builder: (context) {
                  final expensesDetailList = useState<List<ExpensesItem>>([]);

                  return Container(
                    width: double.maxFinite,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.w),
                            border: expensesDetailList.value.isNotEmpty
                                ? Border.all(color: Color(0xffCBCBCB), width: 1.w)
                                : Border.all(
                                    color: Colors.transparent,
                                  ),
                          ),
                          child: ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            separatorBuilder: (context, index) => SizedBox(height: 10.h),
                            itemCount: expensesDetailList.value.length,
                            itemBuilder: (context, index) {
                              final item = expensesDetailList.value[index];
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      child: Row(
                                    children: [
                                      Container(
                                        width: 110.w,
                                        height: 110.h,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: CachedNetworkImageProvider(item.imageUrl),
                                          ),
                                          borderRadius: BorderRadius.circular(12.w),
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              ReusableText(
                                                text: 'Name: ',
                                                textStyle: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              ReusableText(
                                                text: item.name,
                                                textStyle: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5.h),
                                          Row(
                                            children: [
                                              ReusableText(
                                                text: 'price: ',
                                                textStyle: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              ReusableText(
                                                text: item.price,
                                                textStyle: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5.h),
                                          Row(
                                            children: [
                                              ReusableText(
                                                text: 'Date: ',
                                                textStyle: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              ReusableText(
                                                text: item.date,
                                                textStyle: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )),
                                  GestureDetector(
                                    onTap: () {
                                      _deleteExpenses(context, expensesDetailList, index);
                                    },
                                    child: Icon(
                                      Icons.delete,
                                      color: AppColor.pinkText,
                                    ),
                                  )
                                ],
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Center(
                          child: ReusableButton(
                            onPressed: () {
                              AddExpensesDialog(
                                context: context,
                                imageitle: 'Add Expenses',
                                hinttext: 'Enter Expenses Name',
                                lable: 'Name',
                                hinttext1: 'Enter Expenses Price',
                                lable1: 'Price',
                                hinttext2: 'Enter Expenses Date',
                                lable2: 'Date',
                                onSave: (form) {
                                  final newItem = ExpensesItem(
                                    imageUrl: form.Image.toString(),
                                    name: form.name.toString(),
                                    date: form.Date.toString(),
                                    price: form.Price.toString(),
                                  );

                                  expensesDetailList.value = [...expensesDetailList.value, newItem];
                                },
                              ).show();
                            },
                            hight: 52.h,
                            width: 192.w,
                            text: 'ADD EXPENSES',
                            prefixIcon: Icon(Icons.add, color: AppColor.white),
                          ),
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExpensesItem {
  final String imageUrl;
  final String name;
  final String date;
  final String price;

  ExpensesItem({required this.imageUrl, required this.name, required this.date, required this.price});
}
