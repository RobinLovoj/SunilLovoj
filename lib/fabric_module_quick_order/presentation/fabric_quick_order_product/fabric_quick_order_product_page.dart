// ignore_for_file: must_be_immutable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_product/fabric_product_style.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';

class FabricQuickOrderProductPage extends HookWidget {
  FabricQuickOrderProductPage();

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();
    var _filterList = useState<List<SearchItem>>([]);
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableText(
          text: 'Product',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ),
      ),
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {
          if (state is QuickOrderProductSearchState && state.products.data != null) {
            _filterList.value.clear();
            for (var e in state.products.data!) {
              for (var item in e.gender!.categories!) {
                _filterList.value.add(
                  SearchItem(
                      subId: item.id,
                      id: e.id,
                      itemImage:
                          'https://s3-alpha-sig.figma.com/img/524a/a889/a320091fa28102f3da702a5a3a7e064b?Expires=1699833600&Signature=n0B9rC4z5k6Uo97t5yQof4tZGd4YqarZEQYPF4JtptH6ivRb~qHJ9Kq5ksxqPw6ONd6ZksWPftOcmZe4OywCRlCgKYHXI1vkhdLVG5QH4HQG0IcIvxhmaEIborGJZR8OlQk65v5u-WMEEAO7TUhKYw26ad~6kUfsYyZt~Hl5HmodCD4KsbJ0QXN~IYOShirhC-Kxe5kQo0kpyssvSXP8YneHTlxT4ZtFRIhnA4n2fevJoM3H9UkX6CVmQBSQQ2BHvONZI1eXJFjYTA2bZ9vhC~-Rq7uHD4nqwLNprDKRgPFHuW-8mvrpv0Jxo1iCDRiC6bbCNRB74JP956OY8vmLMg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
                      itemName: item.name!),
                );
                _filterList.notifyListeners();
              }
            }
          } else {
            _filterList.value.clear();
            _filterList.notifyListeners();
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                top: 20.h,
                left: 24.w,
                right: 24.w,
              ),
              child: Column(
                children: [
                  ValueListenableBuilder(
                    valueListenable: _filterList,
                    builder: (context, pSearch, child) => Expanded(
                      flex: 9,
                      child: SingleChildScrollView(
                        physics: BouncingScrollPhysics(),
                        child: Container(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                alignment: Alignment.center,
                                height: 58.h,
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(16.w),
                                  ),
                                  border: Border.all(
                                    width: 1.w,
                                    color: Color(0xffE8E6EA),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    ReusableText(
                                      text: " Order Number",
                                      fontWeight: FontWeight.w700,
                                    ),
                                    ReusableText(
                                      text: "|",
                                      fontSize: 25.sp,
                                    ),
                                    ReusableText(
                                      text: "32452 ",
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 16.h,
                              ),
                              ReusableSearchBox(
                                // isScaner: true,
                                isCamera: true,
                                onCameraTap: () {},
                                textController: _productName,
                                searchHint: "Search Product Name",
                                onSearchTap: (query) {
                                  if (query.isNotEmpty) {
                                    BlocProvider.of<QuickOrderBloc>(context).add(
                                      QuickOrderProductSearchEvent(
                                          storeid: context.read<GlobalDataCubit>().loginModel!.user!.storeId,
                                          query: query),
                                    );
                                  } else {
                                    _filterList.value.clear();
                                    _filterList.notifyListeners();
                                  }
                                },
                                onSearchQuery: (value) {
                                  if (value.isNotEmpty) {
                                    BlocProvider.of<QuickOrderBloc>(context).add(
                                      QuickOrderProductSearchEvent(
                                          storeid: context.read<GlobalDataCubit>().loginModel!.user!.storeId,
                                          query: value),
                                    );
                                  } else {
                                    _filterList.value.clear();
                                    _filterList.notifyListeners();
                                  }
                                },
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              pSearch.isEmpty &&
                                          (state is QuickOrderLoadingState == false) &&
                                          (state is QuickOrderProductSearchState == false) ||
                                      _productName.text.isEmpty
                                  ? ValueListenableBuilder(
                                      valueListenable: QuickOrderFormState().quickOrderProducts,
                                      builder: (context, _pValue, child) => ListView.separated(
                                        itemCount: _pValue.length,
                                        padding: EdgeInsets.zero,
                                        physics: NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          return HookBuilder(
                                            builder: (context) {
                                              final searchFabricName = sl<QuickOrderBloc>();
                                              return BlocConsumer<QuickOrderBloc, QuickOrderState>(
                                                bloc: searchFabricName,
                                                listener: (context, state) {
                                                  if (state is QuickOrderDefaultStyleState) {
                                                    for (var item in state.styles.data!) {
                                                      var tempTitle = item.catStyleName?.split(' ');

                                                      QuickOrderFormState().addStyle(
                                                        index,
                                                        OrderProductStyle(
                                                          styleCategory: tempTitle![tempTitle.length - 1],
                                                          styleName: item.catStyleName!,
                                                          styleImage: item.styleImage!,
                                                          styleNumber: item.catStyleNumber,
                                                        ),
                                                      );
                                                    }
                                                  }
                                                  if (state is QuickOrderProductFabricSearchState) {
                                                    QuickOrderFormState().addFabricDetails(
                                                      index,
                                                      fabricImage: state.qOSearchFabric?.fabrics != null &&
                                                              state.qOSearchFabric!.fabrics!.isNotEmpty
                                                          ? state.qOSearchFabric!.fabrics![0].fabImage
                                                          : null,
                                                      imageType: state.qOSearchFabric?.fabrics != null &&
                                                              state.qOSearchFabric!.fabrics!.isNotEmpty
                                                          ? ReusableImageType.Network
                                                          : ReusableImageType.File,
                                                      fabricMaterial: state.qOSearchFabric?.fabrics != null &&
                                                              state.qOSearchFabric!.fabrics!.isNotEmpty
                                                          ? state.qOSearchFabric!.fabrics![0].fabricMaterial![0]
                                                          : null,
                                                      fabricName: state.qOSearchFabric?.fabrics != null &&
                                                              state.qOSearchFabric!.fabrics!.isNotEmpty
                                                          ? state.qOSearchFabric!.fabrics![0].fabName
                                                          : null,
                                                    );
                                                  }
                                                },
                                                builder: (context, state) {
                                                  if (_pValue[index].pruductStyles.isEmpty) {
                                                    searchFabricName.add(QuickOrderDefaultStyleEvent(
                                                      id: _pValue[index].id,
                                                    ));
                                                  }

                                                  return FabricProductStyle(
                                                    index: index,
                                                    customBloc: searchFabricName,
                                                    id: _pValue[index].id,
                                                    subId: _pValue[index].subId,
                                                    fabricStyleList: _pValue[index].pruductStyles,
                                                    pruductName: _pValue[index].productName,
                                                    onCopy: () {
                                                      QuickOrderFormState().copy(index);
                                                    },
                                                    onDelete: () {
                                                      QuickOrderFormState().delete(index);
                                                    },
                                                    onSearchTap: (value) {
                                                      searchFabricName.add(QuickOrderProductFabricSearchEvent(
                                                        category: 'Shirting',
                                                        fabDashNumber: value,
                                                        storeNumber:
                                                            context.read<GlobalDataCubit>().storeNumber.toString(),
                                                        token: context.read<GlobalDataCubit>().token.toString(),
                                                      ));
                                                    },
                                                    fabricImageUrl: _pValue[index].fabricImage,
                                                    fabricName: _pValue[index].fabricName,
                                                    fabricMaterial: _pValue[index].fabricMaterial,
                                                    fabricQuantity: _pValue[index].fabricQuanity,
                                                    quanotyType: _pValue[index].quantityType,
                                                  );
                                                },
                                              );
                                            },
                                          );
                                        },
                                        separatorBuilder: (context, index) => SizedBox(
                                          height: 15.h,
                                        ),
                                      ),
                                    )
                                  : state is QuickOrderLoadingState
                                      ? Center(
                                          child: CircularProgressIndicator(
                                            color: AppColor.pinkButton,
                                          ),
                                        )
                                      : state is QuickOrderProductSearchState && state.products.data != null
                                          ? SearchResultWidget(
                                              onSelected: (selectedItemName) {
                                                QuickOrderFormState().addProduct(
                                                  OrderProduct(
                                                    id: selectedItemName.id!,
                                                    productName: selectedItemName.itemName,
                                                  ),
                                                );
                                                _filterList.value.clear();
                                                _filterList.notifyListeners();
                                                _productName.clear();
                                              },
                                              items: pSearch,
                                              resultCount: pSearch.length.toString(),
                                              resultTitle: '${_productName.text} Styles',
                                            )
                                          : Container(
                                              child: Center(
                                                child: ReusableText(
                                                  text: 'No Result Found',
                                                  fontSize: 14.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ),
                              SizedBox(
                                height: 20.h,
                              ),
                              ValueListenableBuilder(
                                valueListenable: QuickOrderFormState().quickOrderProducts,
                                builder: (context, value, child) => value.isNotEmpty
                                    ? Container(
                                        width: double.maxFinite,
                                        alignment: Alignment.topRight,
                                        child: ReusableButton(
                                          width: 120.w,
                                          hight: 50.h,
                                          isLoading: state is QuickOrderProductSavingState && state.isSaving,
                                          onPressed: () {},
                                          isBoxDecoration: false,
                                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                                          elevation: WidgetStatePropertyAll(0),
                                          buttonBackgroundColor: Colors.white,
                                          boderWidth: 1.w,
                                          borderRadius: 16.w,
                                          borderSideColor: AppColor.pinkButton,
                                          text: "Save",
                                          textColor: AppColor.pinkButton,
                                        ),
                                      )
                                    : SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: QuickOrderFormState().quickOrderProducts,
                    builder: (context, p, child) => p.isNotEmpty
                        ? Expanded(
                            flex: 1,
                            child: Container(
                              width: double.maxFinite,
                              alignment: Alignment.bottomCenter,
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  ReusableButton(
                                    onPressed: () {},
                                    hight: 52.h,
                                    width: 160.w,
                                    buttonBackgroundColor: Colors.white,
                                    text: "Incomplete",
                                    textColor: Color(0xffF603D0),
                                    borderSideColor: AppColor.pinkButton,
                                  ),
                                  ReusableButton(
                                    onPressed: () {},
                                    hight: 52.h,
                                    width: 160.w,
                                    buttonBackgroundColor: Color(0xffF603D0),
                                    text: "Complete",
                                    textColor: Color(0xffFFFFFF),
                                  )
                                ],
                              ),
                            ),
                          )
                        : SizedBox.shrink(),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductItem {
  String id;
  String name;
  String? subId;
  ProductItem({
    required this.id,
    required this.name,
    this.subId,
  });
}
