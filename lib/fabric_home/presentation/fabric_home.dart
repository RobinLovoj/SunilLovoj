import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/fabric_home/presentation/fabric_home_product_card.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/home/event/home_page_event.dart';
import 'package:lovoj/home/state/home_page_state.dart';
import 'package:lovoj/home/widgets/home_page_slider.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

class FabricHomePage extends HookWidget {
  const FabricHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dashNumber = useTextEditingController();
    var _scrollController = useScrollController();
    var _searchList = useState<List<StoreModel>>([]);
    var _productList = useState<List<StoreModel>>([]);
    var _isLoadMore = useState<bool>(false);
    var _isFetching = useState<bool>(false);

    useEffect(() {
      bool isAdmin =
          context.read<GlobalDataCubit>().loginModel != null && context.read<GlobalDataCubit>().loginModel!.user != null
              ? context.read<GlobalDataCubit>().loginModel!.user?.role?.trim().toLowerCase() == 'admin'
              : context.read<GlobalDataCubit>().loginModel != null &&
                  context.read<GlobalDataCubit>().loginModel!.worker?.role?.trim().toLowerCase() == 'admin';

      BlocProvider.of<HomeBloc>(context).add(
        HomePageEvent(
          userId: context.read<GlobalDataCubit>().userId,
          isSearchEvent: false,
          storeType: 'Designer',
          pagination: false,
          page: 1,
          isAdmin: isAdmin,
          isPullToRefresh: true,
        ),
      );

      context.read<DrawerCubit>().isHome = true;

      final socket = LovojSocket();
      if (!socket.isConnected()) {
        socket.connect();
      }

      return () {
        if (socket.isConnected()) {
          socket.dispose();
        }
      };
    }, []);

    Future<void> refresh() async {
      if (_isFetching.value) return;
      _isFetching.value = true;
      dashNumber.clear();
      _productList.value.clear();
      _productList.notifyListeners();
      BlocProvider.of<HomeBloc>(context).add(
        HomePageEvent(
          userId: context.read<GlobalDataCubit>().userId,
          isSearchEvent: false,
          storeType: 'Designer',
          pagination: false,
          page: 1,
          isPullToRefresh: true,
        ),
      );
    }

    void _fetchMoreData() {
      if (_isFetching.value || _isLoadMore.value) return;
      _isFetching.value = true;
      _isLoadMore.value = true;

      bool isAdmin = context.read<GlobalDataCubit>().loginModel!.user != null
          ? context.read<GlobalDataCubit>().loginModel!.user?.role?.trim().toLowerCase() == 'admin'
          : context.read<GlobalDataCubit>().loginModel!.worker?.role?.trim().toLowerCase() == 'admin';

      BlocProvider.of<HomeBloc>(context).add(
        HomePageLoadMoreEvent(
          userId: context.read<GlobalDataCubit>().userId,
          storeType: 'Designer',
          page: context.read<HomeBloc>().currentPage + 1,
          isAdmin: isAdmin,
        ),
      );
    }

    return LiquidPullToRefresh(
      color: AppColor.pinkButton,
      onRefresh: () => refresh(),
      child: BlocConsumer<HomeBloc, HomePageDefaultState>(
        listener: (context, state) {
          if (state is HomePageSearchState && state.apiStatusEnum == ApiStatusEnum.success) {
            if (state.searchStores != null && state.searchStores!.isNotEmpty) {
              _searchList.value = state.searchStores ?? [];
              _searchList.notifyListeners();
            }
          } else if (state is HomePageState) {
            if (state.store != null) {
              _searchList.value.clear();
              _searchList.notifyListeners();
              if (!_isLoadMore.value) {
                _productList.value = state.store ?? [];
                _productList.notifyListeners();
                _isFetching.value = false;
                if (_productList.value.where((e) => (e.fabImages?.length ?? 0) > 0).length <= 1) {
                  if (context.read<HomeBloc>().totalCount != context.read<HomeBloc>().to &&
                      context.read<HomeBloc>().to < context.read<HomeBloc>().totalCount) {
                    _fetchMoreData();
                  }
                }
              } else {
                for (var item in state.store!) {
                  _productList.value.add(item);
                  _productList.notifyListeners();
                }
                _isLoadMore.value = false;
                _isFetching.value = false;
              }
            }

            _scrollController.addListener(() async {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if ((context.read<HomeBloc>().totalCount != context.read<HomeBloc>().to)) {
                  if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 &&
                      dashNumber.text.isEmpty &&
                      !_isFetching.value) {
                    if (context.read<HomeBloc>().totalCount != context.read<HomeBloc>().to &&
                        context.read<HomeBloc>().to < context.read<HomeBloc>().totalCount) {
                      _fetchMoreData();
                    }
                  }
                }
              });
            });
          }
        },
        builder: (context, state) {
          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: RangeMaintainingScrollPhysics(),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                ReusableText(
                                  text: getTranslated('hello', context),
                                  color: Color(0xff252836),
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: AppFont.poppins,
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                ReusableImage(
                                  assetsImageName: PngImages.heyHand,
                                  reusableImageType: ReusableImageType.Assets,
                                  height: 38.h,
                                  width: 38.w,
                                ),
                              ],
                            ),
                            BlocBuilder<AuthBlocBloc, AuthBlocState>(builder: (context, state) {
                              if (state is LoginState) {
                                context.read<GlobalDataCubit>().update(userId: state.user?.id);
                                return ReusableRichText(
                                  richData: [
                                    RichTextModel(
                                      text: '"',
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w700,
                                      textColor: AppColor.black,
                                    ),
                                    RichTextModel(
                                        text: '${state.loginModel?.user?.name}',
                                        textColor: AppColor.pinkText,
                                        fontSize: 22.sp,
                                        fontWeight: FontWeight.w700),
                                    RichTextModel(
                                        text: '"',
                                        textColor: AppColor.black,
                                        fontSize: 22.sp,
                                        fontWeight: FontWeight.w700)
                                  ],
                                );
                              }
                              return SizedBox();
                            })
                          ]),
                      Spacer(),
                      ReusableSvg(
                        imageName: SvgImages.notificationIcon,
                        onTap: () {},
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                      margin: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(21)),
                      child: ReusableSearchBox(
                        textController: dashNumber,
                        searchHint: "Search by Store name, number",
                        onSearchTap: (value) {
                          if (value.isEmpty) {
                            _searchList.value.clear();
                            _searchList.notifyListeners();
                          } else {
                            if (dashNumber.text.trim().isNotEmpty) {
                              RegExp regex = RegExp(r'^D\d+$');
                              if (regex.hasMatch(dashNumber.text.trim())) {
                                BlocProvider.of<HomeBloc>(context).add(
                                  HomePageSearchEvent(
                                    storeType: 'Designer',
                                    storeNumber: dashNumber.text.trim(),
                                  ),
                                );
                              } else {
                                BlocProvider.of<HomeBloc>(context).add(
                                  HomePageSearchEvent(
                                    storeType: 'Designer',
                                    name: dashNumber.text,
                                  ),
                                );
                              }
                            }
                          }
                        },
                        onSearchQuery: (value) {
                          if (value.isEmpty) {
                            _searchList.value.clear();
                            _searchList.notifyListeners();
                          } else {
                            if (dashNumber.text.trim().isNotEmpty) {
                              RegExp regex = RegExp(r'^D\d+$');
                              if (regex.hasMatch(dashNumber.text.trim())) {
                                BlocProvider.of<HomeBloc>(context).add(
                                  HomePageSearchEvent(
                                    storeType: 'Designer',
                                    storeNumber: dashNumber.text.trim(),
                                  ),
                                );
                              } else {
                                BlocProvider.of<HomeBloc>(context).add(
                                  HomePageSearchEvent(
                                    storeType: 'Designer',
                                    name: dashNumber.text,
                                  ),
                                );
                              }
                            }
                          }
                        },
                        isFilter: false,
                        // onFilterTap: () {
                        //   HomeFilterShowModalBottomSheet().openModalBottomSheet(context);
                        // },
                      )),
                  HomePageSlider(),
                  state is HomePageLoadingState
                      ? Center(
                          child: ReusableCircularProgress.circularProgressIndicator(),
                        )
                      : dashNumber.text.trim().isNotEmpty
                          ? Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      ReusableText(
                                        text: "Searched Store Results",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      ReusableText(
                                        text:
                                            '"${_searchList.value.where((e) => (e.fabImages?.length ?? 0) > 0).length}"',
                                        color: AppColor.pinkButton,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                ),
                                _searchList.value.isNotEmpty
                                    ? ListView.builder(
                                        itemCount:
                                            _searchList.value.where((e) => (e.fabImages?.length ?? 0) > 0).length,
                                        addAutomaticKeepAlives: false,
                                        addRepaintBoundaries: false,
                                        physics: NeverScrollableScrollPhysics(),
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          StoreModel item = _searchList.value
                                              .where((e) => (e.fabImages?.length ?? 0) > 0)
                                              .toList()[index];
                                          return Padding(
                                            padding: EdgeInsets.symmetric(vertical: 10.h),
                                            child: FabricHomePageProductCard(
                                              index: index,
                                              store: item,
                                            ),
                                          );
                                        },
                                      )
                                    : SizedBox.shrink()
                              ],
                            )
                          : SizedBox.shrink(),
                  _searchList.value.where((e) => (e.fabImages?.length ?? 0) > 0).length == 0 &&
                          dashNumber.text.trim().isEmpty
                      ? ListView.builder(
                          itemCount: _productList.value.where((e) => (e.fabImages?.length ?? 0) > 0).length,
                          addAutomaticKeepAlives: false,
                          addRepaintBoundaries: false,
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            StoreModel item =
                                _productList.value.where((e) => (e.fabImages?.length ?? 0) > 0).toList()[index];
                            return FabricHomePageProductCard(
                              index: index,
                              store: item,
                            );
                          },
                        )
                      : SizedBox.shrink(),
                  _isLoadMore.value
                      ? Container(
                          child: Center(
                            child: ReusableCircularProgress.loadMoreIndicator(),
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: ScreenUtil().setHeight(40),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
