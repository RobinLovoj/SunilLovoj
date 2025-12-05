import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_state.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';
import 'package:lovoj/stitiching/widget/stitching_item_widget.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';

class StitchingAvaialbleTask extends HookWidget {
  StitchingAvaialbleTask({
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
    return BlocConsumer<StylistBloc, StylistState>(
      listener: (context, state) {},
      builder: (context, state) {
        return LiquidPullToRefresh(
          onRefresh: onRefresh,
          color: AppColor.pinkButton,
          child: SingleChildScrollView(
            controller: controller,
            physics: RangeMaintainingScrollPhysics(),
            child: state is StitchingLoadingState
                ? ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return MasterCardSkeltonLoading();
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      height: 20.h,
                    ),
                    itemCount: 5,
                  )
                : Column(
                    children: [
                      oflineTasks.isNotEmpty
                          ? ListView.separated(
                              itemCount: oflineTasks.where((e) {
                                var _inde = e.indexWhere((_item) => _item.orderInfo != null);
                                return _inde != -1 && e[_inde].orderInfo!.mastertailorStatus != null;
                              }).length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              addRepaintBoundaries: false,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => SizedBox(
                                height: 0.h,
                              ),
                              itemBuilder: (context, index) {
                                var _item = oflineTasks[index];
                                var _pI = _item.indexWhere((e) => e.productData != null);
                                var _mI = _item.indexWhere((e) =>
                                    e.measurementData != null &&
                                    e.measurementData!.mesurments != null &&
                                    e.measurementData!.mesurments!.isNotEmpty);
                                var _sI = _item.indexWhere((e) =>
                                    e.specialInstructionData != null &&
                                    e.specialInstructionData!.specialInstructions != null &&
                                    e.specialInstructionData!.specialInstructions!.isNotEmpty);
                                var _cI = _item.indexWhere((e) => e.contrastsData != null);
                                var _bI = _item.indexWhere((e) => (e.billingData?.length ?? 0) > 0);
                                var _oI = _item.indexWhere((e) => e.orderInfo != null);
                                var _cU = _item.indexWhere((e) => (e.customerData?.length ?? 0) > 0);
                                return _pI != -1 && _item.isNotEmpty && _item[_pI].productData != null
                                    ? HookBuilder(builder: (context) {
                                        final bloc = useMemoized(() => sl<StitchingBloc>());
                                        return StitchingItemWidget(
                                          index: index,
                                          obj: oflineTasks[index],
                                          item: _item[_pI].productData ?? ProductData(),
                                          billingData: _bI != -1
                                              ? (_item[_bI].billingData?.firstOrNull ?? SBillingData())
                                              : SBillingData(),
                                          contrastData: _cI != -1
                                              ? (_item[_cI].contrastsData ?? ContrastsData())
                                              : ContrastsData(),
                                          bloc: bloc,
                                          measurement: _mI != -1 ? (_item[_mI].measurementData ?? Data()) : Data(),
                                          speacialInstruction:
                                              _sI != -1 ? (_item[_sI].measurementData ?? Data()) : Data(),
                                          orderInfo: _oI != -1 ? (_item[_oI].orderInfo ?? SOrderInfo()) : SOrderInfo(),
                                          productId: _item[_pI].productData!.id ?? '',
                                          isAvailable: true,
                                          isOnProgress: false,
                                          onAccept: () {
                                            onAccept(index, _pI, _oI, false);
                                          },
                                          customerData: _cU != -1
                                              ? (CustomerDatumT.fromJson(_item[_cU].customerData!.first.toJson()))
                                              : CustomerDatumT(),
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      onlineTasks.isNotEmpty
                          ? ListView.separated(
                              itemCount: onlineTasks.where((e) {
                                var _inde = e.indexWhere((_item) => _item.orderInfo != null);
                                return _inde != -1 && e[_inde].orderInfo!.mastertailorStatus != null;
                              }).length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              addRepaintBoundaries: false,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => SizedBox(
                                height: 0.h,
                              ),
                              itemBuilder: (context, index) {
                                var _item = onlineTasks[index];
                                var _pI = _item.indexWhere((e) => e.productData != null);
                                var _mI = _item.indexWhere((e) =>
                                    e.measurementData != null &&
                                    e.measurementData!.mesurments != null &&
                                    e.measurementData!.mesurments!.isNotEmpty);
                                var _sI = _item.indexWhere((e) =>
                                    e.specialInstructionData != null &&
                                    e.specialInstructionData!.specialInstructions != null &&
                                    e.specialInstructionData!.specialInstructions!.isNotEmpty);
                                var _cI = _item.indexWhere((e) => e.contrastsData != null);
                                var _bI = _item.indexWhere((e) => (e.billingData?.length ?? 0) > 0);
                                var _oI = _item.indexWhere((e) => e.orderInfo != null);
                                var _cU = _item.indexWhere((e) => (e.customerData?.length ?? 0) > 0);
                                return _oI != -1 &&
                                        _pI != -1 &&
                                        _item.isNotEmpty &&
                                        _item[_pI].productData != null &&
                                        _item[_oI]
                                                .orderInfo!
                                                .mastertailorStatus
                                                ?.where((e) => e.productId == _item[_pI].productData!.id)
                                                .length ==
                                            0 &&
                                        _mI != -1
                                    ? HookBuilder(builder: (context) {
                                        final bloc = sl<StitchingBloc>();
                                        return StitchingItemWidget(
                                          index: index,
                                          obj: onlineTasks[index],
                                          item: _item[_pI].productData ?? ProductData(),
                                          billingData: _bI != -1
                                              ? (_item[_bI].billingData?.firstOrNull ?? SBillingData())
                                              : SBillingData(),
                                          contrastData: _cI != -1
                                              ? (_item[_cI].contrastsData ?? ContrastsData())
                                              : ContrastsData(),
                                          bloc: bloc,
                                          measurement: _mI != -1 ? (_item[_mI].measurementData ?? Data()) : Data(),
                                          speacialInstruction:
                                              _sI != -1 ? (_item[_sI].measurementData ?? Data()) : Data(),
                                          orderInfo: _oI != -1 ? (_item[_oI].orderInfo ?? SOrderInfo()) : SOrderInfo(),
                                          productId: _item[_pI].productData!.id ?? '',
                                          isAvailable: true,
                                          isOnProgress: false,
                                          onAccept: () {
                                            onAccept(index, _pI, _oI, true);
                                          },
                                          customerData: _cU != -1
                                              ? (CustomerDatumT.fromJson(_item[_cU].customerData!.first.toJson()))
                                              : CustomerDatumT(),
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      state is StitchingLoadingMoreState
                          ? ReusableCircularProgress.loadMoreIndicator()
                          : SizedBox.shrink(),
                      SizedBox(
                        height: 40.h,
                      ),
                      onlineTasks.isEmpty && oflineTasks.isEmpty
                          ? Center(
                              child: ReusableText(text: "No Task Available yet !"),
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
