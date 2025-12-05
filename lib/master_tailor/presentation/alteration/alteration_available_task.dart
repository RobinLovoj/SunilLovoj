import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_bloc.dart';
import 'package:lovoj/master_tailor/bloc/master_tailor_state.dart';
import 'package:lovoj/master_tailor/model/master_tailor_alteration_response_model.dart';
import 'package:lovoj/master_tailor/presentation/alteration/alteration_card.dart';

class AlterationAvailableTasks extends HookWidget {
  AlterationAvailableTasks({
    required this.controller,
    required this.offlineNotAssignedProductData,
    required this.onAccept,
    required this.onRefresh,
  });

  final ScrollController controller;
  final List<List<OfflineNotAssignedProductDatum>> offlineNotAssignedProductData;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onAccept;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MasterTailorBloc, MasterTailorState>(
      listener: (context, state) {},
      builder: (context, state) {
        final availableEntries = offlineNotAssignedProductData.asMap().entries.where((entry) {
          final data = entry.value;
          final orderInfoIndex = data.indexWhere((item) => item.orderInfo != null);
          if (orderInfoIndex == -1) {
            return false;
          }
          return data[orderInfoIndex].orderInfo!.mastertailorStatus != null;
        }).toList();

        return LiquidPullToRefresh(
          onRefresh: onRefresh,
          color: AppColor.pinkButton,
          child: CustomScrollView(
            controller: controller,
            physics: const RangeMaintainingScrollPhysics(),
            slivers: [
              if (state is MasterTailorLoadingState)
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Padding(
                      padding: EdgeInsets.only(bottom: index == 4 ? 0 : 20.h),
                      child: const MasterCardSkeltonLoading(),
                    ),
                    childCount: 5,
                  ),
                )
              else if (availableEntries.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: ReusableText(text: "No Task Available yet !"),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final entry = availableEntries[index];
                      final originalIndex = entry.key;
                      final _item = entry.value;
                      final _pI = _item.indexWhere((e) => e.altreationProductData != null);
                      final _mI = _item.indexWhere((e) =>
                          e.altreationMeasurementData != null &&
                          e.altreationMeasurementData!.mesurments != null &&
                          e.altreationMeasurementData!.mesurments!.isNotEmpty);
                      final _sI = _item.indexWhere((e) =>
                          e.altreationSpecialInstructionData != null &&
                          e.altreationSpecialInstructionData!.specialInstructions != null &&
                          e.altreationSpecialInstructionData!.specialInstructions!.isNotEmpty);
                      final _bI = _item.indexWhere((e) => (e.billingData?.length ?? 0) > 0);
                      final _oI = _item.indexWhere((e) => e.orderInfo != null);
                      final _cU = _item.indexWhere((e) => (e.customerData?.length ?? 0) > 0);
                      if (_pI == -1 || _item.isEmpty || _item[_pI].altreationProductData == null) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: EdgeInsets.only(bottom: index == availableEntries.length - 1 ? 0 : 20.h),
                        child: HookBuilder(builder: (context) {
                          final bloc = useMemoized(() => sl<MasterTailorBloc>());
                          return AlterationCard(
                            obj: offlineNotAssignedProductData[originalIndex],
                            item: _item[_pI].altreationProductData ?? AltreationProductData(),
                            billingData: _bI != -1 ? (_item[_bI].billingData?.firstOrNull ?? BillingData()) : BillingData(),
                            bloc: bloc,
                            measurement: _mI != -1
                                ? (_item[_mI].altreationMeasurementData ?? AltreationMeasurementData())
                                : AltreationMeasurementData(),
                            speacialInstruction: _sI != -1
                                ? (_item[_sI].altreationSpecialInstructionData ?? AltreationSpecialInstructionData())
                                : AltreationSpecialInstructionData(),
                            orderInfo: _oI != -1 ? (_item[_oI].orderInfo ?? OrderInfo()) : OrderInfo(),
                            productId: _item[_pI].altreationProductData!.id ?? '',
                            isAvailable: true,
                            isOnProgress: false,
                            onAccept: () {
                              onAccept(originalIndex, _pI, _oI, false);
                            },
                            customerData: _cU != -1
                                ? (CustomerDatum.fromJson(_item[_cU].customerData!.first.toJson()))
                                : CustomerDatum(),
                          );
                        }),
                      );
                    },
                    childCount: availableEntries.length,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
