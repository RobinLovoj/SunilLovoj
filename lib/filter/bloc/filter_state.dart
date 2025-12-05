// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class FilterState extends Equatable {
  final GetFabricModel? filterModel;
  final ApiStatusEnum? apiStatusEnum;

  const FilterState({
    this.filterModel,
    this.apiStatusEnum,
  });
  @override
  List<Object> get props => [filterModel ?? GetFabricModel()];

  FilterState copyWith({
    GetFabricModel? filterModel,
  }) {
    return FilterState(
      filterModel: filterModel ?? this.filterModel,
    );
  }
}
