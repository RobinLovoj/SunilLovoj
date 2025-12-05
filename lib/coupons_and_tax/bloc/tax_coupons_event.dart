part of 'tax_coupons_bloc.dart';

sealed class TaxCouponEvent extends Equatable {
  const TaxCouponEvent();

  @override
  List<Object> get props => [];
}

class GetTaxEvent extends TaxCouponEvent {}

class AddTaxEvent extends TaxCouponEvent {
  final TaxRequestModel taxRequestModel;

  AddTaxEvent({
    required this.taxRequestModel,
  });
}
