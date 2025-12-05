// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/customer/model/get_all_measurement_model.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/quick_measurements_list.dart';

class CustomerMeasurementCustomPage extends HookWidget {
  final String gender;
  final String customerId;
  CustomerMeasurementCustomPage({required this.gender, required this.customerId});

  @override
  Widget build(BuildContext context) {
    final _searchController = useTextEditingController();
    var getAllMeasurements = useState<GetAllMeasurementModel>(GetAllMeasurementModel());
    useEffect(() {
      Future.microtask(() {
        if (customerId.isNotEmpty) {
          BlocProvider.of<QuickOrderBloc>(context).add(GetAllMeasurementsEvent(customerId: customerId));
        }
      });
      return () {};
    }, []);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Customer/Meas../ Custom',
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
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {
          if (state is GetAllMeasurementsState) {
            getAllMeasurements.value = GetAllMeasurementModel.fromJson(state.getAllMeasurements.toJson());
            getAllMeasurements.notifyListeners();
          }
        },
        builder: (context, state) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ReusableSearchBox(
                  textController: _searchController,
                  searchHint: "Search Product Name",
                  onSearchTap: (query) {
                    if (query.isNotEmpty) {
                    } else {}
                  },
                  onSearchQuery: (value) {
                    if (value.isNotEmpty) {
                    } else {}
                  },
                ),
                Expanded(
                  flex: 7,
                  child: SingleChildScrollView(
                    physics: ClampingScrollPhysics(),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),
                        state is QuickOrderLoadingState
                            ? Center(child: ReusableCircularProgress.circularProgressIndicator())
                            : SizedBox.shrink(),
                        getAllMeasurements.value.customerMeasurements != null &&
                                getAllMeasurements.value.customerMeasurements!.isNotEmpty
                            ? ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) => SizedBox(
                                      height: 15.h,
                                    ),
                                itemCount: getAllMeasurements.value.customerMeasurements?.length ?? 0,
                                itemBuilder: (context, index) {
                                  var item = getAllMeasurements.value.customerMeasurements![index];
                                  return ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    addRepaintBoundaries: true,
                                    padding: EdgeInsets.zero,
                                    itemBuilder: (context, pIndex) {
                                      var pItem = item.products?[pIndex];
                                      return Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xffffffff),
                                          border: Border.all(
                                            width: 1.w,
                                            color: Color.fromARGB(50, 184, 184, 184),
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                                offset: Offset(0, 4), blurRadius: 5, color: Color.fromARGB(5, 0, 0, 0))
                                          ],
                                          borderRadius: BorderRadius.circular(15.w),
                                        ),
                                        child: ListTile(
                                          onTap: () {
                                            context.push(
                                              "${AppRouteName.customerAddMeasurement}/$gender/$customerId",
                                              extra: pItem,
                                            );
                                          },
                                          title: ReusableText(
                                            text: pItem?.name ?? '',
                                            color: Color(0xFF000000),
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: AppFont.poppins,
                                          ),
                                          trailing: Icon(
                                            Icons.arrow_forward_ios,
                                            color: AppColor.pinkButton,
                                            size: 18,
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 15.h,
                                    ),
                                    itemCount: item.products?.length ?? 0,
                                    shrinkWrap: true,
                                  );
                                })
                            : state is QuickOrderLoadingState
                                ? SizedBox.shrink()
                                : ReusableText(text: "No Existing Measurements Available"),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Center(
                  child: ReusableButton(
                    hight: 47.h,
                    onPressed: () {
                      context.push("${AppRouteName.customerAddMeasurement}/$gender/$customerId");
                    },
                    text: 'Add New Measurement',
                  ),
                ),
                SizedBox(
                  height: 40.h,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CutomMesaurments {
  String title;
  List<QuickMeasurementsList> styles;
  CutomMesaurments({
    required this.title,
    required this.styles,
  });
}
