// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
part of 'bill_invoice_globle.dart';

class ReadyMadeOrder extends HookWidget {
  const ReadyMadeOrder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      if (QuickOrderFormState().order.value.orderReadyMade != null &&
          QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty) {
        form.value.readymade.readyMade.clear();
        QuickOrderFormState().order.value.orderReadyMade!.forEach((e) {
          form.value.readymade.readyMade.add(e);
        });
      }
      if (QuickOrderFormState().order.value.orderAccessories != null &&
          QuickOrderFormState().order.value.orderAccessories!.isNotEmpty) {
        form.value.readymade.accessories.clear();
        QuickOrderFormState().order.value.orderAccessories!.forEach((e) {
          form.value.readymade.accessories.add(e);
        });
      }
      return () {};
    }, []);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          form.value.readymade.readyMade.isNotEmpty
              ? ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(
                    height: 20.h,
                  ),
                  itemCount: form.value.readymade.readyMade.length,
                  itemBuilder: (context, index) {
                    return HookBuilder(builder: (context) {
                      var _gst = useState<String>('IGST0');
                      return Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23.w),
                            border: Border.all(
                              color: Color(0xffCBCBCB),
                            ),
                            color: Colors.white),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 11.w),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                color: Colors.white,
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                        flex: 2,
                                        child: ReusableImage(
                                          reusableImageType: ReusableImageType.Network,
                                          imageUrl: form.value.readymade.readyMade[index].productImage ?? '',
                                          height: 109.h,
                                          borderRadius: BorderRadius.circular(16.w),
                                          boxFit: BoxFit.fitHeight,
                                          width: 120.w,
                                        )),
                                    SizedBox(
                                      width: 13.w,
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xffffab07),
                                              borderRadius: BorderRadius.circular(10.w),
                                            ),
                                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                            child: ReusableText(
                                              textAlign: TextAlign.center,
                                              text: form.value.readymade.readyMade[index].productName,
                                              fontSize: 16.sp,
                                              color: Colors.white,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              ReusableText(
                                                text: "Size :",
                                                maxLines: 1,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              SizedBox(
                                                width: 5.w,
                                              ),
                                              ReusableText(
                                                text: form.value.readymade.readyMade[index].productSize != null
                                                    ? form.value.readymade.readyMade[index].productSize!.entries
                                                        .firstWhereOrNull((e) => e.value != null)
                                                        ?.key
                                                        .toString()
                                                        .toUpperCase()
                                                    : '??',
                                                maxLines: 1,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              ReusableText(
                                                text: "Quantity :",
                                                maxLines: 1,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              SizedBox(
                                                width: 5.w,
                                              ),
                                              ReusableText(
                                                text: form.value.readymade.readyMade[index].productSize != null
                                                    ? form.value.readymade.readyMade[index].productSize!.entries
                                                        .firstWhereOrNull((e) => e.value != null && e.key != "_id")
                                                        ?.value
                                                        .toString()
                                                    : '??',
                                                maxLines: 1,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 19.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: ReusableTextField(
                                        boderRadius: 15.w,
                                        readOnly: true,
                                        controller: TextEditingController(
                                            text:
                                                "₹${(double.parse(form.value.readymade.readyMade[index].productPrice ?? '0') * int.parse(form.value.readymade.readyMade[index].productSize != null ? form.value.readymade.readyMade[index].productSize!.entries.firstWhereOrNull((e) => e.value != null && e.key != "_id")?.value.toString() ?? '1' : '1'))}"),
                                        keyboard: TextInputType.emailAddress,
                                        hintText: 'Enter Price',
                                        onChanged: (text) {},
                                        onFieldSubmitted: (p0) {},
                                        inputType: TextInputType.name,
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
                                            )),
                                      ),
                                    ),
                                    Icon(
                                      Icons.add,
                                      color: AppColor.pinkButton,
                                      size: 24,
                                    ),
                                    Expanded(
                                      child: PopOverDropDown(
                                        itemHeight: 55.h,
                                        itemMenuWidth: 139.w,
                                        hintText: 'Enter Gst',
                                        selectedTextColor: Colors.white,
                                        suffixIcon: Icon(
                                          Icons.arrow_forward_ios,
                                          color: AppColor.pinkButton,
                                          size: 18,
                                        ),
                                        height: 45.h,
                                        items: [
                                          'IGST0',
                                          // 'IGST5',
                                          // 'IGST12',
                                          // 'IGST18',
                                        ]
                                            .map(
                                              (e) => PopOverMenuItem(
                                                value: e,
                                                title: e,
                                              ),
                                            )
                                            .toList(),
                                        onChange: (value) {
                                          _gst.value = value;
                                          _gst.notifyListeners();
                                        },
                                        selectedColor: AppColor.pinkText,
                                        value: _gst.value,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                )
              : SizedBox.shrink(),
          SizedBox(
            height: 20.h,
          ),
          form.value.readymade.accessories.isNotEmpty
              ? ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(
                    height: 20.h,
                  ),
                  itemCount: form.value.readymade.accessories.length,
                  itemBuilder: (context, index) {
                    return HookBuilder(builder: (context) {
                      var _gst = useState<String>('IGST0');
                      return Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23.w),
                            border: Border.all(
                              color: Color(0xffCBCBCB),
                            ),
                            color: Colors.white),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 11.w),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                color: Colors.white,
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                        flex: 2,
                                        child: ReusableImage(
                                          reusableImageType: ReusableImageType.Network,
                                          imageUrl: form.value.readymade.accessories[index].productImage ?? '',
                                          height: 109.h,
                                          borderRadius: BorderRadius.circular(16.w),
                                          boxFit: BoxFit.fitHeight,
                                          width: 120.w,
                                        )),
                                    SizedBox(
                                      width: 13.w,
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                            child: ReusableText(
                                              textAlign: TextAlign.center,
                                              text: form.value.readymade.accessories[index].accessoriesName,
                                              fontSize: 16.sp,
                                              color: Colors.white,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              ReusableText(
                                                text: "Quantity :",
                                                maxLines: 1,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              SizedBox(
                                                width: 5.w,
                                              ),
                                              ReusableText(
                                                text: form.value.readymade.accessories[index].quantity,
                                                maxLines: 1,
                                                fontSize: 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 19.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: ReusableTextField(
                                        boderRadius: 15.w,
                                        readOnly: true,
                                        controller: TextEditingController(
                                            text:
                                                "₹${(double.parse(form.value.readymade.accessories[index].accessoriesPrice ?? '0') * int.parse(form.value.readymade.accessories[index].quantity ?? '1'))}"),
                                        keyboard: TextInputType.emailAddress,
                                        hintText: 'Enter Price',
                                        onChanged: (text) {},
                                        onFieldSubmitted: (p0) {},
                                        inputType: TextInputType.name,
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
                                            )),
                                      ),
                                    ),
                                    Icon(
                                      Icons.add,
                                      color: AppColor.pinkButton,
                                      size: 24,
                                    ),
                                    Expanded(
                                      child: PopOverDropDown(
                                        itemHeight: 55.h,
                                        itemMenuWidth: 139.w,
                                        hintText: 'Enter Gst',
                                        selectedTextColor: Colors.white,
                                        suffixIcon: Icon(
                                          Icons.arrow_forward_ios,
                                          color: AppColor.pinkButton,
                                          size: 18,
                                        ),
                                        height: 45.h,
                                        items: [
                                          'IGST0',
                                          // 'IGST5',
                                          // 'IGST12',
                                          // 'IGST18',
                                        ]
                                            .map(
                                              (e) => PopOverMenuItem(
                                                value: e,
                                                title: e,
                                              ),
                                            )
                                            .toList(),
                                        onChange: (value) {
                                          _gst.value = value;
                                          _gst.notifyListeners();
                                        },
                                        selectedColor: AppColor.pinkText,
                                        value: _gst.value,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                )
              : SizedBox.shrink(),
          SizedBox(
            height: 20.h,
          ),
        ],
      ),
    );
  }
}
