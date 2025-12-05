import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:lovoj/find_fabric/event/find_fabric_event.dart';
import 'package:lovoj/find_fabric/event/find_fabric_search_like.dart';
import 'package:lovoj/find_fabric/event/find_fabric_search_product_event.dart';
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/find_fabric/repo/find_fabric_repo.dart';
import 'package:lovoj/find_fabric/state/find_fabric_search_product_state.dart';
import 'package:lovoj/find_fabric/state/find_fabric_state.dart';

import '../../root/api_status_enum/api_status_enum.dart';

class FindFabricBloc extends Bloc<FindFabricEvent, FindFabricHomeState> {
  FindFabricRepo _findFabricHomeRepo;
  FindFabricSearchProductModel? findFabricFilterData;

  FindFabricBloc({required FindFabricRepo findFabricHomeRepo})
      : _findFabricHomeRepo = findFabricHomeRepo,
        super(FindFabricHomeState()) {
    on<FindFabricHomeEvent>(_findFabricHomePage);
    on<FindFabricSearchLikeEvent>(_findFabricSearchLike);
    on<FindFabricSearchProductEvent>(_findFabricSearchProductEvent);
    on<FindFabricSeatchORFilterEvent>(_searchORfilter);
    on<FindFabricStoreDetailsevent>(_storeDetails);
  }

  FutureOr<void> _findFabricHomePage(FindFabricHomeEvent event, Emitter<FindFabricHomeState> emit) async {
    emit(FindFabricHomeState(apiStatusEnum: ApiStatusEnum.loading));
    final homePageData = await _findFabricHomeRepo.findFabricHomePage(event.filterQuery);

    homePageData?.whenOrNull(
      failure: (error) => emit(FindFabricHomeState(apiStatusEnum: ApiStatusEnum.error)),
      success: (data) => emit(FindFabricHomeState(apiStatusEnum: ApiStatusEnum.success, findHomePageModel: data)),
    );
  }

  FutureOr<void> _findFabricSearchProductEvent(
      FindFabricSearchProductEvent event, Emitter<FindFabricHomeState> emit) async {
    emit(FindFabricSearchProductState(apiStatusEnum: ApiStatusEnum.loading));

    final findFabricSearchData = await _findFabricHomeRepo.searchProduct(dashNumber: event.dashNumber);

    findFabricSearchData?.whenOrNull(
      failure: (error) {
        emit(FindFabricSearchProductState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        findFabricFilterData = data;
        emit(FindFabricSearchProductState(
          apiStatusEnum: ApiStatusEnum.success,
          findFabricSearchProductModel: data,
        ));
      },
    );
  }

  FutureOr<void> _findFabricSearchLike(FindFabricSearchLikeEvent event, Emitter<FindFabricHomeState> emit) {
    log('like call ${event.isLike}');
    emit(FindFabricSearchProductState(
      apiStatusEnum: ApiStatusEnum.success,
      isLike: event.isLike,
      findFabricSearchProductModel: findFabricFilterData,
    ));
  }

  FutureOr<void> _storeDetails(FindFabricStoreDetailsevent event, Emitter<FindFabricHomeState> emit) async {
    emit(FindFabricLoadingState());

    final findFabricSearchData = await _findFabricHomeRepo.getStoreDetails(event.storeNumber);

    findFabricSearchData.whenOrNull(
      failure: (error) {
        emit.isDone;
        emit(FindFabricSearchProductState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        emit.isDone;
        emit(FindFabricStoreDetailState(store: data));
      },
    );
  }

  FutureOr<void> _searchORfilter(FindFabricSeatchORFilterEvent event, Emitter<FindFabricHomeState> emit) async {
    if (event.page == 0) {
      emit(FindFabricSearchProductState(apiStatusEnum: ApiStatusEnum.loading));
    } else {
      emit(FindFabricSearchProductState(apiStatusEnum: ApiStatusEnum.paginationLoading));
    }

    final findFabricSearchData = await _findFabricHomeRepo.searchORfilter(
        dashNumber: event.dashNumber, filterItem: event.filterItem, page: event.page);

    findFabricSearchData?.whenOrNull(
      failure: (error) {
        emit(FindFabricSearchProductState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        findFabricFilterData = data;
        emit(FindFabricSearchProductState(
          apiStatusEnum: ApiStatusEnum.success,
          findFabricSearchProductModel: data,
        ));
      },
    );
  }
}
