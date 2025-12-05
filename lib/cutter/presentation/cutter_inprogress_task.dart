import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:lovoj/cutter/model/cutter_inprogress_model.dart';
import 'package:lovoj/cutter/model/cutter_response_model.dart';
import 'package:lovoj/cutter/widget/cutter_list_card.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';

class CutterInProgressTasks extends HookWidget {
  CutterInProgressTasks({
    required this.controller,
    required this.oflineTasks,
    required this.onProblem,
    required this.onFinish,
    required this.onRefresh,
  });
  final ScrollController controller;
  final List<CutterMyOrder> oflineTasks;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onProblem;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onFinish;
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
                                var _pI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) => e.productData != null)
                                    : -1;
                                var _bI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) => (e.billingData?.length ?? 0) > 0)
                                    : -1;
                                var _oI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) => e.orderInfo != null)
                                    : -1;
                                return _pI != -1 &&
                                        _item.productData != null &&
                                        _item.productData!.isNotEmpty &&
                                        _item.productData![_pI].productData != null
                                    ? HookBuilder(builder: (context) {
                                        final _bloc = useMemoized(() => sl<CutterBloc>());
                                        return Container(
                                          width: double.maxFinite,
                                          child: CutterListCard(
                                            index: index,
                                            item: _pI != -1 && _item.productData![_pI].productData != null
                                                ? ProductData.fromJson(_item.productData![_pI].productData!.toJson())
                                                : ProductData(),
                                            billingData: _bI != -1 && _item.productData![_bI].billingData != null
                                                ? (BillingData.fromJson(
                                                    _item.productData![_bI].billingData!.firstOrNull?.toJson() ?? {}))
                                                : BillingData(),
                                            bloc: _bloc,
                                            orderInfo: _oI != -1
                                                ? (OrderInfo.fromJson(_item.productData![_oI].orderInfo!.toJson()))
                                                : OrderInfo(),
                                            productId: _item.productData![_pI].productData?.id ?? '',
                                            isAvailable: false,
                                            isOnProgress: true,
                                            onFinish: () {
                                              onFinish(index, _pI, _oI, false);
                                            },
                                            onProblem: () {
                                              onProblem(index, _pI, _oI, false);
                                            },
                                          ),
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      oflineTasks.isEmpty
                          ? Center(
                              child: ReusableText(
                                text: "You haven't Accepted any Task Yet!",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        height: 40.h,
                      ),
                      state is CutterLoadingMoreState
                          ? Center(
                              child: ReusableCircularProgress.loadMoreIndicator(),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
          ),
        );
      },
    );
  }
}
