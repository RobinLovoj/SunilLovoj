import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/shopping_cart/cubit/product_cubit.dart';

class ShoppingAddress extends StatefulWidget {
  const ShoppingAddress({super.key});

  @override
  State<ShoppingAddress> createState() => _ShoppingAddressState();
}

class _ShoppingAddressState extends State<ShoppingAddress> {
  final ValueNotifier<bool> isVisibility = ValueNotifier(false);
  @override
  void initState() {
    super.initState();
    selectedAddress = addressData[0];
  }

  List<Map<String, String>> addressData = [
    {
      "name": "John Doe",
      "street": "Suite 685 28736 Ober brunner \nVillage, Koeppshire,",
      "city": "ND 14321",
    },
    {
      "name": "Jane Smith",
      "street": "Suite 685 28736 Ober brunner \nVillage, Koeppshire,",
      "city": "ND 14321",
    },
  ];

  Map<String, String>? selectedAddress;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: ReusableAppBar(
          leading: ReusablebackButton(),
          title: ReusableText(
            text: 'Address',
            fontFamily: AppFont.poppins,
            fontSize: 18.sp,
            fontWeight: FontWeight.w400,
            color: Color(0xFF000000),
          ),
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 36.h),
          height: double.maxFinite,
          child: BlocBuilder<ProductCubit, ProductState>(
              builder: (_, productState) {
            return productState.when(
              initial: () =>
                  Center(child: ReusableText(text: 'Add to Some Product')),
              add: (cartProduct, apiStatusEnum) {
                return (cartProduct?.isEmpty ?? false)
                    ? Center(child: ReusableText(text: 'Add Product'))
                    : Column(
                        children: [
                          Expanded(
                            flex: 9,
                            child: SingleChildScrollView(
                              child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadiusDirectional.circular(
                                      32,
                                    ),
                                    border: Border.all(
                                        color: Color(0xffE0E0E0), width: 1),
                                    boxShadow: [
                                      BoxShadow(
                                        offset: Offset(0, 4),
                                        color: Color.fromARGB(0, 0, 60, 0),
                                      )
                                    ]),
                                child: Column(
                                  children: [
                                    ListView.separated(
                                      shrinkWrap: true,
                                      separatorBuilder: (context, index) =>
                                          SizedBox(
                                        height: 30.h,
                                      ),
                                      itemCount: addressData.length,
                                      itemBuilder: (context, index) {
                                        return ListTile(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          title: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              ReusableText(
                                                text: addressData[index]
                                                    ["name"]!,
                                                fontFamily: AppFont.poppins,
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF000000),
                                              ),
                                              ReusableText(
                                                text: addressData[index]
                                                    ["street"]!,
                                                fontFamily: AppFont.poppins,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xFF000000),
                                              ),
                                              ReusableText(
                                                text: addressData[index]
                                                    ["city"]!,
                                                fontFamily: AppFont.poppins,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xFF000000),
                                              )
                                            ],
                                          ),
                                          trailing: Radio<Map<String, String>>(
                                            value: addressData[index],
                                            groupValue: selectedAddress,
                                            onChanged:
                                                (Map<String, String>? value) {
                                              setState(() {
                                                selectedAddress = value;
                                              });
                                            },
                                            activeColor: AppColor.pinkButton,
                                          ),
                                        );
                                      },
                                    ),
                                    ReusableButton(
                                        isBoxDecoration: false,
                                        hight: 48.h,
                                        onPressed: () {
                                          GoRouter.maybeOf(context)?.push(
                                              "${AppRouteName.addAddress}?isEdit='true'");
                                        },
                                        text: 'Edit Address',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        textColor: AppColor.pinkText,
                                        buttonBackgroundColor:
                                            Color(0xFFFFFFFF),
                                        borderSideColor: Color(0xffF603D0),
                                        boderWidth: 1),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    ReusableButton(
                                        isBoxDecoration: false,
                                        hight: 48.h,
                                        onPressed: () {
                                          GoRouter.maybeOf(context)
                                              ?.push(AppRouteName.addAddress);
                                        },
                                        text: 'Add a New Address',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        textColor: AppColor.pinkText,
                                        buttonBackgroundColor:
                                            Color(0xFFFFFFFF),
                                        borderSideColor: Color(0xffF603D0),
                                        boderWidth: 1),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 50.h,
                          ),
                          Expanded(
                              flex: 1,
                              child: ValueListenableBuilder(
                                  valueListenable: isVisibility,
                                  builder: (_, value, __) {
                                    return ReusableButton(
                                      isBoxDecoration: isVisibility.value,
                                      isLoading: value,
                                      onPressed: (){},
                                      // onPressed: () async {
                                      //   isVisibility.value = true;
                                      //   isVisibility.value =
                                      //       await InAppRozarPay(
                                      //               context: context)
                                      //           .rozarPayCall(
                                      //               email: context
                                      //                   .read<GlobalDataCubit>()
                                      //                   .loginModel!
                                      //                   .user!
                                      //                   .mobileNumber
                                      //                   .toString(),
                                      //               price: cartProduct!
                                      //                   .sumBy((element) =>
                                      //                       int.tryParse(
                                      //                           element.price)!)
                                      //                   .toInt(),
                                      //               phoneNumber: context
                                      //                   .read<GlobalDataCubit>()
                                      //                   .loginModel!
                                      //                   .user!
                                      //                   .mobileNumber
                                      //                   .toString());
                                      // },
                                     
                                      text: 'Make Payment',
                                      textColor: AppColor.whiteText,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: AppFont.poppins,
                                    );
                                  }))
                        ],
                      );
              },
            );
          }),
        ));
  }
}
