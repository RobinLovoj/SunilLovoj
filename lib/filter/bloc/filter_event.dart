// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

import 'package:lovoj/find_fabric/model/find_fabric_model.dart';

abstract class FilterEvent extends Equatable {
  const FilterEvent();

  @override
  List<Object> get props => [];
}

class FilterProductEvent extends FilterEvent implements Equatable {
  const FilterProductEvent({
    this.filterList,
    this.selectedItem,
  });

  final List<FindFabricFilterListModel?>? filterList;
  final List<String?>? selectedItem;

  @override
  List<Object> get props => [selectedItem ?? [], filterList ?? []];

  FilterProductEvent copyWith({
    List<FindFabricFilterListModel>? filterList,
    List<String?>? selectedItem,
  }) {
    return FilterProductEvent(
      filterList: filterList ?? this.filterList,
      selectedItem: selectedItem ?? this.selectedItem,
    );
  }
}

class FilterSearchEvent extends FilterEvent implements Equatable {
  final String? search;
  final int? page;
  final String? token;
  const FilterSearchEvent({
    this.search,
    this.page,
    this.token,
  });

  @override
  List<Object> get props => [search ?? '', page ?? 0];

  FilterSearchEvent copyWith({
    String? search,
    int? page,
    String? token,
  }) {
    return FilterSearchEvent(
      search: search ?? this.search,
      page: page ?? this.page,
      token: token ?? this.token,
    );
  }
}
