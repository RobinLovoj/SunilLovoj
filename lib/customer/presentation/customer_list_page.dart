import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/customer/bloc/customer_bloc.dart';
import 'package:lovoj/customer/bloc/customer_event.dart';
import 'package:lovoj/customer/bloc/customer_state.dart';
import 'package:lovoj/customer/model/customer_list_model.dart';
import 'package:lovoj/customer/presentation/customer_coupon_mail.dart';
import 'package:lovoj/customer/presentation/customer_mail_body.dart';
import 'package:lovoj/customer/widgets/customer_card.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';

class CustomerListPage extends HookWidget {
  CustomerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _isSelectAll = useState<bool>(false);
    var _page = useState<int>(1);
    var _isCustomerSearch = useState<bool>(false);
    var _customers = useState<List<Customer>>([]);
    var _filterCustomers = useState<List<Customer>>([]);
    var _scrollController = useScrollController();
    var _totalcount = useState<int>(0);
    var _showingto = useState<int>(0);
    var _isLoadMore = useState<bool>(false);
    var _isFetching = useState<bool>(false);
    var currentPageLimit = useState<int>(0);

    void _fetchMoreData() {
      if (_isFetching.value || _isLoadMore.value) return;
      _isFetching.value = true;
      _isLoadMore.value = true;
      BlocProvider.of<CustomerBloc>(context).add(CustomerListEvent(
          page: _page.value + 1, storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!));
    }

    useEffect(() {
      Future.microtask(() {
        currentPageLimit.value = (MediaQuery.of(context).size.height ~/ (70.h + 10.h));
        BlocProvider.of<CustomerBloc>(context).add(
            CustomerListEvent(page: _page.value, storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!));
        _scrollController.addListener(() async {
          if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 &&
              !_isCustomerSearch.value &&
              !_isFetching.value) {
            if (_totalcount.value != _showingto.value && _totalcount.value > _showingto.value) {
              _fetchMoreData();
            }
          }
        });
      });
      return () {};
    }, []);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Customers',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<CustomerBloc, CustomerState>(
          listener: (context, state) {
            if (state is CustomerGetState && state.list.customers != null) {
              _totalcount.value = state.list.totalCount ?? 0;
              _totalcount.notifyListeners();
              _page.value = state.list.page ?? 1;
              _page.notifyListeners();
              _showingto.value = state.list.showingResults?.to ?? 0;
              _showingto.notifyListeners();
              if (_isLoadMore.value) {
                _customers.value.addAll(state.list.customers ?? []);
                List<Customer> _temp = _customers.value
                    .where((e) => e.storeId == context.read<GlobalDataCubit>().loginModel!.user!.storeId.toString())
                    .toList();
                _customers.value = _temp;
                _customers.notifyListeners();
                _isLoadMore.value = false;
                _isLoadMore.notifyListeners();
                _isFetching.value = false;
                _isFetching.notifyListeners();
              } else {
                _customers.value = state.list.customers ?? [];
                List<Customer> _temp = _customers.value
                    .where((e) => e.storeId == context.read<GlobalDataCubit>().loginModel!.user!.storeId.toString())
                    .toList();
                _customers.value = _temp;
                _customers.notifyListeners();
                _isLoadMore.value = false;
                _isLoadMore.notifyListeners();
                _isFetching.value = false;
                _isFetching.notifyListeners();
                if (_customers.value.length < currentPageLimit.value) {
                  debugPrint("Customer Length ${_customers.value.length} ${_page.value}");
                  _fetchMoreData();
                }
              }
            }
            if (state is CustomerEditState &&
                state.customer != null &&
                state.customer!.customer != null &&
                state.customer!.customer!.isNotEmpty) {
              _filterCustomers.value.clear();
              for (var item in state.customer!.customer!) {
                _filterCustomers.value.add(Customer.fromJson(item.toJson()));
                _filterCustomers.notifyListeners();
              }
            }
          },
          builder: (context, state) {
            return Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableSearchBox(
                    searchHint: 'Search Customer (Email/Number)',
                    onSearchTap: (query) {
                      if (query.isEmpty) {
                        _isCustomerSearch.value = false;
                        _filterCustomers.value.clear();
                        _filterCustomers.notifyListeners();
                      } else {
                        _isCustomerSearch.value = true;
                        BlocProvider.of<CustomerBloc>(context).add(
                          CustomerSearchEvent(
                            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId.toString(),
                            context: context,
                            query: query,
                          ),
                        );
                      }
                    },
                    onSearchQuery: (value) {
                      if (value.isEmpty) {
                        _isCustomerSearch.value = false;
                        _filterCustomers.value.clear();
                        _filterCustomers.notifyListeners();
                      } else {
                        _isCustomerSearch.value = true;
                        BlocProvider.of<CustomerBloc>(context).add(
                          CustomerSearchEvent(
                            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId.toString(),
                            context: context,
                            query: value,
                          ),
                        );
                      }
                    },
                    isFilter: true,
                    onFilterTap: () {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableButton(
                        hight: 47.h,
                        width: 124.w,
                        isBoxDecoration: false,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            useSafeArea: true,
                            useRootNavigator: true,
                            backgroundColor: Colors.white,
                            enableDrag: true,
                            showDragHandle: true,
                            barrierColor: Colors.black.withAlpha(80),
                            isDismissible: true,
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.w),
                              topRight: Radius.circular(16.w),
                              bottomLeft: Radius.zero,
                              bottomRight: Radius.zero,
                            )),
                            builder: (context) {
                              return Container(
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16.w),
                                      topRight: Radius.circular(16.w),
                                      bottomLeft: Radius.zero,
                                      bottomRight: Radius.zero,
                                    )),
                                height: 340.h,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24.w,
                                  vertical: 16.h,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    SizedBox(
                                      height: 30.h,
                                    ),
                                    ReusableButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CustomerMailBody(mailType: CustomerMailType.birthday),
                                            ));
                                      },
                                      text: 'Birthday Wishes',
                                      isBoxDecoration: true,
                                      boxShadowColor: AppColor.pinkButton.withAlpha(20),
                                      borderSideColor: AppColor.pinkButton,
                                      buttonBackgroundColor: Colors.white,
                                      borderRadius: 14.w,
                                      textColor: AppColor.pinkButton,
                                      fontFamily: AppFont.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(
                                      height: 30.h,
                                    ),
                                    ReusableButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CustomerMailBody(mailType: CustomerMailType.festival),
                                            ));
                                      },
                                      text: 'Festival Wishes',
                                      isBoxDecoration: true,
                                      boxShadowColor: AppColor.pinkButton.withAlpha(20),
                                      borderSideColor: AppColor.pinkButton,
                                      buttonBackgroundColor: Colors.white,
                                      borderRadius: 14.r,
                                      textColor: AppColor.pinkButton,
                                      fontFamily: AppFont.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(
                                      height: 30.h,
                                    ),
                                    ReusableButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => CustomerCoupnsMailPage(),
                                            ));
                                      },
                                      text: 'Coupon Code',
                                      isBoxDecoration: true,
                                      boxShadowColor: AppColor.pinkButton.withAlpha(20),
                                      borderSideColor: AppColor.pinkButton,
                                      buttonBackgroundColor: Colors.white,
                                      borderRadius: 14.r,
                                      textColor: AppColor.pinkButton,
                                      fontFamily: AppFont.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(
                                      height: 40.h,
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        text: "SEND EMAIL",
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      ReusableButton(
                        hight: 43.h,
                        width: 194.w,
                        loadingColorLeftDot: AppColor.white,
                        loadingColorRightDot: AppColor.white,
                        isBoxDecoration: false,
                        onPressed: () async {
                          GoRouter.of(context).push(AppRouteName.customerAddpage);
                        },
                        prefixIcon: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                        text: " ADD Customer",
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  _customers.value.isNotEmpty && _customers.value.length >= 2
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  _isSelectAll.value = !_isSelectAll.value;
                                  _isSelectAll.notifyListeners();
                                },
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      SizedBox(
                                        width: 14.w,
                                        height: 14.h,
                                        child: Transform.scale(
                                          scale: 0.8,
                                          child: Checkbox(
                                            value: _isSelectAll.value,
                                            activeColor: AppColor.pinkButton,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(6.w),
                                            ),
                                            side: BorderSide(
                                              width: 0.7.w,
                                              color: AppColor.pinkButton,
                                            ),
                                            onChanged: (value) {
                                              _isSelectAll.value = !_isSelectAll.value;
                                              _isSelectAll.notifyListeners();
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 15.w,
                                      ),
                                      ReusableText(
                                        text: "Select All",
                                        fontSize: 16.sp,
                                        color: AppColor.black,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w400,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: 10.h,
                  ),
                  state is CustomerLoadingState
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.h),
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return CustomerListSkeleton();
                            },
                            separatorBuilder: (context, index) => SizedBox(
                              height: 20.h,
                            ),
                            itemCount: 4,
                          ),
                        )
                      : _customers.value.isEmpty
                          ? Center(
                              child: ReusableEmptyBox(
                                productTitle: "To add New Customer click on Add Customer Button Above.",
                                productname: "Hmm, it doesn't seem like you have added any Customer",
                              ),
                            )
                          : Expanded(
                              flex: 6,
                              child: SingleChildScrollView(
                                controller: _scrollController,
                                physics: RangeMaintainingScrollPhysics(),
                                child: Column(
                                  children: [
                                    _customers.value.isNotEmpty && _filterCustomers.value.isEmpty
                                        ? ListView.separated(
                                            padding: EdgeInsets.zero,
                                            separatorBuilder: (context, index) => SizedBox(
                                              height: 10.h,
                                            ),
                                            itemCount: _customers.value
                                                .where((e) => e.customerName != null && e.customerName!.isNotEmpty)
                                                .length,
                                            addAutomaticKeepAlives: false,
                                            addRepaintBoundaries: false,
                                            physics: NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              var item = _customers.value
                                                  .where((e) => e.customerName != null && e.customerName!.isNotEmpty)
                                                  .toList()[index];
                                              return CustomerCard(
                                                index: index,
                                                customer: item,
                                                allSelected: _isSelectAll.value,
                                              );
                                            },
                                          )
                                        : _filterCustomers.value.isNotEmpty
                                            ? ListView.separated(
                                                padding: EdgeInsets.zero,
                                                separatorBuilder: (context, index) => SizedBox(
                                                  height: 10.h,
                                                ),
                                                itemCount: _filterCustomers.value
                                                    .where((e) => e.customerName != null && e.customerName!.isNotEmpty)
                                                    .length,
                                                addAutomaticKeepAlives: false,
                                                addRepaintBoundaries: false,
                                                physics: NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemBuilder: (context, index) {
                                                  var item = _filterCustomers.value
                                                      .where(
                                                          (e) => e.customerName != null && e.customerName!.isNotEmpty)
                                                      .toList()[index];
                                                  debugPrint("Customer ID ${item.id}");
                                                  return CustomerCard(
                                                    index: index,
                                                    customer: item,
                                                    allSelected: _isSelectAll.value,
                                                  );
                                                },
                                              )
                                            : SizedBox.shrink(),
                                    state is CustomerLoadingMoreState
                                        ? Column(
                                            children: [
                                              SizedBox(
                                                height: 20.h,
                                              ),
                                              Center(
                                                child: ReusableCircularProgress.loadMoreIndicator(),
                                              )
                                            ],
                                          )
                                        : SizedBox.shrink(),
                                    SizedBox(
                                      height: 40.h,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
