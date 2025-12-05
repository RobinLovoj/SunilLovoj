import 'package:equatable/equatable.dart';
import 'package:lovoj/app/csc_list/model/csc_model.dart';
import 'package:lovoj/app/csc_list/model/geo_code_reverse_model.dart';

class CscState extends Equatable {
  const CscState();

  @override
  List<Object> get props => [];
}

class CscLoadingState extends CscState {}

class CscListState extends CscState {
  final List<CscModel> cscModel;
  CscListState({required this.cscModel});
}

class FullAddressState extends CscState {
  final GeoCodeReverseModel addressModel;
  FullAddressState({required this.addressModel});
}
