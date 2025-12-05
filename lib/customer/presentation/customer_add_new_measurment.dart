// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/customer/model/get_all_measurement_model.dart';
import 'package:lovoj/customer/model/customer_measurement_custom_request.dart';
import 'package:lovoj/customer/presentation/customer_measurement_custom_page.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/quick_measurements_list.dart';
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart';
import 'package:lovoj/quick_order/widget/product/product_search_widget.dart';
import 'package:lovoj/quick_order_setup/widget/add_dailouge.dart';

class CustomerAddCmeasurment extends HookWidget {
  final String gender;
  final String customerId;
  final CustomerMeasurementProduct? measuremnts;
  const CustomerAddCmeasurment({
    required this.gender,
    required this.customerId,
    required this.measuremnts,
  });

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();
    var _customerItem = useState<List<CutomMesaurments>>([]);

    var _filterList = useState<List<Datum>>([]);
    var _form = useState<CustomerMeasurementCustomRequest>(
      CustomerMeasurementCustomRequest(
        customerId: customerId,
        categories: [],
      ),
    );

    bool isUpdate() {
      return measuremnts != null && measuremnts!.mesurments != null && measuremnts!.mesurments!.isNotEmpty;
    }

    useEffect(() {
      Future.microtask(() {
        if (measuremnts != null && measuremnts!.mesurments != null && measuremnts!.mesurments!.isNotEmpty) {
          _customerItem.value.clear();
          _customerItem.value.add(
            CutomMesaurments(
              title: measuremnts?.name ?? "??",
              styles: measuremnts!.mesurments!
                  .map(
                    (e) => QuickMeasurementsList(
                      image: e.mesurmentImage ?? e.customerOwnMeasurmentImage,
                      alt1: e.alt1 ?? '',
                      alt2: e.alt2 ?? '',
                      size: e.size ?? '',
                      title: e.mesurmentName ?? 'NA',
                      id: e.id ?? '',
                    ),
                  )
                  .toList(),
            ),
          );
          _customerItem.notifyListeners();
        }
      });
      return () {};
    }, const []);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: isUpdate() ? 'Edit Measurement' : 'Add Measurement',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: ReusablebackButton(),
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (ctx, state) {
            if (state is QuickOrderProductSearchState && state.products.data != null) {
              _filterList.value.clear();
              for (var e in state.products.data!) {
                _filterList.value.add(Datum.fromJson(e.toJson()));
                _filterList.notifyListeners();
              }
            } else if (state is QuickOrderGetMeasumentState &&
                state.itemList.data != null &&
                state.itemList.data!.isNotEmpty) {
              if (_customerItem.value.any((element) =>
                      element.title.toString().trim().toString() ==
                      state.itemList.data!.last.categoriename.toString().trim().toLowerCase()) ==
                  false) {
                _customerItem.value.add(CutomMesaurments(
                    title: state.itemList.data!.last.categoriename ?? "??",
                    styles: state.itemList.data!.last.measurements != null &&
                            state.itemList.data!.last.measurements!.isNotEmpty
                        ? state.itemList.data!.last.measurements!
                            .map(
                              (e) => QuickMeasurementsList(
                                  image: e.mesurmentImage, title: e.name, alt1: '', alt2: '', size: ''),
                            )
                            .toList()
                        : []));
                BlocProvider.of<QuickOrderBloc>(context).add(
                  QuickOrderCustomerAllMeasurementEvent(
                    category: state.itemList.data!.last.categoriename ?? "??",
                    customerId: customerId,
                  ),
                );

                _customerItem.notifyListeners();
                _filterList.value.clear();
                _filterList.notifyListeners();
                _productName.clear();
              }
            } else if (state is QuickOrderCustomerAllMeasurementSate &&
                state.measurements.mesurments != null &&
                state.measurements.mesurments!.isNotEmpty) {
              if (state.measurements.mesurments != null && state.measurements.mesurments!.isNotEmpty) {
                var _Ci = _customerItem.value.indexWhere((element) =>
                    element.title.toString().trim().toLowerCase() ==
                    state.measurements.name.toString().trim().toLowerCase());
                if (_Ci != -1) {
                  for (var cats in state.measurements.mesurments!) {
                    var _index = _customerItem.value[_Ci].styles.indexWhere((e) =>
                        e.title.toString().trim().toLowerCase() == cats.mesurmentName.toString().trim().toLowerCase());
                    if (_index != -1) {
                      _customerItem.value[_Ci].styles[_index].alt1 = cats.alt1 ?? '';
                      _customerItem.value[_Ci].styles[_index].alt1 = cats.alt2 ?? '';
                      _customerItem.value[_Ci].styles[_index].alt1 = cats.size ?? '';
                    } else {
                      _customerItem.value[_Ci].styles.add(QuickMeasurementsList(
                        image: cats.mesurmentImage ?? cats.customerOwnMeasurmentImage,
                        alt1: cats.alt1,
                        alt2: cats.alt2,
                        size: cats.size,
                        title: cats.mesurmentName,
                        id: 'new',
                      ));
                    }
                    _customerItem.notifyListeners();
                  }
                }
              }
            } else {
              _filterList.value.clear();
              _filterList.notifyListeners();
            }
          },
          builder: (ctx, state) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isUpdate()
                      ? SizedBox.shrink()
                      : ReusableSearchBox(
                          textController: _productName,
                          searchHint: "Search Product Name",
                          onSearchTap: (query) {
                            if (query.isNotEmpty) {
                              BlocProvider.of<QuickOrderBloc>(context).add(
                                QuickOrderProductSearchEvent(
                                    storeid: context.read<GlobalDataCubit>().loginModel!.user!.storeId, query: query),
                              );
                            } else {
                              _filterList.value.clear();
                              _filterList.notifyListeners();
                            }
                          },
                          onSearchQuery: (value) {
                            if (value.isNotEmpty) {
                              BlocProvider.of<QuickOrderBloc>(context).add(
                                QuickOrderProductSearchEvent(
                                    storeid: context.read<GlobalDataCubit>().loginModel!.user!.storeId, query: value),
                              );
                            } else {
                              _filterList.value.clear();
                              _filterList.notifyListeners();
                            }
                          },
                        ),
                  SizedBox(
                    height: isUpdate() ? 0 : 20.h,
                  ),
                  (_filterList.value.isEmpty && _customerItem.value.isNotEmpty) || _productName.text.isEmpty
                      ? ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: _customerItem.value.length,
                          itemBuilder: (BuildContext ctx, int index) {
                            return HookBuilder(
                              builder: (ctx) {
                                return Card(
                                  margin: EdgeInsets.all(0),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.w),
                                    side: BorderSide(
                                      width: 1.w,
                                      color: Color(0xffABABAB),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(14.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 38.h,
                                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12.w),
                                                  color: Color(0xffFFAB07),
                                                  border: Border.all(width: 1.w, color: Color(0xffFFAB07))),
                                              child: Center(
                                                child: ReusableText(
                                                  text: _customerItem.value[index].title,
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColor.whiteText,
                                                  fontFamily: AppFont.poppins,
                                                ),
                                              ),
                                            ),
                                            isUpdate()
                                                ? SizedBox.shrink()
                                                : Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Color(0xffE8E6EA),
                                                        width: 1.w,
                                                      ),
                                                      borderRadius: BorderRadius.all(Radius.circular(15)),
                                                    ),
                                                    width: 52.w,
                                                    height: 52.h,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        _customerItem.value.removeAt(index);
                                                        _customerItem.notifyListeners();
                                                      },
                                                      child: ReusableSvg(
                                                        imageName: SvgImages.delete,
                                                        fit: BoxFit.none,
                                                      ),
                                                    ),
                                                  ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        ListView.separated(
                                          separatorBuilder: (context, index) => SizedBox(
                                            height: 10.h,
                                          ),
                                          itemCount: _customerItem.value[index].styles.length,
                                          addAutomaticKeepAlives: false,
                                          addRepaintBoundaries: false,
                                          physics: BouncingScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (ctx, innerIndex) {
                                            var item = _customerItem.value[index].styles[innerIndex];
                                            return HookBuilder(builder: (context) {
                                              var _size = useTextEditingController(text: item.size);
                                              var _alt1 = useTextEditingController(text: item.alt1);
                                              var _alt2 = useTextEditingController(text: item.alt2);
                                              useEffect(() {
                                                _size.text = item.size ?? '';
                                                _alt1.text = item.alt1 ?? '';
                                                _alt2.text = item.alt2 ?? '';
                                                return () {};
                                              }, [item.size, item.alt1, item.alt2]);
                                              return Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      ReusableText(
                                                        text: item.title.toString(),
                                                        color: Color(0xff252836),
                                                        fontSize: 18.sp,
                                                        fontWeight: FontWeight.w500,
                                                        fontFamily: AppFont.poppins,
                                                      ),
                                                      item.id == 'new'
                                                          ? GestureDetector(
                                                              onTap: () {
                                                                _customerItem.value[index].styles.removeAt(innerIndex);
                                                                _customerItem.notifyListeners();
                                                              },
                                                              child: ClipRRect(
                                                                child: SvgPicture.asset(
                                                                  SvgImages.delete,
                                                                  fit: BoxFit.none,
                                                                ),
                                                              ),
                                                            )
                                                          : SizedBox.shrink(),
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    children: [
                                                      Card(
                                                        elevation: 0,
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(16.w),
                                                          side: BorderSide(
                                                            color: Color(0xffc1c5d6),
                                                            width: 1.w,
                                                          ),
                                                        ),
                                                        child: ReusableImage(
                                                          imageUrl: item.image,
                                                          reusableImageType: ReusableImageType.Network,
                                                          height: 79.h,
                                                          width: 79.w,
                                                          boxFit: BoxFit.cover,
                                                          borderRadius: BorderRadius.circular(16.w),
                                                        ),
                                                      ),
                                                      ReusableTextField(
                                                        border: OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(0xff000000).withValues(alpha: 0.9)),
                                                            borderRadius: BorderRadius.all(Radius.circular(4.0))),
                                                        boderRadius: 4.w,
                                                        height: 10.h,
                                                        width: 20.w,
                                                        fillColor: Color(0xffFFFFFF),
                                                        controller: _size,
                                                        hintText: 'Size',
                                                        textFormFiledWidth: 69.w,
                                                        textFormFiledHeight: 42.h,
                                                        hintColor: Color(0xffc1c5d6),
                                                        textAlign: TextAlign.center,
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                                                        hintStyle: TextStyle(
                                                          color: Color(0xffc1c5d6),
                                                          fontSize: 18.sp,
                                                          fontWeight: FontWeight.w500,
                                                          fontFamily: AppFont.poppins,
                                                        ),
                                                      ),
                                                      ReusableTextField(
                                                        border: OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(0xff000000).withValues(alpha: 0.9)),
                                                            borderRadius: BorderRadius.all(Radius.circular(4.0))),
                                                        boderRadius: 4.w,
                                                        height: 10.h,
                                                        width: 20.w,
                                                        fillColor: Color(0xffFFFFFF),
                                                        controller: _alt1,
                                                        hintText: 'alt1',
                                                        textFormFiledWidth: 69.w,
                                                        textFormFiledHeight: 42.h,
                                                        hintColor: Color(0xffc1c5d6),
                                                        textAlign: TextAlign.center,
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 0.w, vertical: 3.h),
                                                        hintStyle: TextStyle(
                                                          color: Color(0xffc1c5d6),
                                                          fontSize: 18.sp,
                                                          fontWeight: FontWeight.w500,
                                                          fontFamily: AppFont.poppins,
                                                        ),
                                                      ),
                                                      ReusableTextField(
                                                        border: OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(0xff000000).withValues(alpha: 0.9)),
                                                            borderRadius: BorderRadius.all(Radius.circular(4.0))),
                                                        boderRadius: 4.w,
                                                        height: 10.h,
                                                        width: 20.w,
                                                        fillColor: Color(0xffFFFFFF),
                                                        controller: _alt2,
                                                        hintText: 'alt2',
                                                        textFormFiledWidth: 69.w,
                                                        textFormFiledHeight: 42.h,
                                                        textAlign: TextAlign.center,
                                                        contentPadding:
                                                            EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                                                        hintColor: Color(0xffc1c5d6),
                                                        hintStyle: TextStyle(
                                                          color: Color(0xffc1c5d6),
                                                          fontSize: 18.sp,
                                                          fontWeight: FontWeight.w500,
                                                          fontFamily: AppFont.poppins,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              );
                                            });
                                          },
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            Container(
                                              child: GestureDetector(
                                                onTap: () {
                                                  MeasurmentDailouge(
                                                    context: context,
                                                    hinttext: 'Measurement Name',
                                                    lable: 'Measurement Name',
                                                    imageitle: 'Measurement Image',
                                                    onSave: (value) {
                                                      _customerItem.value[index].styles.add(
                                                        QuickMeasurementsList(
                                                          image: value.image,
                                                          title: value.title,
                                                          alt1: '',
                                                          alt2: '',
                                                          size: '',
                                                          id: 'new',
                                                        ),
                                                      );

                                                      _customerItem.notifyListeners();
                                                    },
                                                  ).show();
                                                  ;
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Color(0xffE8E6EA),
                                                      width: 1.w,
                                                    ),
                                                    borderRadius: BorderRadius.all(Radius.circular(15)),
                                                  ),
                                                  width: 52.w,
                                                  height: 52.h,
                                                  child: Icon(
                                                    Icons.add,
                                                    color: AppColor.pinkButton,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(height: 10.h);
                          },
                        )
                      : state is QuickOrderLoadingState
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColor.pinkButton,
                              ),
                            )
                          : state is QuickOrderProductSearchState && state.products.data != null
                              ? ProductSearchWidget(
                                  onSelected: (selectedItem) {
                                    BlocProvider.of<QuickOrderBloc>(context).add(
                                      QuickOrderGetMeasurmentEvent(
                                        category: selectedItem.gender!.categories![0].name!,
                                        own: false,
                                        gender: gender.toLowerCase() == 'female'
                                            ? 'Women'
                                            : gender.toLowerCase() == 'male'
                                                ? 'Men'
                                                : 'Both',
                                        storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
                                      ),
                                    );
                                  },
                                  items: _filterList.value,
                                  resultCount: _filterList.value.length.toString(),
                                  resultTitle: '${_productName.text}',
                                )
                              : Container(
                                  child: Center(
                                    child: ReusableText(
                                      text: 'No Results Found',
                                      fontSize: 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                  SizedBox(
                    height: 20.h,
                  ),
                  _customerItem.value.isNotEmpty
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 130.w,
                              height: 52.h,
                              child: ReusableButton(
                                onPressed: () async {
                                  await showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          contentPadding: EdgeInsets.zero,
                                          backgroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.w)),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: <Widget>[
                                              Container(
                                                  height: 60.h,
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
                                                          child: InkWell(
                                                            onTap: () {
                                                              Navigator.of(context, rootNavigator: true).pop(false);
                                                            },
                                                            child: Icon(
                                                              MaterialIcons.cancel,
                                                              color: AppColor.pinkButton,
                                                              size: 24.w,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )),
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(left: 24.w, right: 79.w, top: 20.w, bottom: 20.w),
                                                child: ReusableText(
                                                  overflow: TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                  maxLines: 4,
                                                  text: 'Are you really want to save Measurments section data?',
                                                  textStyle: TextStyle(
                                                      color: Color(0xff8C8C8C),
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w400),
                                                  fontFamily: AppFont.poppins,
                                                ),
                                              ),
                                              Padding(
                                                  padding: const EdgeInsets.all(20.0),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                      ReusableButton(
                                                        hight: 52.h,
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
                                                        hight: 52.h,
                                                        width: 115.w,
                                                        text: 'Save',
                                                        fontSize: 16.sp,
                                                        isLoading: state is QuickOrderLoadingState,
                                                        fontWeight: FontWeight.w600,
                                                        textColor: AppColor.pinkText,
                                                        borderSideColor: AppColor.pinkText,
                                                        buttonBackgroundColor: AppColor.whiteText,
                                                        fontFamily: AppFont.poppins,
                                                        onPressed: () {
                                                          for (var items in _customerItem.value) {
                                                            var i = _customerItem.value.indexOf(items);
                                                            _form.value.categories!.add(
                                                              CategoryRequest(
                                                                name: items.title,
                                                                mesurments: items.styles
                                                                    .map((e) => MesurmentRequest(
                                                                          mesurmentImage: e.image,
                                                                          mesurmentName: e.title,
                                                                          mesurmentNumber: 'M${i}',
                                                                          size: e.size ?? '',
                                                                          alt1: e.alt1 ?? '',
                                                                          alt2: e.alt2 ?? '',
                                                                        ))
                                                                    .toList(),
                                                              ),
                                                            );
                                                          }
                                                          BlocProvider.of<QuickOrderBloc>(context).add(
                                                            CustomerMeasurementCustomEvent(
                                                              context: context,
                                                              customerMeasurementCustom: _form.value,
                                                              callback: () {
                                                                BlocProvider.of<QuickOrderBloc>(context).add(
                                                                    GetAllMeasurementsEvent(customerId: customerId));
                                                              },
                                                            ),
                                                          );
                                                          Navigator.pop(context);
                                                        },
                                                      ),
                                                    ],
                                                  ))
                                            ],
                                          ),
                                        );
                                      });
                                },
                                text: 'Save',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                textColor: AppColor.pinkText,
                                borderSideColor: AppColor.pinkText,
                                buttonBackgroundColor: AppColor.whiteText,
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                          ],
                        )
                      : SizedBox.shrink(),
                  _customerItem.value.isEmpty && _filterList.value.isEmpty
                      ? ReusableText(
                          text: "Search Product By There name to Add Product Measurement",
                          textAlign: TextAlign.center,
                          maxLines: 6,
                          fontWeight: FontWeight.w400,
                        )
                      : SizedBox.shrink(),
                ],
              ),
            );
          },
        ),
      )),
    );
  }
}
