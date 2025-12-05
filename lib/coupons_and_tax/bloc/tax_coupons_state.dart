part of 'tax_coupons_bloc.dart';

class TaxCouponsState extends Equatable {
  const TaxCouponsState();

  @override
  List<Object> get props => [];
}

class TaxCouponLoadingState extends TaxCouponsState {}

class TaxState extends TaxCouponsState {
  final TaxResponseModel taxResponseModel;
  TaxState({required this.taxResponseModel});
}

class AddTaxState extends TaxCouponsState {
  final TaxResponseModel taxResponseModel;
  AddTaxState({required this.taxResponseModel});
}
