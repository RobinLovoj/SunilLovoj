import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:lovoj/cutter/model/cutter_response_model.dart';
import 'package:lovoj/cutter/widget/cutter_list_card.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';

class CutterAvailableTasks extends HookWidget {
  CutterAvailableTasks({
    required this.onlineTasks,
    required this.controller,
    required this.oflineTasks,
    required this.onAccept,
    required this.onRefresh,
  });
  final List<List<IneNotAssignedProductDatum>> onlineTasks;
  final ScrollController controller;
  final List<List<IneNotAssignedProductDatum>> oflineTasks;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onAccept;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CutterBloc, CutterState>(
      listener: (context, state) {},
      builder: (context, state) {
        return LiquidPullToRefresh(
          onRefresh: onRefresh,
          showChildOpacityTransition: false,
          color: AppColor.pinkButton,
          child: SingleChildScrollView(
            controller: controller,
            physics: RangeMaintainingScrollPhysics(),
            child: state is CutterLoadingState
                ? Center(
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      addRepaintBoundaries: false,
                      padding: EdgeInsets.zero,
                      separatorBuilder: (context, index) => SizedBox(
                        height: 20.h,
                      ),
                      itemBuilder: (context, index) {
                        return CutterListCardSkeleton();
                      },
                      itemCount: 5,
                    ),
                  )
                : Column(
                    children: [
                      oflineTasks.isNotEmpty
                          ? ListView.separated(
                              itemCount: oflineTasks.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              addRepaintBoundaries: false,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => SizedBox(
                                height: 0.h,
                              ),
                              itemBuilder: (context, index) {
                                var _item = oflineTasks[index];
                                var _pI = _item.indexWhere((e) => e.productData != null && e.productData!.id != null);

                                var _bI = _item.indexWhere((e) => (e.billingData?.length ?? 0) > 0);
                                var _oI = _item.indexWhere((e) => e.orderInfo != null);

                                return _pI != -1 &&
                                        _item.isNotEmpty &&
                                        _item[_pI].productData != null &&
                                        _item[_pI].productData!.id != null
                                    ? HookBuilder(builder: (context) {
                                        final _bloc = useMemoized(() => sl<CutterBloc>());
                                        return CutterListCard(
                                          index: index,
                                          bloc: _bloc,
                                          isAvailable: true,
                                          isOnProgress: false,
                                          productId: _item[_pI].productData!.id ?? '',
                                          item: _item[_pI].productData ?? ProductData(),
                                          billingData: _bI != -1
                                              ? (_item[_bI].billingData?.firstOrNull ?? BillingData())
                                              : BillingData(),
                                          orderInfo: _oI != -1 ? (_item[_oI].orderInfo ?? OrderInfo()) : OrderInfo(),
                                          onAccept: () {
                                            onAccept(index, _pI, _oI, false);
                                          },
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      onlineTasks.isNotEmpty
                          ? ListView.separated(
                              itemCount: onlineTasks.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              addRepaintBoundaries: false,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => SizedBox(
                                height: 00.h,
                              ),
                              itemBuilder: (context, index) {
                                var _item = onlineTasks[index];
                                var _pI = _item.indexWhere((e) => e.productData != null && e.productData!.id != null);

                                var _bI = _item.indexWhere((e) => (e.billingData?.length ?? 0) > 0);
                                var _oI = _item.indexWhere((e) => e.orderInfo != null);

                                return _pI != -1 &&
                                        _item.isNotEmpty &&
                                        _item[_pI].productData != null &&
                                        _item[_pI].productData!.id != null
                                    ? HookBuilder(builder: (context) {
                                        final _bloc = useMemoized(() => sl<CutterBloc>());
                                        return CutterListCard(
                                          index: index,
                                          bloc: _bloc,
                                          isAvailable: true,
                                          isOnProgress: false,
                                          productId: _item[_pI].productData!.id ?? '',
                                          item: _item[_pI].productData ?? ProductData(),
                                          billingData: _bI != -1
                                              ? (_item[_bI].billingData?.firstOrNull ?? BillingData())
                                              : BillingData(),
                                          orderInfo: _oI != -1 ? (_item[_oI].orderInfo ?? OrderInfo()) : OrderInfo(),
                                          onAccept: () {
                                            onAccept(index, _pI, _oI, false);
                                          },
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      oflineTasks.isEmpty && onlineTasks.isEmpty
                          ? Center(child: ReusableText(text: "No Task Available to you yet"))
                          : SizedBox.shrink(),
                      state is CutterLoadingMoreState
                          ? ReusableCircularProgress.loadMoreIndicator()
                          : SizedBox.shrink(),
                      SizedBox(
                        height: 40.h,
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
