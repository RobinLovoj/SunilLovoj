import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/home/model/home_page_model.dart';
import 'package:lovoj/home/repo/home_repo.dart';
import 'package:lovoj/home/state/home_page_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class HomeBloc extends Bloc<HomeEvent, HomePageDefaultState> {
  bool isLoading = false;
  int currentPage = 1;
  HomeRepo _homeRepo;
  int totalCount = -1;
  int to = 0;
  List<StoreModel>? stores = [];
  List<StoreModel>? searchStores = [];
  bool isRated = false;

  HomePageModel? homePageModel = HomePageModel();

  HomeBloc({required HomeRepo homeRepo})
      : _homeRepo = homeRepo,
        super(HomeInitialState()) {
    on<HomePageEvent>(_homePage);
    on<HomePageLikeDislikeEvent>(_homePageLikeDislike);
    on<HomePageRatingEvent>(_homeRating);
    on<HomeLoadingEvent>(_homeLoading);
    on<HomeBannerGetEvent>(_getbanners);
    on<HomePageSearchEvent>(_searchStore);
    on<HomePageLoadMoreEvent>(_loadMore);
  }
  FutureOr<void> _homePage(HomePageEvent event, Emitter<HomePageDefaultState> emit) async {
    emit(HomePageLoadingState());
    stores?.clear();

    final homePageData = await _homeRepo.homePage(
      page: event.page ?? 0,
      storeType: event.storeType ?? '',
      isAdmin: event.isAdmin,
    );
    homePageData?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(HomePageState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        emit.isDone;
        totalCount = data!.totalCount!;
        to = data.showingResults!.to!;
        currentPage = data.page!;
        stores = data.stores;

        emit(HomePageState().copyWith(
            apiStatusEnum: ApiStatusEnum.success,
            stateTotalCount: data.totalCount,
            ratingList: [],
            store: stores,
            currentPage: currentPage,
            isLoading: false,
            to: data.showingResults?.to,
            homePageModel: homePageModel));
      },
    );
  }

  FutureOr<void> _homePageLikeDislike(HomePageLikeDislikeEvent event, Emitter<HomePageDefaultState> emit) async {
    final homeLike = await _homeRepo.likeDislike(
        homePageLikeDislikeEvent: event.copyWith(
      context: event.context,
      id: event.id,
      isLike: event.isLike,
      token: event.token,
    ));
    homeLike?.whenOrNull(
      failure: (error) {
        print("Failed Liking Store");
      },
      success: (data) {
        print("Liked Store");
      },
    );
  }

  FutureOr<void> _homeRating(HomePageRatingEvent event, Emitter<HomePageDefaultState> emit) async {
    final homeRating = await _homeRepo.homePageRating(
        homePageRatingEvent:
            event.copyWith(comment: event.comment, context: event.context, id: event.id, isForUpdate: event.isForUpdate, rating: event.rating, token: event.token));

    homeRating?.whenOrNull(
      failure: (error) {
        isRated = false;
      },
      success: (data) {
        isRated = true;
      },
    );
  }

  FutureOr<void> _homeLoading(HomeLoadingEvent event, Emitter<HomePageDefaultState> emit) {
    stores?.clear();
    emit(HomeLoadingState());
  }

  FutureOr<void> _getbanners(HomeBannerGetEvent event, Emitter<HomePageDefaultState> emit) async {
    emit(HomeBannerLoadingState());
    final homeBanner = await _homeRepo.homeBanner(isAdmin: event.isAdmin);
    homeBanner?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        print(NetworkExceptions.getErrorMessage(error));
        emit(
          HomeBannerState(
            apiStatusEnum: ApiStatusEnum.error,
          ),
        );
      },
      success: (data) {
        emit.isDone;
        emit(
          HomeBannerState(
            apiStatusEnum: ApiStatusEnum.success,
            homePageDiscountBannerModel: data,
          ),
        );
      },
    );
  }

  FutureOr<void> _searchStore(HomePageSearchEvent event, Emitter<HomePageDefaultState> emit) async {
    emit(HomePageLoadingState());
    final searchData = await _homeRepo.homeSearch(homeSearchEvent: event);
    searchData?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(HomePageSearchState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        emit.isDone;

        if (data != null && data.stores != null) {
          emit(HomePageSearchState(
            apiStatusEnum: ApiStatusEnum.success,
            homePageModel: data,
            searchStores: data.stores,
          ));
        } else {
          emit(HomePageSearchState(
            apiStatusEnum: ApiStatusEnum.success,
            homePageModel: data,
            searchStores: [],
          ));
        }
      },
    );
  }

  FutureOr<void> _loadMore(HomePageLoadMoreEvent event, Emitter<HomePageDefaultState> emit) async {
    emit(HomeLoadingState());

    final result = await _homeRepo.homePage(page: event.page ?? 0, storeType: event.storeType ?? '', isAdmin: event.isAdmin);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(HomePageState(apiStatusEnum: ApiStatusEnum.error));
      },
      success: (data) {
        if (data != null && data.stores != null && data.stores!.isNotEmpty) {
          emit.isDone;
          totalCount = data.totalCount!;
          to = data.showingResults!.to!;
          currentPage = data.page!;
          stores = data.stores;

          emit(HomePageState().copyWith(
            apiStatusEnum: ApiStatusEnum.success,
            stateTotalCount: data.totalCount,
            ratingList: [],
            store: stores,
            currentPage: currentPage,
            isLoading: false,
            to: data.showingResults?.to,
            homePageModel: homePageModel,
          ));
        } else {
          emit.isDone;
          emit(HomePageState().copyWith(
            apiStatusEnum: ApiStatusEnum.success,
            stateTotalCount: totalCount,
            ratingList: [],
            store: [],
            currentPage: currentPage,
            isLoading: false,
            to: to,
            homePageModel: homePageModel,
          ));
        }
      },
    );
  }
}
