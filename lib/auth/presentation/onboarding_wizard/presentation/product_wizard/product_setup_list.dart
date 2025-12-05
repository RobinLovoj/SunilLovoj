import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class OnBoardingProductSetupList extends HookWidget {
  const OnBoardingProductSetupList({super.key});

  @override
  Widget build(BuildContext context) {
    final dioClient = sl<DioClient>();
    final globalDataCubit = context.read<GlobalDataCubit>();
    final profileBloc = context.read<ProfileBloc>();
    final selectedCategories = useState<List<String>>([]);
    final selectAll = useState<bool>(false);
    final searchQuery = useState<String>('');
    final tablet = useListenable(isTablet);

    useEffect(() {
      context
          .read<QuickOrderSetupBloc>()
          .add(QuickOrderSetupAllLibraryProductEvent());
      return () {};
    }, []);

    return BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
      listener: (context, state) {
        if (state is QuickOrderSetupLibraryProductState &&
            state.library.data != null) {
          selectedCategories.value =
              globalDataCubit.loginModel?.user?.makingProductList ?? [];
          // Update selectAll based on whether all products are selected
          final allProductNames = state.library.data!
              .map((e) => e.gender?.categories?.firstOrNull?.name ?? '')
              .where((name) => name.isNotEmpty)
              .toList();
          selectAll.value =
              selectedCategories.value.length == allProductNames.length &&
                  allProductNames.isNotEmpty &&
                  selectedCategories.value.toSet().containsAll(allProductNames);
        }
      },
      builder: (context, state) {
        if (state is QuickOrderSetupProductLoadingState) {
          return SizedBox(
            height: 670.h,
            child: const Center(child: ProductCategorySkelton()),
          );
        }

        if (state is QuickOrderSetupLibraryProductState) {
          final products = state.library.data ?? [];
          final filteredProducts = searchQuery.value.isEmpty
              ? products
              : products
                  .where((product) =>
                      product.gender?.categories?.isNotEmpty == true &&
                      product.gender!.categories![0].name
                              ?.toLowerCase()
                              .contains(searchQuery.value.toLowerCase()) ==
                          true)
                  .toList();

          return SizedBox(
            height: tablet.value ? 870.h : 670.h,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 30.h),
                  _ProductSelectionContainer(
                    products: filteredProducts,
                    selectedCategories: selectedCategories.value,
                    selectAll: selectAll.value,
                    onSearch: (query) => searchQuery.value = query,
                    isTablet: tablet.value,
                    onSelectAll: (isSelected) => _handleSelectAll(
                      isSelected,
                      filteredProducts,
                      selectedCategories,
                      selectAll,
                      dioClient,
                      globalDataCubit,
                      profileBloc,
                      context,
                    ),
                    onCategoryTap: (category) => _handleCategoryTap(
                      category,
                      selectedCategories,
                      selectAll,
                      filteredProducts,
                      dioClient,
                      globalDataCubit,
                      profileBloc,
                      context,
                    ),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          );
        }

        // Default empty state
        return const Center(child: Text('No products available'));
      },
    );
  }

  Future<void> _handleSelectAll(
    bool? isSelected,
    List<Datum> products,
    ValueNotifier<List<String>> selectedCategories,
    ValueNotifier<bool> selectAll,
    DioClient dioClient,
    GlobalDataCubit globalDataCubit,
    ProfileBloc profileBloc,
    BuildContext context,
  ) async {
    if (isSelected == null) return;

    final List<String> allProductNames = products
        .map((e) => e.gender?.categories?.firstOrNull?.name ?? '')
        .where((name) => name.isNotEmpty)
        .toList();

    if (allProductNames.isEmpty) return;

    final List<String> newCategories =
        isSelected ? List.from(allProductNames) : [allProductNames.first];

    selectedCategories.value = newCategories;
    selectAll.value = isSelected;
    await _updateSelectedCategories(
        newCategories, dioClient, globalDataCubit, profileBloc, context);
  }

  Future<void> _handleCategoryTap(
    String category,
    ValueNotifier<List<String>> selectedCategories,
    ValueNotifier<bool> selectAll,
    List<Datum> products,
    DioClient dioClient,
    GlobalDataCubit globalDataCubit,
    ProfileBloc profileBloc,
    BuildContext context,
  ) async {
    final newCategories = List<String>.from(selectedCategories.value);

    if (newCategories.contains(category)) {
      if (newCategories.length > 1) {
        newCategories.remove(category);
      } else {
        ReusableSnackbar(
          message: "At least select one product",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
    } else {
      newCategories.add(category);
    }

    // Update selectAll status
    final allProductNames = products
        .map((e) => e.gender?.categories?.firstOrNull?.name ?? '')
        .where((name) => name.isNotEmpty)
        .toList();
    selectAll.value = newCategories.length == allProductNames.length &&
        allProductNames.isNotEmpty &&
        newCategories.toSet().containsAll(allProductNames);

    selectedCategories.value = newCategories;
    await _updateSelectedCategories(
        newCategories, dioClient, globalDataCubit, profileBloc, context);
  }

  Future<void> _updateSelectedCategories(
    List<String> categories,
    DioClient dioClient,
    GlobalDataCubit globalDataCubit,
    ProfileBloc profileBloc,
    BuildContext context,
  ) async {
    try {
      final storeId = globalDataCubit.loginModel?.user?.storeId;
      if (storeId == null) return;

      final formData = FormData.fromMap({
        'makingProductList':
            categories.where((e) => e.trim().isNotEmpty).join(","),
      });

      await dioClient.put(
        "${ApiUrls.storeProfile}$storeId",
        data: formData,
      );

      profileBloc.add(StoreDetailsEvent(context: context));
    } catch (e) {
      debugPrint("Error updating categories: $e");
      ReusableSnackbar(
        message: "Failed to update product selection",
        isDefault: false,
        isError: true,
      ).showSnackMessage();
    }
  }
}

class _ProductSelectionContainer extends StatelessWidget {
  final List<Datum> products;
  final List<String> selectedCategories;
  final bool selectAll;
  final Function(String) onSearch;
  final Function(bool?) onSelectAll;
  final Function(String) onCategoryTap;
  final bool isTablet;

  const _ProductSelectionContainer({
    required this.products,
    required this.selectedCategories,
    required this.selectAll,
    required this.onSearch,
    required this.onSelectAll,
    required this.onCategoryTap,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffe8e6ea)),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(isTablet),
          SizedBox(height: 20.h),
          ReusableSearchBox(
            searchHint: 'Search Product',
            searchBoxHeight: isTablet ? 57.h : 47.h,
            onSearchQuery: onSearch,
            onSearchTap: onSearch,
          ),
          SizedBox(height: 15.h),
          if (products.isNotEmpty) _buildSelectAllOption(isTablet),
          SizedBox(height: 10.h),
          _buildProductList(isTablet),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            color: AppColor.pinkButton.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Center(
            child: ReusableImage(
              assetsImageName: PngImages.catalog,
              reusableImageType: ReusableImageType.Assets,
              width: 30.w,
              height: 30.w,
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: ReusableText(
            text: "Add Products From Library",
            maxLines: 4,
            fontFamily: AppFont.poppins,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildSelectAllOption(bool isTablet) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          width: isTablet ? 28.w : 20.w,
          height: isTablet ? 28.w : 20.w,
          child: Checkbox(
            value: selectAll,
            side: BorderSide(
              width: 1.w,
              color: AppColor.pinkButton,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
            activeColor: AppColor.pinkButton,
            onChanged: onSelectAll,
          ),
        ),
        SizedBox(width: 8.w),
        ReusableText(
          text: "Select All",
          fontSize: isTablet ? 16.sp : 14.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
          color: AppColor.pinkButton,
        ),
      ],
    );
  }

  Widget _buildProductList(bool isTablet) {
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40.h),
            ReusableEmptyBox(
              productTitle: 'No Product Found',
            )
          ],
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      separatorBuilder: (context, index) => Divider(
        height: 1.h,
        color: Colors.grey[200],
        thickness: 1,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        final categoryName =
            product.gender?.categories?.firstOrNull?.name ?? 'Uncategorized';
        final imageUrl = product.productImage ?? '';
        final isSelected = selectedCategories.contains(categoryName);
        return InkWell(
          onTap: () => onCategoryTap(categoryName),
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Row(
              children: [
                // Product Image
                Container(
                  width: isTablet ? 70.w : 60.w,
                  height: isTablet ? 70.h : 60.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: Colors.grey[100],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: imageUrl.isNotEmpty
                        ? ReusableImage(
                            imageUrl: imageUrl,
                            reusableImageType: ReusableImageType.Network,
                            width: 60.w,
                            height: 60.h,
                            boxFit: BoxFit.contain,
                            placeholder: PngImages.DEFAULT_IMAGE,
                          )
                        : Center(
                            child: ReusableImage(
                              assetsImageName: PngImages.DEFAULT_IMAGE,
                              reusableImageType: ReusableImageType.Assets,
                              width: 120.w,
                              height: 80.h,
                            ),
                          ),
                  ),
                ),
                SizedBox(width: 16.w),
                // Product Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: categoryName,
                        fontSize: isTablet ? 18.w : 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                      ),
                      SizedBox(height: 4.h),
                      if (product.gender?.name != null)
                        ReusableText(
                          text: product.gender!.name!,
                          fontSize: isTablet ? 14.sp : 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[600],
                          fontFamily: AppFont.poppins,
                        ),
                    ],
                  ),
                ),
                // Selection Checkbox
                SizedBox(
                  width: isTablet ? 30.w : 24.w,
                  height: isTablet ? 30.w : 24.w,
                  child: Checkbox(
                    value: isSelected,
                    side: BorderSide(
                      width: 1.w,
                      color: AppColor.pinkButton,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    activeColor: AppColor.pinkButton,
                    onChanged: (value) => onCategoryTap(categoryName),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
