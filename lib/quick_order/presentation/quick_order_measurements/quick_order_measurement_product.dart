import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product_list_item_card_widget.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';

class QuickOrderMeasurementProduct extends HookWidget {
  final QuickOrderState state;
  const QuickOrderMeasurementProduct({
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();
    var _filterList = useState<List<SearchItem>>([]);
    final _searchPoduct = useTextEditingController();
    var _productList = useState<List<OrderProduct>>([]);

    useEffect(() {
      Future.microtask(() {
        if (QuickOrderFormState().order.value.orderProduct != null &&
            QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
          _productList.value =
              List.from(QuickOrderFormState().order.value.orderProduct ?? []);
        }
      });
      return null;
    });

    return Container(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        bottom: 20.h,
      ),
      height: double.maxFinite,
      child: SingleChildScrollView(
        child: Column(
          children: [
            ReusableSearchBox(
              textController: _searchPoduct,
              searchHint: "Search Product Name",
              onSearchTap: (query) {
                if (QuickOrderFormState().order.value.orderProduct != null &&
                    QuickOrderFormState()
                        .order
                        .value
                        .orderProduct!
                        .isNotEmpty) {
                  if (query.replaceAll(" ", "").isNotEmpty) {
                    List<OrderProduct> _tmp = List.from(
                        QuickOrderFormState().order.value.orderProduct ?? []);
                    _productList.value = _tmp
                        .where((e) => e.productName
                            .toString()
                            .toLowerCase()
                            .contains(query.toLowerCase()))
                        .toList();
                    _productList.notifyListeners();
                  } else {
                    _productList.value = List.from(
                        QuickOrderFormState().order.value.orderProduct ?? []);
                    _productList.notifyListeners();
                  }
                }
              },
              onSearchQuery: (value) {},
            ),
            SizedBox(
              height: 10.h,
            ),
            state is QuickOrderProductLoadingState
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColor.pinkButton,
                    ),
                  )
                : _filterList.value.isEmpty &&
                            (state is QuickOrderProductSearchState == false) ||
                        _productName.text.isEmpty
                    ? _productList.value.isEmpty
                        ? Center(
                            child: Text("No Products Added yet",
                                style: TextStyle(color: AppColor.black)),
                          )
                        : ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            separatorBuilder: (context, index) => SizedBox(
                              height: 20.h,
                            ),
                            reverse: true,
                            itemCount: QuickOrderFormState()
                                    .order
                                    .value
                                    .orderProduct
                                    ?.length ??
                                0,
                            itemBuilder: (context, index) {
                              var item = QuickOrderFormState()
                                  .order
                                  .value
                                  .orderProduct![index];
                              return HookBuilder(
                                builder: (context) {
                                  return BlocConsumer<QuickOrderBloc,
                                      QuickOrderState>(
                                    listener: (context, state) {},
                                    builder: (context, state) {
                                      return Stack(
                                        children: [
                                          ProductListItemCardWidget(
                                            item: item,
                                            onMeasurementTap: () {
                                              context.push(
                                                  "${AppRouteName.quickMeasurmentsMainPageRouteName}?index=${index}");
                                            },
                                            onInstructionTap: () {
                                              context.push(
                                                  "${AppRouteName.specialInstrictionPage}?index=${index}");
                                            },
                                          ),
                                          ((item.orderProductMeasuremnet != null &&
                                                      ((item.orderProductMeasuremnet!.custom != null && item.orderProductMeasuremnet!.custom!.isNotEmpty) ||
                                                          (item.orderProductMeasuremnet!.voiceNote != null &&
                                                              item
                                                                  .orderProductMeasuremnet!
                                                                  .voiceNote!
                                                                  .isNotEmpty) ||
                                                          (item.orderProductMeasuremnet!.readymade != null &&
                                                              item
                                                                  .orderProductMeasuremnet!
                                                                  .readymade!
                                                                  .isNotEmpty))) ||
                                                  (item.ordereProductSpeacialInstruction != null &&
                                                      (item.ordereProductSpeacialInstruction!.isNotEmpty &&
                                                          item.ordereProductSpeacialInstruction!.every((e) =>
                                                              (e.pictures != null && e.pictures!.isNotEmpty) ||
                                                              (e.voiceNotes != null &&
                                                                  e.voiceNotes!.isNotEmpty) ||
                                                              (e.notes != null && e.notes!.isNotEmpty) ||
                                                              (e.drawings != null && e.drawings!.isNotEmpty)))))
                                              ? Positioned(
                                                  top: 0,
                                                  right: 0,
                                                  child: ReusableSvg(
                                                      imageName:
                                                          SvgImages.done),
                                                )
                                              : SizedBox.shrink()
                                        ],
                                      );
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
    );
  }
}
