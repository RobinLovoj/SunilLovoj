import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/coupons_and_tax/model/tax_coupons_request_model.dart';
import 'package:lovoj/coupons_and_tax/model/tax_response_model.dart';
import 'package:lovoj/coupons_and_tax/repo/tax_coupon_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

part 'tax_coupons_event.dart';
part 'tax_coupons_state.dart';

class TaxCouponsBloc extends Bloc<TaxCouponEvent, TaxCouponsState> {
  final TaxCouponRepo taxCouponRepo;
  TaxCouponsBloc({required this.taxCouponRepo}) : super(TaxCouponsState()) {
    on<GetTaxEvent>(_getTax);
    on<AddTaxEvent>(_addTaxData);
  }

  FutureOr<void> _getTax(
      GetTaxEvent event, Emitter<TaxCouponsState> emit) async {
    emit(TaxCouponLoadingState());
    final result = await taxCouponRepo.getTaxDetails();
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(TaxCouponsState());
      },
      success: (data) {
        emit.isDone;
        emit(TaxState(taxResponseModel: data));
      },
    );
  }

  FutureOr<void> _addTaxData(
      AddTaxEvent event, Emitter<TaxCouponsState> emit) async {
    emit(TaxCouponLoadingState());
    final result = await taxCouponRepo.addTax(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
                message: NetworkExceptions.getErrorMessage(error),
                isDefault: false,
                isError: true)
            .showSnackMessage();
        emit(TaxCouponsState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(message: data.message!, isDefault: false)
            .showSnackMessage();
        emit(TaxCouponsState());
      },
    );
  }
}
