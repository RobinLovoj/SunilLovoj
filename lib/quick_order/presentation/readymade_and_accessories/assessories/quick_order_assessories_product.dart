import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/accessories_settings/model/accessories_search.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_empty_product/reusabel_product_search.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/ready_made_accessories/ready_made_accessories_request_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product_delete_popup_widget.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';

class ReadymadeAccessoriesSetup3 extends HookWidget {
  const ReadymadeAccessoriesSetup3({super.key});

  @override
  Widget build(BuildContext context) {
    final _queryController = useTextEditingController();
    final _focusNode = useFocusNode();
    final _searchList = useState<List<FoundAccessory>>([]);
    final _items = useState<List<FoundAccessory>>([]);
    final _quantity = useState<Map<int, int>>({});

    final hasSearchResults = useMemoized(() => _searchList.value.isNotEmpty && _queryController.text.trim().isNotEmpty,
        [_searchList.value, _queryController.text]);

    final hasItems = useMemoized(() => _items.value.isNotEmpty, [_items.value]);

    void _removeItem(int index) {
      _quantity.value.remove(index);
      _quantity.value = Map.from(_quantity.value);
      _items.value = List.from(_items.value)..removeAt(index);
    }

    void deleteReadyMadeAccessories(int index, String id) {
      final documentId = QuickOrderFormState().order.value.readyMadeAccessoriesID ?? '';

      if (id == "new") {
        _removeItem(index);
        return;
      }

      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderDeleteReadyMadeAccessoriesEvent(
          documentId: documentId,
          accessoryId: id,
          callback: () => _removeItem(index),
        ),
      );
    }

    useEffect(() {
      if (QuickOrderFormState().order.value.orderAccessories != null &&
          QuickOrderFormState().order.value.orderAccessories!.isNotEmpty) {
        BlocProvider.of<QuickOrderBloc>(context).add(QuickOrderLoadAccessoriesEvent());
      }
      return null;
    }, []);

    void handleSearch(String query) {
      if (query.trim().isNotEmpty) {
        BlocProvider.of<QuickOrderBloc>(context).add(
          QuickOrderAccessoriesSearchEvent(
              storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, query: query),
        );
      } else {
        _searchList.value = [];
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick../Ready../Accessories',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: const Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        if (!hasSearchResults && hasItems) ...[
          BlocConsumer<QuickOrderBloc, QuickOrderState>(
            listener: (context, state) {},
            builder: (context, state) {
              return _ActionButtons(
                isLoading: state is QuickOrderLoadingState,
                onSave: () {
                  if (_items.value.isNotEmpty) {
                    BlocProvider.of<QuickOrderBloc>(context).add(
                      QuickOrdersaveReadyMadeAccessoriesEvent(
                        context: context,
                        readyMadeAccessoriesSave: ReadyMadeAccessoriesRequestModel(
                          customerId: QuickOrderFormState().order.value.orderCustomer!.id,
                          accessories: _items.value.where((e) => e.id == "new").map((e) {
                            final index = _items.value.indexOf(e);
                            return SaveAccessory(
                              gender: e.gender,
                              accessoriesName: e.productName,
                              readymadeAccessoriesImage: e.readymadeAccessoriesImage![0],
                              accessoriesNumber: e.accessoriesNumber ?? '$index',
                              accessoriesPrice: e.accessoriesPrice.toString(),
                              quantity: _quantity.value[index].toString(),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  } else {
                    ReusableSnackbar(
                      message: 'Add Some Accessories to Continue',
                      isDefault: false,
                      isError: true,
                    ).showSnackMessage();
                  }
                },
              );
            },
          ),
        ]
      ],
      body: SafeArea(
        child: BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (context, state) {
            if (state is QuickOrderAccessoriesSearchState && state.searchList.foundAccessories != null) {
              _searchList.value = state.searchList.foundAccessories ?? [];
            }

            if (state is QuickOrderLoadAccessoriesState &&
                state.accessories.foundAccessories != null &&
                state.accessories.foundAccessories!.isNotEmpty &&
                QuickOrderFormState().order.value.orderAccessories != null &&
                QuickOrderFormState().order.value.orderAccessories!.isNotEmpty) {
              final newItems = <FoundAccessory>[];
              final newQuantities = <int, int>{};

              for (final e in QuickOrderFormState().order.value.orderAccessories!) {
                final index =
                    state.accessories.foundAccessories!.indexWhere((er) => er.accessoriesNumber == e.accessoriesNumber);

                if (index != -1) {
                  final accessory = state.accessories.foundAccessories![index];
                  newItems.add(FoundAccessory(
                    readymadeAccessoriesImage: accessory.readymadeAccessoriesImage,
                    gender: accessory.gender,
                    hsnSacCode: accessory.hsnSacCode,
                    id: e.id ?? 'new',
                    productDescription: accessory.productDescription,
                    productName: accessory.productName,
                    accessoriesNumber: accessory.accessoriesNumber,
                    accessoriesPrice: accessory.accessoriesPrice,
                    quantity: accessory.quantity,
                  ));
                  newQuantities[newItems.length - 1] = int.parse(e.quantity.toString());
                }
              }

              _items.value = newItems;
              _quantity.value = newQuantities;
            }
          },
          builder: (context, state) {
            return Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ReusableSearchBox(
                    textController: _queryController,
                    focusNode: _focusNode,
                    searchHint: "Search Accessories Name like: tie",
                    onSearchQuery: handleSearch,
                    onSearchTap: handleSearch,
                  ),
                  SizedBox(height: 20.h),
                  if (state is QuickOrderProductLoadingState)
                    Center(child: ReusableCircularProgress.circularProgressIndicator())
                  else if (!hasSearchResults && hasItems)
                    _AccessoriesList(
                      items: _items.value,
                      quantities: _quantity.value,
                      onQuantityChanged: (index, newQuantity) {
                        _quantity.value = Map.from(_quantity.value)..[index] = newQuantity;
                      },
                      onItemDeleted: deleteReadyMadeAccessories,
                    )
                  else if (hasSearchResults)
                    SearchResultWidget(
                      resultTitle: _queryController.text,
                      resultCount: _searchList.value.length.toString(),
                      items: _searchList.value
                          .where((e) => (e.readymadeAccessoriesImage?.length ?? 0) > 0)
                          .map((e) => SearchItem(
                                itemImage: e.readymadeAccessoriesImage![0],
                                itemName: e.productName!,
                                id: e.id,
                              ))
                          .toList(),
                      onSelected: (item) {
                        final index = _searchList.value.indexWhere((e) => e.id == item.id);
                        if (index != -1) {
                          _items.value = List.from(_items.value)
                            ..add(FoundAccessory(
                              accessoriesNumber: _searchList.value[index].accessoriesNumber,
                              accessoriesPrice: _searchList.value[index].accessoriesPrice,
                              gender: _searchList.value[index].gender,
                              hsnSacCode: _searchList.value[index].hsnSacCode,
                              id: 'new',
                              productDescription: _searchList.value[index].productDescription,
                              productName: _searchList.value[index].productName,
                              quantity: _searchList.value[index].quantity,
                              readymadeAccessoriesImage: _searchList.value[index].readymadeAccessoriesImage,
                              storeId: _searchList.value[index].storeId,
                            ));
                          _quantity.value = Map.from(_quantity.value)..[_items.value.length - 1] = 1;
                          _searchList.value = [];
                          _queryController.clear();
                          _focusNode.unfocus();
                        }
                      },
                    )
                  else
                    Expanded(
                      flex: 9,
                      child: _queryController.text.isNotEmpty
                          ? Center(
                              child: ReusableText(
                                text: 'No Ready Made Product Found for ${_queryController.text}',
                                textStyle: TextStyle(
                                  color: Colors.black.withValues(alpha: 0.5),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                fontFamily: AppFont.poppins,
                                textAlign: TextAlign.center,
                              ),
                            )
                          : ReusableProductSearch(),
                    ),
                  SizedBox(height: 20.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AccessoriesList extends StatelessWidget {
  final List<FoundAccessory> items;
  final Map<int, int> quantities;
  final Function(int, int) onQuantityChanged;
  final Function(int, String) onItemDeleted;

  const _AccessoriesList({
    required this.items,
    required this.quantities,
    required this.onQuantityChanged,
    required this.onItemDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 9,
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: items.where((e) => (e.readymadeAccessoriesImage?.length ?? 0) > 0).length,
        separatorBuilder: (context, index) => SizedBox(height: 20.h),
        itemBuilder: (context, index) {
          final item = items[index];
          return _AccessoryItem(
            item: item,
            index: index,
            quantity: quantities[index] ?? 1,
            onQuantityChanged: (qty) => onQuantityChanged(index, qty),
            onItemDeleted: () => onItemDeleted(index, item.id ?? 'new'),
          );
        },
      ),
    );
  }
}

class _AccessoryItem extends StatelessWidget {
  final FoundAccessory item;
  final int index;
  final int quantity;
  final Function(int) onQuantityChanged;
  final VoidCallback onItemDeleted;

  const _AccessoryItem({
    required this.item,
    required this.index,
    required this.quantity,
    required this.onQuantityChanged,
    required this.onItemDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffE8E6EA)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReusableImage(
            fullScreen: true,
            reusableImageType: ReusableImageType.Network,
            imageUrl: item.readymadeAccessoriesImage![0],
            height: 87.h,
            width: 100.w,
            boxFit: BoxFit.fitHeight,
            borderRadius: BorderRadius.circular(16.r),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: ReusableText(
                        text: item.productName,
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff0000000),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        ProductDeletePopup(
                          context: context,
                          onDelete: onItemDeleted,
                          title: "Delete Accessory Product",
                          description: "Are you sure you want to delete this product?",
                        ).deletePopup();
                      },
                      icon: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xffE8E6EA), width: 1.w),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        width: 35.w,
                        height: 35.h,
                        child: ReusableSvg(imageName: SvgImages.delete, fit: BoxFit.none),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: "Rs ${item.accessoriesPrice ?? 0.0}",
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff009F10),
                    ),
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
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: const Color(0xffEEEEEE),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: onDecrement,
            icon: const Icon(Icons.remove, color: Colors.black, size: 20),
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
            icon: const Icon(Icons.add, color: Colors.black, size: 20),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onSave;

  const _ActionButtons({
    required this.isLoading,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return ReusableButton(
      width: 161.w,
      hight: 52.w,
      loadingColorRightDot: AppColor.white,
      loadingColorLeftDot: AppColor.white,
      isLoading: isLoading,
      onPressed: onSave,
      text: 'Save',
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      textColor: AppColor.whiteText,
      fontFamily: AppFont.poppins,
      buttonBackgroundColor: AppColor.pinkButton,
    );
  }
}
