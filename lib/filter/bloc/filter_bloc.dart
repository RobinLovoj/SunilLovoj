import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/filter/bloc/filter_event.dart';
import 'package:lovoj/filter/bloc/filter_state.dart';
import 'package:lovoj/filter/repo/filter_repo.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final List<String?>? selectedItem;
  FilterRepo filter;
  FilterBloc({required this.filter, this.selectedItem}) : super(FilterState()) {
    on<FilterEvent>(_filter);
    on<FilterSearchEvent>(_searchFilter);
  }

  FutureOr<void> _filter(FilterEvent event, Emitter<FilterState> emit) async {
    emit(FilterState(apiStatusEnum: ApiStatusEnum.loading));
    final data = await filter.filter();
    data?.whenOrNull(
      failure: (error) =>
          emit(FilterState(apiStatusEnum: ApiStatusEnum.success)),
      success: (data) => emit(
          FilterState(filterModel: data, apiStatusEnum: ApiStatusEnum.success)),
    );
  }

  FutureOr<void> _searchFilter(
      FilterSearchEvent event, Emitter<FilterState> emit) async {
    await filter.searchFilter(
        filterSearchEvent: event.copyWith(
            page: event.page, search: event.search, token: event.token));
  }
}
