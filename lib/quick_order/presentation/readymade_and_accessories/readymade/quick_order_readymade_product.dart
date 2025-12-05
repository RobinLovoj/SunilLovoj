import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/ready_made/ready_made_product_request_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product_delete_popup_widget.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';
import 'package:lovoj/ready_made/model/ready_made_search.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QuickOrderReadyMadeProduct extends HookWidget {
  QuickOrderReadyMadeProduct({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _selectedSizes = useState<Map<int, String>>({});
    final _quantity = useState<Map<int, int>>({});
    final _queryController = useTextEditingController();
    final _searchList = useState<List<FoundProduct>>([]);
    final _items = useState<List<FoundProduct>>([]);
    final _focusNode = useFocusNode();

    final hasSearchResults = useMemoized(() => _searchList.value.isNotEmpty && _queryController.text.trim().isNotEmpty,
        [_searchList.value, _queryController.text]);

    final hasItems = useMemoized(() => _items.value.isNotEmpty, [_items.value]);
    final hasValidSizes =
        useMemoized(() => _selectedSizes.value.length == _items.value.length, [_selectedSizes.value, _items.value]);

    void _removeItem(int index) {
      _selectedSizes.value.remove(index);
      _quantity.value.remove(index);

      _selectedSizes.value = Map.from(_selectedSizes.value);
      _quantity.value = Map.from(_quantity.value);

      _items.value = List.from(_items.value)..removeAt(index);
    }

    void deleteReadyMadeProduct(int index, String id) {
      final documentId = QuickOrderFormState().order.value.readymadeID ?? '';

      if (id == "new") {
        _removeItem(index);
        return;
      }

      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderDeleteReadyMadeProductEvent(
          documentId: documentId,
          productId: id,
          onSucess: () => _removeItem(index),
        ),
      );
    }

    useEffect(() {
      if (QuickOrderFormState().order.value.orderReadyMade != null &&
          QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty) {
        BlocProvider.of<QuickOrderBloc>(context).add(QuickOrderLoadReadyMadeEvent());
      }
      return null;
    }, []);

    void handleSearch(String query) {
      if (query.trim().isNotEmpty) {
        BlocProvider.of<QuickOrderBloc>(context).add(
          QuickOrderReadymadeSearchEvent(
              storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, query: query),
        );
      } else {
        _searchList.value = [];
      }
    }

    Future<void> handleQRScan() async {
      final Barcode? scanedData = await context.push(AppRouteName.qRCodePage);
      if (scanedData != null && scanedData.rawValue != null && scanedData.rawValue!.isNotEmpty) {
        if (scanedData.rawValue!.split('/').isNotEmpty) {
          try {
            final dio = sl<DioClient>();
            final res = await dio.get("/SetupsforUser/getReadymadeProductById/${scanedData.rawValue?.split('/').last}");

            if (res.data != null && res.data['product'] != null) {
              final result = FoundProduct.fromJson(res.data['product']);
              _items.value = List.from(_items.value)
                ..add(FoundProduct(
                  adminReadymadeProductImage: result.adminReadymadeProductImage,
                  gender: result.gender,
                  hsnSacCode: result.hsnSacCode,
                  id: 'new',
                  productDescription: result.productDescription,
                  productName: result.productName,
                  productNumber: result.productNumber,
                  productPrice: result.productPrice,
                  size: result.size,
                  storeId: result.storeId,
                ));
              _quantity.value = Map.from(_quantity.value)..[_items.value.length - 1] = 1;
            }
          } catch (e) {
            debugPrint("Failed to get Fabric Details: $e");
          }
        }
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick../Ready../Product',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: const Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        if (!hasSearchResults && hasItems && _queryController.text.trim().isEmpty)
          BlocConsumer<QuickOrderBloc, QuickOrderState>(
            listener: (context, state) {},
            builder: (context, state) {
              return Align(
                alignment: Alignment.center,
                child: ReusableButton(
                  width: 161.w,
                  hight: 52.w,
                  isLoading: state is QuickOrderLoadingState,
                  onPressed: () {
                    if (hasItems && hasValidSizes) {
                      BlocProvider.of<QuickOrderBloc>(context).add(
                        QuickOrderSaveReadyMadeProductEvent(
                          context: context,
                          readyMadeproductSave: ReadyMadeProductRequestModel(
                            customerId: QuickOrderFormState().order.value.orderCustomer!.id,
                            products: _items.value.where((element) => element.id == "new").map((e) {
                              final index = _items.value.indexOf(e);
                              return ReadyMadeSaveProduct(
                                gender: e.gender,
                                productImage: e.adminReadymadeProductImage![0],
                                productName: e.productName,
                                productNumber: e.productNumber ?? '$index',
                                productPrice: e.productPrice.toString(),
                                size: ReadyMadeSize(
                                  key: _selectedSizes.value[index] ?? 'm',
                                  value: _quantity.value[index] ?? 1,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    } else {
                      ReusableSnackbar(
                        message:
                            hasValidSizes ? 'Add Some Products to Continue' : 'Please Select Prefered Product Size',
                        isDefault: false,
                        isError: true,
                      ).showSnackMessage();
                    }
                  },
                  text: 'Save',
                  fontSize: 16.sp,
                  loadingColorRightDot: AppColor.white,
                  loadingColorLeftDot: AppColor.white,
                  fontWeight: FontWeight.w600,
                  textColor: AppColor.whiteText,
                  fontFamily: AppFont.poppins,
                  buttonBackgroundColor: hasItems && hasValidSizes ? AppColor.pinkButton : AppColor.greyText,
                ),
              );
            },
          ),
      ],
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {
          if (state is QuickOrderReadyMadeSearchState && state.searchList.foundProducts != null) {
            _searchList.value = state.searchList.foundProducts ?? [];
          }

          if (state is QuickOrderLoadReadyMadeState &&
              state.readyMade.readymadeProducts != null &&
              state.readyMade.readymadeProducts!.isNotEmpty &&
              QuickOrderFormState().order.value.orderReadyMade != null &&
              QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty) {
            final newItems = <FoundProduct>[];
            final newQuantities = <int, int>{};
            final newSizes = <int, String>{};

            for (final OrderReadymadeProduct e in QuickOrderFormState().order.value.orderReadyMade ?? []) {
              final index = state.readyMade.readymadeProducts!.indexWhere((er) => er.productNumber == e.productNumber);
              if (index != -1) {
                final product = state.readyMade.readymadeProducts![index];
                newItems.add(FoundProduct(
                  adminReadymadeProductImage: product.readymadeProductImage,
                  gender: product.gender,
                  hsnSacCode: product.hsnSacCode,
                  id: e.id ?? 'new',
                  productDescription: product.productDescription,
                  productName: product.productName,
                  productNumber: product.productNumber,
                  productPrice: product.productPrice,
                  size: product.size?.map((e) => Size.fromJson(e.toJson())).toList() ?? [],
                ));

                final itemIndex = newItems.length - 1;
                newQuantities[itemIndex] = e.productSize != null && e.productSize!.entries.isNotEmpty
                    ? e.productSize!.entries
                            .firstWhereOrNull((e) => e.value.toString() != "null" && e.key != "_id")
                            ?.value ??
                        1
                    : 1;

                newSizes[itemIndex] = e.productSize != null && e.productSize!.entries.isNotEmpty
                    ? e.productSize!.entries
                            .firstWhereOrNull((e) => e.value.toString() != "null" && e.key != "_id")
                            ?.key ??
                        "m"
                    : "m";
              }
            }

            _items.value = newItems;
            _quantity.value = newQuantities;
            _selectedSizes.value = newSizes;
          }
        },
        builder: (context, state) {
          return Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 15.h),
                  SizedBox(
                    height: 80.h,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: ReusableSearchBox(
                        textController: _queryController,
                        focusNode: _focusNode,
                        searchHint: "Search like: Shirt or SN123",
                        onSearchTap: handleSearch,
                        onSearchQuery: handleSearch,
                        isScanner: true,
                        onScannerTap: handleQRScan,
                      ),
                    ),
                  ),
                  SizedBox(height: 15.h),
                  if (state is QuickOrderProductLoadingState)
                    Center(
                      child: CircularProgressIndicator(
                        color: AppColor.pinkButton,
                      ),
                    )
                  else if (!hasSearchResults &&
                      _queryController.text.trim().isEmpty &&
                      !(state is QuickOrderProductLoadingState) &&
                      hasItems)
                    _ProductList(
                      items: _items.value,
                      selectedSizes: _selectedSizes.value,
                      quantities: _quantity.value,
                      onSizeSelected: (index, size) {
                        _selectedSizes.value = Map.from(_selectedSizes.value)..[index] = size;
                      },
                      onQuantityChanged: (index, newQuantity) {
                        _quantity.value = Map.from(_quantity.value)..[index] = newQuantity;
                      },
                      onItemDeleted: deleteReadyMadeProduct,
                    )
                  else if (hasSearchResults)
                    SearchResultWidget(
                      resultTitle: _queryController.text,
                      resultCount: _searchList.value.length.toString(),
                      items: _searchList.value
                          .where((e) => (e.adminReadymadeProductImage?.length ?? 0) > 0)
                          .map(
                            (e) => SearchItem(
                              itemImage: e.adminReadymadeProductImage?[0] ?? '',
                              itemName: e.productName!,
                              id: e.id,
                            ),
                          )
                          .toList(),
                      onSelected: (item) {
                        final index = _searchList.value.indexWhere(
                          (element) => element.id == item.id,
                        );
                        if (index != -1) {
                          _items.value = List.from(_items.value)
                            ..add(FoundProduct(
                              adminReadymadeProductImage: _searchList.value[index].adminReadymadeProductImage,
                              gender: _searchList.value[index].gender,
                              hsnSacCode: _searchList.value[index].hsnSacCode,
                              id: 'new',
                              productDescription: _searchList.value[index].productDescription,
                              productName: _searchList.value[index].productName,
                              productNumber: _searchList.value[index].productNumber,
                              productPrice: _searchList.value[index].productPrice,
                              size: _searchList.value[index].size,
                              storeId: _searchList.value[index].storeId,
                            ));
                          _quantity.value = Map.from(_quantity.value)..[_items.value.length - 1] = 1;
                          _searchList.value = [];
                          _queryController.clear();
                          _focusNode.unfocus();
                        }
                      },
                    )
                  else if (_queryController.text.isNotEmpty)
                    Center(
                      child: ReusableText(
                        text: 'No ReadyMade Product Found for ${_queryController.text}',
                        textStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w300,
                        ),
                        fontFamily: AppFont.poppins,
                        textAlign: TextAlign.center,
                      ),
                    )
                  else
                    _EmptyState(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ProductList extends StatelessWidget {
  final List<FoundProduct> items;
  final Map<int, String> selectedSizes;
  final Map<int, int> quantities;
  final Function(int, String) onSizeSelected;
  final Function(int, int) onQuantityChanged;
  final Function(int, String) onItemDeleted;

  const _ProductList({
    required this.items,
    required this.selectedSizes,
    required this.quantities,
    required this.onSizeSelected,
    required this.onQuantityChanged,
    required this.onItemDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _ProductItem(
          item: item,
          index: index,
          selectedSize: selectedSizes[index],
          quantity: quantities[index] ?? 1,
          onSizeSelected: (size) => onSizeSelected(index, size),
          onQuantityChanged: (qty) => onQuantityChanged(index, qty),
          onItemDeleted: () => onItemDeleted(index, item.id ?? 'new'),
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 10.h),
    );
  }
}

class _ProductItem extends StatelessWidget {
  final FoundProduct item;
  final int index;
  final String? selectedSize;
  final int quantity;
  final Function(String) onSizeSelected;
  final Function(int) onQuantityChanged;
  final VoidCallback onItemDeleted;

  const _ProductItem({
    required this.item,
    required this.index,
    required this.selectedSize,
    required this.quantity,
    required this.onSizeSelected,
    required this.onQuantityChanged,
    required this.onItemDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: const Color(0xffCBCBCB)),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableImage(
                fullScreen: true,
                reusableImageType: ReusableImageType.Network,
                imageUrl: item.adminReadymadeProductImage![0],
                height: 119.h,
                width: 104.w,
                boxFit: BoxFit.cover,
                borderRadius: BorderRadius.circular(16.r),
              ),
              SizedBox(width: 18.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: ReusableText(
                              text: item.productName.toString().toTitleCase(),
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xffE8E6EA),
                              width: 1.w,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(40.r),
                            ),
                          ),
                          width: 35.w,
                          height: 35.w,
                          child: IconButton(
                            onPressed: () {
                              ProductDeletePopup(
                                context: context,
                                onDelete: onItemDeleted,
                                title: "Delete Readymade Product",
                                description: "Are you sure you want to delete this product?",
                              ).deletePopup();
                            },
                            icon: Icon(
                              Feather.trash,
                              color: AppColor.pinkButton,
                              size: 18.sp,
                            ),
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    ReusableText(
                        text: "₹${item.productPrice}",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                            text: "Quantity",
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                        SizedBox(width: 12.w),
                        _QuantitySelector(
                          quantity: quantity,
                          onDecrement: () {
                            if (quantity > 1) {
                              onQuantityChanged(quantity - 1);
                            }
                          },
                          onIncrement: () => onQuantityChanged(quantity + 1),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Align(
            alignment: AlignmentDirectional.topStart,
            child: ReusableText(
              text: 'Size',
              color: const Color(0xff000000),
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              fontFamily: AppFont.poppins,
            ),
          ),
          SizedBox(height: 10.h),
          _SizeSelector(
            sizes: item.size?.first ?? Size(),
            selectedSize: selectedSize,
            onSizeSelected: onSizeSelected,
          ),
        ],
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const _QuantitySelector({
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35.h,
      width: 107.w,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), color: const Color(0xffEEEEEE)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: onDecrement,
            icon: Icon(Icons.remove, color: Colors.black, size: 20.sp),
            padding: EdgeInsets.zero,
          ),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              child: ReusableText(
                text: "$quantity",
                color: Colors.black,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
              ),
            ),
          ),
          IconButton(
            onPressed: onIncrement,
            icon: Icon(Icons.add, color: Colors.black, size: 20.sp),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _SizeSelector extends StatelessWidget {
  final Size sizes;
  final String? selectedSize;
  final Function(String) onSizeSelected;

  const _SizeSelector({
    required this.sizes,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14.w,
      runSpacing: 10.h,
      children: [
        if ((sizes.xs ?? 0) > 0)
          _SizeButton(
            size: 'xs',
            label: 'XS',
            isSelected: selectedSize == 'xs',
            onPressed: () => onSizeSelected('xs'),
          ),
        if ((sizes.s ?? 0) > 0)
          _SizeButton(
            size: 's',
            label: 'S',
            isSelected: selectedSize == 's',
            onPressed: () => onSizeSelected('s'),
          ),
        if ((sizes.m ?? 0) > 0)
          _SizeButton(
            size: 'm',
            label: 'M',
            isSelected: selectedSize == 'm',
            onPressed: () => onSizeSelected('m'),
          ),
        if ((sizes.l ?? 0) > 0)
          _SizeButton(
            size: 'l',
            label: 'L',
            isSelected: selectedSize == 'l',
            onPressed: () => onSizeSelected('l'),
          ),
        if ((sizes.xl ?? 0) > 0)
          _SizeButton(
            size: 'xl',
            label: 'XL',
            isSelected: selectedSize == 'xl',
            onPressed: () => onSizeSelected('xl'),
          ),
        if ((sizes.xxl ?? 0) > 0)
          _SizeButton(
            size: 'xxl',
            label: '2XL',
            isSelected: selectedSize == 'xxl',
            onPressed: () => onSizeSelected('xxl'),
          ),
        if ((sizes.xxxl ?? 0) > 0)
          _SizeButton(
            size: 'xxxl',
            label: '3XL',
            isSelected: selectedSize == 'xxxl',
            onPressed: () => onSizeSelected('xxxl'),
          ),
      ],
    );
  }
}

class _SizeButton extends StatelessWidget {
  final String size;
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;

  const _SizeButton({
    required this.size,
    required this.label,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xffDDDDDD),
            width: 1.w,
          ),
          borderRadius: BorderRadius.all(Radius.circular(30)),
          color: isSelected ? AppColor.pinkButton : Colors.white,
        ),
        width: 30.w,
        height: 30.w,
        child: Center(
          child: ReusableText(
            text: label,
            textStyle: TextStyle(
              color: isSelected ? Colors.white : const Color(0xff888888),
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
            fontFamily: AppFont.poppins,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Lottie.asset('assets/json/empty_product.json'),
        SizedBox(height: 30.h),
        SizedBox(
          width: (MediaQuery.sizeOf(context).width * 0.7).w,
          child: ReusableText(
            text: 'Search ReadyMade Products to Add to the List',
            textStyle: TextStyle(
              color: Colors.black,
              fontSize: 14.sp,
              fontWeight: FontWeight.w300,
            ),
            fontFamily: AppFont.poppins,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
