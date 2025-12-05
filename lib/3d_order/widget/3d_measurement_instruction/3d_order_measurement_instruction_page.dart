part of '../../presentation/3d_order_page.dart';

class ThreeDOrderMeasurementInstruction extends HookWidget {
  final VoidCallback onComplete;
  const ThreeDOrderMeasurementInstruction({super.key, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    final _searchProduct = useTextEditingController();
    final _productList = useState<List<OrderProduct>>([]);
    final _isLoading = useState<bool>(true);
    final _searchQuery = useState<String>('');

    final orderState = useListenable(QuickOrderFormState().order);

    void _updateProductList() {
      final orderProducts = orderState.value.orderProduct;
      if (orderProducts == null || orderProducts.isEmpty) {
        _productList.value = [];
        _isLoading.value = false;
        return;
      }

      final query = _searchQuery.value.trim();
      if (query.isEmpty) {
        _productList.value = List.from(orderProducts);
      } else {
        _productList.value =
            orderProducts.where((e) => e.productName?.toLowerCase().contains(query.toLowerCase()) ?? false).toList();
      }
      _isLoading.value = false;
    }

    void _handleSearch(String query) {
      _searchQuery.value = query;
    }

    useEffect(() {
      _updateProductList();
      return null;
    }, [orderState.value.orderProduct, _searchQuery.value]);

    return Scaffold(
      body: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Column(
              children: [
                ReusableSearchBox(
                  textController: _searchProduct,
                  searchHint: "Search Product Name",
                  onSearchTap: _handleSearch,
                  onSearchQuery: _handleSearch,
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: _buildProductList(context, state, _productList.value, _isLoading.value),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20.h),
                  child: ReusableButton(
                    onPressed: showComplete(3) ? onComplete : () {},
                    width: double.maxFinite,
                    hight: 47.h,
                    borderRadius: 12.r,
                    text: "Continue",
                    buttonBackgroundColor:
                        showComplete(3) ? AppColor.pinkButton : AppColor.greyText.withValues(alpha: 0.6),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductList(
      BuildContext context, QuickOrderState state, List<OrderProduct> productList, bool isLoading) {
    if (state is QuickOrderLoadingState || isLoading) {
      return Center(
        child: ReusableCircularProgress.circularProgressIndicator(),
      );
    }

    if (productList.isEmpty) {
      return const Center(
        child: Text("No products found"),
      );
    }

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
      itemCount: productList.length,
      itemBuilder: (context, index) {
        return _buildProductItem(context, productList[index], index);
      },
    );
  }

  Widget _buildProductItem(BuildContext context, OrderProduct item, int index) {
    final hasMeasurement = item.orderProductMeasuremnet != null &&
        ((item.orderProductMeasuremnet!.custom?.isNotEmpty ?? false) ||
            (item.orderProductMeasuremnet!.voiceNote?.isNotEmpty ?? false) ||
            (item.orderProductMeasuremnet!.readymade?.isNotEmpty ?? false));

    final hasSpecialInstruction = item.ordereProductSpeacialInstruction != null &&
        item.ordereProductSpeacialInstruction!.any((e) =>
            (e.pictures?.isNotEmpty ?? false) ||
            (e.voiceNotes?.isNotEmpty ?? false) ||
            (e.notes?.isNotEmpty ?? false) ||
            (e.drawings?.isNotEmpty ?? false));

    return Stack(
      children: [
        ProductListItemCardWidget(
          item: item,
          enable3d: false,
          onMeasurementTap: () {
            // Add safety check before navigation
            final orderProductList = QuickOrderFormState().order.value.orderProduct;
            if (orderProductList != null && index >= 0 && index < orderProductList.length) {
              context.push("${AppRouteName.ThreeDMeasurementOptions}/${index}");
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Invalid product index. Cannot access measurements.'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          onInstructionTap: () {
            // Add safety check before navigation
            final orderProductList = QuickOrderFormState().order.value.orderProduct;
            if (orderProductList != null && index >= 0 && index < orderProductList.length) {
              context.push("${AppRouteName.specialInstrictionPage}?index=${index}&is3d=true");
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Invalid product index. Cannot access instructions.'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
        ),
        if (hasMeasurement || hasSpecialInstruction)
          Positioned(
            top: 0,
            right: 0,
            child: ReusableSvg(imageName: SvgImages.done),
          ),
      ],
    );
  }
}
