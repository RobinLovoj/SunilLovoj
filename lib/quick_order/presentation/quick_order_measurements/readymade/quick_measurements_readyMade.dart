import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/measurment/measurment_add_item.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

class QuickMeasurementsReadyMadePage extends HookWidget {
  final String index;
  final String type;
  final bool is3DOrder;
  QuickMeasurementsReadyMadePage({
    super.key,
    required this.index,
    required this.type,
    this.is3DOrder = false,
  });

  @override
  Widget build(BuildContext context) {
    var _selectedSize = useState<String?>(null);
    var _productname = useState<String>('');
    bool isUpdated() {
      bool isChanged = false;
      OrderProductMeasuremnet? m = type == 'product'
          ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].orderProductMeasuremnet
          : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductMeasuremnet;

      if (m == null && _selectedSize.value != null && _selectedSize.value!.isNotEmpty) {
        isChanged = true;
      } else if (m != null && m.readymade == null && _selectedSize.value != null && _selectedSize.value!.isNotEmpty) {
        isChanged = true;
      } else if (m != null &&
          m.readymade != null &&
          _selectedSize.value != null &&
          _selectedSize.value!.isNotEmpty &&
          m.readymade != _selectedSize.value) {
        isChanged = true;
      } else if (m != null && m.readymade != null && _selectedSize.value == null) {
        isChanged = true;
      }

      return isChanged;
    }

    // Discard Callback
    void discardCallback() {
      bool hasChanges = isUpdated();
      if (hasChanges) {
        showCupertinoDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext ctx) => CupertinoAlertDialog(
            title: Text("Save Changes"),
            content: Text('Do you want to Save the Changes...'),
            actions: <CupertinoDialogAction>[
              CupertinoDialogAction(
                onPressed: () {
                  context.pop();
                  context.pop();
                },
                child: Text('No'),
              ),
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () {
                  BlocProvider.of<QuickOrderBloc>(context).add(
                    CustomMeasurementAdditemEvent(
                      context: context,
                      type: type,
                      customMeasurementAdd: QuickOrderAddMeasurment(
                        customerId: QuickOrderFormState().order.value.orderCustomer!.id,
                        products: [
                          Product(
                            productId: type == 'product'
                                ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].id
                                : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].id,
                            name: type == 'product'
                                ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].category
                                : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductName,
                            measurmentVoiceRecording: type == 'product'
                                ? QuickOrderFormState()
                                            .order
                                            .value
                                            .orderProduct![int.parse(index)]
                                            .orderProductMeasuremnet !=
                                        null
                                    ? QuickOrderFormState()
                                            .order
                                            .value
                                            .orderProduct![int.parse(index)]
                                            .orderProductMeasuremnet
                                            ?.voiceNote ??
                                        null
                                    : null
                                : QuickOrderFormState()
                                            .order
                                            .value
                                            .orderAlteration![int.parse(index)]
                                            .alterProductMeasuremnet !=
                                        null
                                    ? QuickOrderFormState()
                                            .order
                                            .value
                                            .orderAlteration![int.parse(index)]
                                            .alterProductMeasuremnet
                                            ?.voiceNote ??
                                        null
                                    : null,
                            measurmentSizePreference: _selectedSize.value,
                            mesurments: type == 'product'
                                ? QuickOrderFormState()
                                            .order
                                            .value
                                            .orderProduct![int.parse(index)]
                                            .orderProductMeasuremnet !=
                                        null
                                    ? QuickOrderFormState()
                                        .order
                                        .value
                                        .orderProduct![int.parse(index)]
                                        .orderProductMeasuremnet!
                                        .custom
                                        ?.map(
                                          (e) => Mesurment(
                                            alt1: e.alt1,
                                            alt2: e.alt2,
                                            mesurmentImage: e.mesaurementImage,
                                            mesurmentName: e.mesaurementName,
                                            size: e.size,
                                          ),
                                        )
                                        .toList()
                                    : []
                                : QuickOrderFormState()
                                            .order
                                            .value
                                            .orderAlteration![int.parse(index)]
                                            .alterProductMeasuremnet !=
                                        null
                                    ? QuickOrderFormState()
                                        .order
                                        .value
                                        .orderAlteration![int.parse(index)]
                                        .alterProductMeasuremnet!
                                        .custom
                                        ?.map(
                                          (e) => Mesurment(
                                            alt1: e.alt1,
                                            alt2: e.alt2,
                                            mesurmentImage: e.mesaurementImage,
                                            mesurmentName: e.mesaurementName,
                                            size: e.size,
                                          ),
                                        )
                                        .toList()
                                    : [],
                          )
                        ],
                      ),
                    ),
                  );
                  context.pop();
                },
                child: Text('Yes'),
              ),
            ],
          ),
        );
      } else {
        context.pop();
      }
    }

    void deleteReadymade() {
      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) => CupertinoAlertDialog(
          title: Text("Remove Size Preference"),
          content: Text('Are you sure you want to Clear this Size Preference'),
          actions: <CupertinoDialogAction>[
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                _selectedSize.value = null;
                _selectedSize.notifyListeners();
                Navigator.of(context).pop();
              },
              child: Text('Yes'),
            ),
          ],
        ),
      );
    }

    useEffect(() {
      Future.microtask(() {
        if (type == 'product') {
          OrderProduct p = QuickOrderFormState().order.value.orderProduct![int.parse(index)];
          _productname.value = p.category ?? '';
          if (p.orderProductMeasuremnet != null &&
              p.orderProductMeasuremnet!.readymade != null &&
              p.orderProductMeasuremnet!.readymade!.isNotEmpty) {
            _selectedSize.value = p.orderProductMeasuremnet!.readymade;
            _selectedSize.notifyListeners();
          }
        } else {
          OrderAlterationProduct p = QuickOrderFormState().order.value.orderAlteration![int.parse(index)];
          _productname.value = p.alterProductName ?? '';
          if (p.alterProductMeasuremnet != null &&
              p.alterProductMeasuremnet!.readymade != null &&
              p.alterProductMeasuremnet!.readymade!.isNotEmpty) {
            _selectedSize.value = p.alterProductMeasuremnet!.readymade;
            _selectedSize.notifyListeners();
          }
        }
      });

      return () {};
    }, []);

    return Scaffold(
      backgroundColor: Colors.white,
      // floatingActionButton: type == 'product'
      //     ? ThreeDViewButton(
      //         productItem: QuickOrderFormState().order.value.orderProduct![int.parse(index)],
      //         height: 40.h,
      //         size: 28.sp,
      //       )
      //     : null,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: is3DOrder ? '3D Order/Meas../Ready..' : 'Quick../Meas../Ready..',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(
          onPress: () {
            discardCallback();
          },
        ),
      ),
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {},
        builder: (ctx, state) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 9,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),
                        SizedBox(
                          width: double.maxFinite,
                          child: ReusableText(
                            text:
                                'Choose any ReadyMade Product Reference Size. which will be used for your Custom Designed Product.',
                            fontSize: 18.sp,
                            textAlign: TextAlign.center,
                            maxLines: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Container(
                          padding: EdgeInsets.all(14.w),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: Color(0xffABABAB),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 130.w,
                                    decoration: BoxDecoration(
                                      color: Color(0xffffab07),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8.w,
                                      vertical: 8.h,
                                    ),
                                    child: ReusableText(
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      text: _productname.value,
                                      fontSize: _productname.value.length > 8 ? 14.6.sp : 16.sp,
                                      color: Colors.white,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  ReusableCloseIcon(
                                    icon: Feather.trash,
                                    onTap: () {
                                      deleteReadymade();
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Align(
                                alignment: AlignmentDirectional.topStart,
                                child: ReusableText(
                                  text: 'Select Your size',
                                  textStyle: TextStyle(
                                    color: Color(0xff000000),
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'XS';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          // color: Colors.red,
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'XS' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: 'XS',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'XS' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'S';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'S' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: 'S',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'S' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'M';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'M' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: 'M',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'M' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'L';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'L' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: 'L',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'L' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'XL';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'XL' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: 'XL',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'XL' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'XXL';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'XXL' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: '2XL',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'XXL' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      _selectedSize.value = 'XXXL';
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Color(0xffDDDDDD),
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(30.r),
                                        color: _selectedSize.value == 'XXXL' ? AppColor.pinkButton : Colors.white,
                                      ),
                                      width: 41.w,
                                      height: 41.h,
                                      child: Center(
                                        child: ReusableText(
                                          text: '3XL',
                                          textStyle: TextStyle(
                                            color: _selectedSize.value == 'XXXL' ? Colors.white : Color(0xff888888),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          fontFamily: AppFont.poppins,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ReusableButton(
                        width: 180.w,
                        hight: 47.h,
                        text: 'Save',
                        isLoading: state is QuickOrderSubLoadingState,
                        buttonBackgroundColor: _selectedSize.value != null && _selectedSize.value!.isNotEmpty
                            ? AppColor.pinkButton
                            : Colors.grey[300],
                        loadingColorRightDot: AppColor.white,
                        loadingColorLeftDot: AppColor.white,
                        fontSize: 16.sp,
                        fontFamily: AppFont.poppins,
                        onPressed: () async {
                          if (_selectedSize.value != null && _selectedSize.value!.isNotEmpty) {
                            await showDialog(
                              context: context,
                              builder: (BuildContext ct) {
                                return AlertDialog(
                                  contentPadding: EdgeInsets.zero,
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      Container(
                                          height: 60.w,
                                          width: MediaQuery.of(context).size.width,
                                          child: Center(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 24.w,
                                                  ),
                                                  child: ReusableText(
                                                    text: 'Confirm',
                                                    textStyle: TextStyle(
                                                      color: Color(0xff0000000),
                                                      fontSize: 20.sp,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                    fontFamily: AppFont.poppins,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.only(right: 24.w),
                                                  child: ReusableCloseIcon(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    iconColor: AppColor.pinkButton,
                                                    size: 18.sp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )),
                                      Padding(
                                        padding: EdgeInsets.only(left: 24.w, right: 79.w, top: 20.w, bottom: 20.w),
                                        child: ReusableText(
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.start,
                                          maxLines: 4,
                                          text: 'Do you really want to save Measurments ReadyMade Size ?',
                                          textStyle: TextStyle(
                                              color: Color(0xff8C8C8C), fontSize: 14.sp, fontWeight: FontWeight.w400),
                                          fontFamily: AppFont.poppins,
                                        ),
                                      ),
                                      Padding(
                                          padding: const EdgeInsets.all(20.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              ReusableButton(
                                                hight: 52.w,
                                                width: 115.w,
                                                text: 'Cancel',
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                textColor: AppColor.pinkText,
                                                borderSideColor: AppColor.pinkText,
                                                buttonBackgroundColor: AppColor.whiteText,
                                                fontFamily: AppFont.poppins,
                                                onPressed: () {
                                                  Navigator.of(context, rootNavigator: true).pop(false);
                                                },
                                              ),
                                              ReusableButton(
                                                hight: 52.w,
                                                width: 115.w,
                                                text: 'Save',
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                textColor: AppColor.pinkText,
                                                borderSideColor: AppColor.pinkText,
                                                buttonBackgroundColor: AppColor.whiteText,
                                                fontFamily: AppFont.poppins,
                                                onPressed: () {
                                                  if (_selectedSize.value != null && _selectedSize.value!.isNotEmpty) {
                                                    BlocProvider.of<QuickOrderBloc>(context).add(
                                                      CustomMeasurementAdditemEvent(
                                                        context: context,
                                                        type: type,
                                                        customMeasurementAdd: QuickOrderAddMeasurment(
                                                          customerId:
                                                              QuickOrderFormState().order.value.orderCustomer!.id,
                                                          products: [
                                                            Product(
                                                              productId: type == 'product'
                                                                  ? QuickOrderFormState()
                                                                      .order
                                                                      .value
                                                                      .orderProduct![int.parse(index)]
                                                                      .id
                                                                  : QuickOrderFormState()
                                                                      .order
                                                                      .value
                                                                      .orderAlteration![int.parse(index)]
                                                                      .id,
                                                              name: type == 'product'
                                                                  ? QuickOrderFormState()
                                                                      .order
                                                                      .value
                                                                      .orderProduct![int.parse(index)]
                                                                      .category
                                                                  : QuickOrderFormState()
                                                                      .order
                                                                      .value
                                                                      .orderAlteration![int.parse(index)]
                                                                      .alterProductName,
                                                              measurmentVoiceRecording: type == 'product'
                                                                  ? QuickOrderFormState()
                                                                              .order
                                                                              .value
                                                                              .orderProduct![int.parse(index)]
                                                                              .orderProductMeasuremnet !=
                                                                          null
                                                                      ? QuickOrderFormState()
                                                                              .order
                                                                              .value
                                                                              .orderProduct![int.parse(index)]
                                                                              .orderProductMeasuremnet
                                                                              ?.voiceNote ??
                                                                          null
                                                                      : null
                                                                  : QuickOrderFormState()
                                                                              .order
                                                                              .value
                                                                              .orderAlteration![int.parse(index)]
                                                                              .alterProductMeasuremnet !=
                                                                          null
                                                                      ? QuickOrderFormState()
                                                                              .order
                                                                              .value
                                                                              .orderAlteration![int.parse(index)]
                                                                              .alterProductMeasuremnet
                                                                              ?.voiceNote ??
                                                                          null
                                                                      : null,
                                                              measurmentSizePreference: _selectedSize.value,
                                                              mesurments: type == 'product'
                                                                  ? QuickOrderFormState()
                                                                              .order
                                                                              .value
                                                                              .orderProduct![int.parse(index)]
                                                                              .orderProductMeasuremnet !=
                                                                          null
                                                                      ? QuickOrderFormState()
                                                                          .order
                                                                          .value
                                                                          .orderProduct![int.parse(index)]
                                                                          .orderProductMeasuremnet!
                                                                          .custom
                                                                          ?.map(
                                                                            (e) => Mesurment(
                                                                              alt1: e.alt1,
                                                                              alt2: e.alt2,
                                                                              mesurmentImage: e.mesaurementImage,
                                                                              mesurmentName: e.mesaurementName,
                                                                              size: e.size,
                                                                            ),
                                                                          )
                                                                          .toList()
                                                                      : []
                                                                  : QuickOrderFormState()
                                                                              .order
                                                                              .value
                                                                              .orderAlteration![int.parse(index)]
                                                                              .alterProductMeasuremnet !=
                                                                          null
                                                                      ? QuickOrderFormState()
                                                                          .order
                                                                          .value
                                                                          .orderAlteration![int.parse(index)]
                                                                          .alterProductMeasuremnet!
                                                                          .custom
                                                                          ?.map(
                                                                            (e) => Mesurment(
                                                                              alt1: e.alt1,
                                                                              alt2: e.alt2,
                                                                              mesurmentImage: e.mesaurementImage,
                                                                              mesurmentName: e.mesaurementName,
                                                                              size: e.size,
                                                                            ),
                                                                          )
                                                                          .toList()
                                                                      : [],
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                  Navigator.pop(context);
                                                },
                                              ),
                                            ],
                                          ))
                                    ],
                                  ),
                                );
                              },
                            );
                          }
                        },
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
