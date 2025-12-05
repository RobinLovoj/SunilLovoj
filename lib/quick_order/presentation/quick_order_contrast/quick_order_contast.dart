// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: must_be_immutable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product_list_item_card_widget.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';

class QuickOrderContrastPage extends HookWidget {
  QuickOrderContrastPage();

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();
    var _filterList = useState<List<SearchItem>>([]);
    final _searchPoduct = useTextEditingController();
    var _productList = useState<List<OrderProduct>>([]);

    useEffect(() {
      if (QuickOrderFormState().order.value.orderProduct != null &&
          QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
        _productList.value = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
      }
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick Order/Contrast',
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
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
              height: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ReusableSearchBox(
                      textController: _searchPoduct,
                      searchHint: "Search Product Name",
                      onSearchTap: (query) {
                        if (QuickOrderFormState().order.value.orderProduct != null &&
                            QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
                          if (query.replaceAll(" ", "").isNotEmpty) {
                            List<OrderProduct> _tmp = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
                            _productList.value = _tmp
                                .where((e) => e.productName.toString().toLowerCase().contains(query.toLowerCase()))
                                .toList();
                            _productList.notifyListeners();
                          } else {
                            _productList.value = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
                            _productList.notifyListeners();
                          }
                        }
                      },
                      onSearchQuery: (value) {},
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    state is QuickOrderProductLoadingState
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColor.pinkButton,
                            ),
                          )
                        : _filterList.value.isEmpty && (state is QuickOrderProductSearchState == false) ||
                                _productName.text.isEmpty
                            ? _productList.value.isEmpty
                                ? Center(
                                    child: Text("No Products Added yet", style: TextStyle(color: AppColor.black)),
                                  )
                                : ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 20.h,
                                    ),
                                    reverse: true,
                                    itemCount: _productList.value.length,
                                    itemBuilder: (context, index) {
                                      var item = _productList.value[index];
                                      return BlocConsumer<QuickOrderBloc, QuickOrderState>(
                                        listener: (context, state) {},
                                        builder: (context, state) {
                                          return ProductListItemCardWidget(
                                            item: item,
                                            onMeasurementTap: () {
                                              context.push(
                                                  "${AppRouteName.quickMeasurmentsMainPageRouteName}?index=${index}");
                                            },
                                            onInstructionTap: () {
                                              context.push("${AppRouteName.specialInstrictionPage}?index=${index}");
                                            },
                                          );
                                        },
                                      );
                                    },
                                  )
                            : SearchResultWidget(
                                resultTitle: _productName.text,
                                resultCount: _filterList.value.length.toString(),
                                items: _filterList.value,
                                onSelected: (item) {},
                              ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
