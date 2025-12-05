import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_request.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/product_style_tree_view.dart';
import 'package:lovoj/quick_order_setup/widget/product_sub_style_item.dart';
import 'package:lovoj/quick_order_setup/widget/style_add_dailoge.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

part '../../../widget/product_draggable_item.dart';

class QuickOrderSetupLibraryProductAdd extends HookWidget with ValidationMixin {
  final String category;
  final String gender;

  const QuickOrderSetupLibraryProductAdd({
    super.key,
    required this.category,
    required this.gender,
  });

  @override
  Widget build(BuildContext context) {
    final _image = useState<String>('');
    final _productName = useTextEditingController();
    final _product = useState<QuickOrderSetupGetProductResponse>(
      QuickOrderSetupGetProductResponse(),
    );
    final _ownedStyles = useState<List<ProductSubcategory>>([]);
    final _formKey = useFormKey();
    final tablet = useListenable(isTablet);
    // Initialize data when widget is built
    useEffect(() {
      _initializeData(context);
      return () {};
    }, []);

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      appBar: _buildAppBar(context, tablet.value),
      body: SafeArea(
        child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
          listener: (context, state) =>
              _handleStateChanges(context, state, _product, _ownedStyles, _image, _productName),
          builder: (context, state) =>
              _buildContent(context, state, _product, _ownedStyles, _image, _productName, _formKey, tablet.value),
        ),
      ),
    );
  }

  void _initializeData(BuildContext context) {
    BlocProvider.of<QuickOrderSetupBloc>(context).add(
      QuickOrderSetupStylesEvent(
        gender: gender,
        category: category,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, bool isTablet) {
    return ReusableAppBar(
      centerTitle: false,
      title: ReusableText(
        text: "$gender/$category",
        textStyle: TextStyle(
          fontSize: isTablet ? 18.sp : 16.sp,
          color: Colors.black,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w600,
        ),
      ),
      leading: ReusablebackButton(),
      actions: [
        _buildActionButton(
          icon: SvgImages.home_outlined,
          isTablet: isTablet,
          onTap: () => _navigateToHome(context),
        ),
        SizedBox(width: 10.w),
        _buildActionButton(
          icon: SvgImages.drawerSettings,
          isTablet: isTablet,
          onTap: () => _navigateToSettings(context),
        ),
        SizedBox(width: 20.w),
      ],
    );
  }

  Widget _buildActionButton({
    required String icon,
    required VoidCallback onTap,
    isTablet,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isTablet ? 20.w : 18.w,
        child: ReusableSvg(
          imageName: icon,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  void _navigateToHome(BuildContext context) {
    context.pop();
    context.pop();
    context.pop();
    context.pop();
    BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
  }

  void _navigateToSettings(BuildContext context) {
    context.pop();
    context.pop();
    context.pop();
    context.pop();
  }

  void _handleStateChanges(
    BuildContext context,
    QuickOrderSetupState state,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    ValueNotifier<String> image,
    TextEditingController productName,
  ) {
    if (state is QuickOrderSetupStylesState && state.styles.data != null) {
      _handleStylesState(context, state, product, image, productName);
    } else if (state is QuickOrderSetupGetProductState &&
        state.products.data != null &&
        state.products.data!.isNotEmpty) {
      _handleGetProductState(context, state, product, ownedStyles);
    } else if (ownedStyles.value.isEmpty && product.value.data != null && product.value.data!.isNotEmpty) {
      _initializeOwnedStyles(product, ownedStyles);
    }
  }

  void _handleStylesState(
    BuildContext context,
    QuickOrderSetupStylesState state,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<String> image,
    TextEditingController productName,
  ) {
    product.value = state.styles;
    // Ensure all flags are initialized properly
    if (product.value.data != null && product.value.data!.isNotEmpty) {
      for (ProductSubcategory subcategory in product.value.data!.first.gender?.categories?.first.subcategories ?? []) {
        // Set only first style as default if none are marked as default
        bool hasDefault = false;
        for (ProductStyle style in subcategory.styles ?? []) {
          if (style.flag == true) {
            hasDefault = true;
            break;
          }
        }

        if (!hasDefault && subcategory.styles != null && subcategory.styles!.isNotEmpty) {
          subcategory.styles!.first.flag = true;
        }
      }
    }
    product.notifyListeners();

    productName.text = state.styles.data?[0].gender?.categories?[0].name ?? '';
    image.value = state.styles.data?[0].productImage ?? '';
    image.notifyListeners();

    BlocProvider.of<QuickOrderSetupBloc>(context).add(
      QuickOrderSetupGetProductEvent(
        storeId: context.read<GlobalDataCubit>().loginModel?.user?.storeId ?? '',
        own: false,
        showMessage: false,
        categoryName: category,
        genderName: gender,
      ),
    );
  }

  void _handleGetProductState(
    BuildContext context,
    QuickOrderSetupGetProductState state,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    final index = state.products.data?.indexWhere((e) => e.gender?.categories?[0].name == category) ?? -1;
    if (index != -1 && product.value.data != null) {
      _updateOwnedStyles(state, index, product, ownedStyles);
    }
  }

  void _updateOwnedStyles(
    QuickOrderSetupGetProductState state,
    int index,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    // Create a deep copy of owned styles to avoid reference issues
    ownedStyles.value = state.products.data?[index].gender?.categories?[0].subcategories
            ?.map((e) => ProductSubcategory.fromJson(e.toJson()))
            .toList() ??
        [];

    // Make sure each subcategory in ownedStyles has at least one default style
    for (var subcategory in ownedStyles.value) {
      bool hasDefault = false;
      for (var style in subcategory.styles ?? []) {
        if (style.flag == true) {
          hasDefault = true;
          break;
        }
      }
      if (!hasDefault && subcategory.styles != null && subcategory.styles!.isNotEmpty) {
        subcategory.styles!.first.flag = true;
      }
    }

    // Update product's subcategories with owned styles
    if (product.value.data != null && product.value.data!.isNotEmpty) {
      final productSubcategories = product.value.data?[0].gender?.categories?[0].subcategories;

      if (productSubcategories != null) {
        for (var i = 0; i < productSubcategories.length; i++) {
          final productSubcat = productSubcategories[i];

          // Find matching subcategory in owned styles
          final ownedSubcatIndex =
              ownedStyles.value.indexWhere((e) => e.name?.toLowerCase() == productSubcat.name?.toLowerCase());

          if (ownedSubcatIndex != -1) {
            // For each owned style, check if it exists in product styles
            for (final ownedStyle in ownedStyles.value[ownedSubcatIndex].styles ?? []) {
              final existsInProduct = productSubcat.styles?.any(
                      (prodStyle) => prodStyle.catStyleName?.toLowerCase() == ownedStyle.catStyleName?.toLowerCase()) ??
                  false;

              // If style doesn't exist in product, add it
              if (!existsInProduct) {
                productSubcat.styles?.add(
                  ProductStyle(
                    catStyleName: ownedStyle.catStyleName,
                    catStyleNumber: ownedStyle.catStyleNumber,
                    styleImage: ownedStyle.styleImage,
                    flag: ownedStyle.flag,
                    id: 'new',
                  ),
                );
              } else {
                // If style exists, update its flag
                final styleIndex = productSubcat.styles?.indexWhere((prodStyle) =>
                        prodStyle.catStyleName?.toLowerCase() == ownedStyle.catStyleName?.toLowerCase()) ??
                    -1;

                if (styleIndex != -1) {
                  productSubcat.styles?[styleIndex].flag = ownedStyle.flag;
                }
              }
            }
          }
        }
      }
    }

    ownedStyles.notifyListeners();
    product.notifyListeners();
  }

  void _initializeOwnedStyles(
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    // Create deep copies of subcategories to avoid reference issues
    ownedStyles.value = product.value.data?[0].gender?.categories?[0].subcategories
            ?.map((e) => ProductSubcategory.fromJson(e.toJson()))
            .toList() ??
        [];

    // Ensure each subcategory has a default style
    for (var subcategory in ownedStyles.value) {
      bool hasDefault = false;
      for (var style in subcategory.styles ?? []) {
        if (style.flag == true) {
          hasDefault = true;
          break;
        }
      }
      if (!hasDefault && subcategory.styles != null && subcategory.styles!.isNotEmpty) {
        subcategory.styles!.first.flag = true;
      }
    }

    ownedStyles.notifyListeners();
  }

  Widget _buildContent(
    BuildContext context,
    QuickOrderSetupState state,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    ValueNotifier<String> image,
    TextEditingController productName,
    GlobalKey<FormState> formKey,
    bool isTablet,
  ) {
    if (state is QuickOrderSetupProductLoadingState) {
      return _buildLoadingIndicator();
    } else if (product.value.data != null && product.value.data!.isNotEmpty) {
      return _buildProductForm(context, state, product, ownedStyles, image, productName, formKey, isTablet);
    } else {
      return _buildNoProductAvailable();
    }
  }

  Widget _buildLoadingIndicator() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColor.pinkButton,
      ),
    );
  }

  Widget _buildNoProductAvailable() {
    return Center(
      child: ReusableText(
        text: "No Product Available For This Category",
        fontSize: 14.sp,
        fontFamily: AppFont.poppins,
        fontWeight: FontWeight.w400,
        color: Colors.black,
      ),
    );
  }

  Widget _buildProductForm(
    BuildContext context,
    QuickOrderSetupState state,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    ValueNotifier<String> image,
    TextEditingController productName,
    GlobalKey<FormState> formKey,
    bool isTablet,
  ) {
    return SingleChildScrollView(
      primary: true,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 20.h,
        ),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProductNameField(productName, isTablet),
              SizedBox(height: 20.h),
              _buildProductImageSection(image, isTablet),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStyleDetailsSection(isTablet),
                  _dragText(),
                ],
              ),
              SizedBox(height: 20.h),
              _buildSubStyleList(product, ownedStyles, context),
              SizedBox(height: 30.h),
              if (product.value.data != null && product.value.data!.isNotEmpty) ...[
                _buildSubmitButton(context, state, product, ownedStyles),
                SizedBox(height: 30.h),
                _buildTreeViewButton(context, product, ownedStyles),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductNameField(TextEditingController controller, bool isTablet) {
    return ReusableTextField(
      textFormFiledHeight: isTablet ? 56.h : 52.h,
      isLabelExcluded: true,
      controller: controller,
      validator: (p0) => isEmptyText(text: p0),
      readOnly: true,
      excludedLabelText: 'Product Name',
      excludedLabelStyle: TextStyle(
        fontSize: isTablet ? 16.sp : 14.sp,
        color: Colors.black,
        fontFamily: AppFont.poppins,
        fontWeight: FontWeight.w500,
      ),
      isRequired: true,
      boderRadius: 6.w,
      hintText: 'Enter Product Name',
      hintColor: const Color(0xff747474),
      focusedBorderColor: AppColor.pinkButton,
      color: Colors.black.withValues(alpha: 0.3),
      onChanged: (value) {},
    );
  }

  Widget _buildProductImageSection(ValueNotifier<String> image, bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: "Product Image ",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textStyle: TextStyle(
            fontSize: isTablet ? 16.sp : 14.sp,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontFamily: AppFont.poppins,
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.maxFinite,
          height: isTablet ? 346.h : 246.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6.w),
            border: Border.all(
              width: 0.8.w,
              color: Colors.black.withValues(alpha: 0.3),
            ),
          ),
          child: image.value.isEmpty ? _buildEmptyImagePlaceholder() : _buildProductImage(image.value, isTablet),
        ),
      ],
    );
  }

  Widget _buildEmptyImagePlaceholder() {
    return GestureDetector(
      onTap: () {},
      child: Center(
        child: ReusableSvg(
          imageName: SvgImages.camera,
          width: 72.w,
          height: 72.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProductImage(String imageUrl, bool isTablet) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.w),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
        ),
        child: ReusableImage(
          imageUrl: imageUrl,
          reusableImageType: ReusableImageType.Network,
          boxFit: BoxFit.contain,
          width: double.maxFinite,
          height: isTablet ? 346.h : 246.h,
          gaplessPlayback: true,
        ),
      ),
    );
  }

  Widget _buildStyleDetailsSection(bool isTablet) {
    return ReusableText(
      text: "Style Details",
      fontSize: isTablet ? 16.sp : 14.sp,
      color: Colors.black,
      fontWeight: FontWeight.w500,
      fontFamily: AppFont.poppins,
    );
  }

  Widget _dragText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        ReusableText(
          text: ":: ",
          fontSize: 14.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w700,
          fontFamily: AppFont.poppins,
        ),
        ReusableText(
          text: "Drag to Re-order",
          fontSize: 12.sp,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
          fontFamily: AppFont.poppins,
        ),
      ],
    );
  }

  Widget _buildSubStyleList(
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    BuildContext context,
  ) {
    final subcategories = product.value.data?[0].gender?.categories?[0].subcategories ?? [];

    return ReorderableListView.builder(
      itemCount: subcategories.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      onReorder: (oldIndex, newIndex) {
        // Handle reordering logic
        if (newIndex > oldIndex) {
          newIndex -= 1;
        }

        // Update the product subcategories order
        final item = subcategories.removeAt(oldIndex);
        subcategories.insert(newIndex, item);

        // Also update ownedStyles to maintain consistency
        final existingIndex = ownedStyles.value.indexWhere(
          (e) => e.name?.trim().toLowerCase() == item.name?.trim().toLowerCase(),
        );

        if (existingIndex != -1) {
          final ownedItem = ownedStyles.value.removeAt(existingIndex);

          // Find the new position in ownedStyles that corresponds to the new position in subcategories
          int insertPos = 0;
          if (newIndex > 0) {
            final prevItemName = subcategories[newIndex - 1].name?.trim().toLowerCase();
            final prevOwnedIndex = ownedStyles.value.indexWhere(
              (e) => e.name?.trim().toLowerCase() == prevItemName,
            );
            if (prevOwnedIndex != -1) {
              insertPos = prevOwnedIndex + 1;
            }
          }

          // Make sure insertPos is within bounds
          insertPos = insertPos.clamp(0, ownedStyles.value.length);
          ownedStyles.value.insert(insertPos, ownedItem);
        }

        // Notify listeners to update the UI
        product.notifyListeners();
        ownedStyles.notifyListeners();
      },
      proxyDecorator: (child, index, animation) {
        return AnimatedBuilder(
          animation: animation,
          builder: (BuildContext context, Widget? child) {
            return Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(15.r),
              shadowColor: Colors.black.withValues(alpha: 0.2),
              color: Colors.transparent,
              child: child,
            );
          },
          child: child,
        );
      },
      itemBuilder: (context, index) {
        final item = subcategories[index];

        final existingIndex = ownedStyles.value.indexWhere(
          (e) => e.name?.trim().toLowerCase() == item.name?.trim().toLowerCase(),
        );

        return ProductSubStyleItemDraggable(
          key: ValueKey('substyle-${item.name}-$index'),
          item: item,
          existingStyle: existingIndex != -1 ? ownedStyles.value[existingIndex].styles : [],
          onCheck: (style) => _handleStyleSelection(product, ownedStyles, item, style, index),
          onStyleTap: (tapIndex) => _showSetDefaultDialog(
            context,
            product,
            ownedStyles,
            index,
            tapIndex,
            existingIndex,
          ),
          onAddNew: () => _showAddNewStyleDialog(context, product, ownedStyles, index),
          onDelete: (styleIndex) => _handleStyleDeletion(
            product,
            ownedStyles,
            index,
            styleIndex,
          ),
        );
      },
    );
  }

  void _handleStyleSelection(
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    ProductSubcategory item,
    List<ProductStyle>? styles,
    int productCategoryIndex,
  ) {
    if (styles == null) return;

    final chosenIndex = ownedStyles.value.indexWhere(
      (e) => e.name?.toLowerCase() == item.name?.toLowerCase(),
    );

    // If no styles are selected, reset all flags
    if (styles.isEmpty) {
      for (var style in item.styles ?? []) {
        style.flag = false;
      }

      // Remove this subcategory from owned styles if no styles selected
      if (chosenIndex != -1) {
        ownedStyles.value.removeAt(chosenIndex);
        ownedStyles.notifyListeners();
      }

      // Keep product and owned styles in sync
      _syncProductWithOwnedStyles(product, ownedStyles);
      return;
    }

    // Create a new subcategory or update existing one
    if (chosenIndex == -1) {
      // Set a default style if none is selected
      bool hasDefault = false;
      for (var style in styles) {
        if (style.flag == true) {
          hasDefault = true;
          break;
        }
      }
      if (!hasDefault && styles.isNotEmpty) {
        styles.first.flag = true;
      }

      ownedStyles.value.add(
        ProductSubcategory(
          name: item.name,
          subCatImage: item.subCatImage,
          subCatNumber: item.subCatNumber,
          styles: styles,
        ),
      );
    } else {
      // When updating existing subcategory
      bool hasDefault = false;
      for (var style in styles) {
        if (style.flag == true) {
          hasDefault = true;
          break;
        }
      }
      if (!hasDefault && styles.isNotEmpty) {
        styles.first.flag = true;
      }

      ownedStyles.value[chosenIndex] = ProductSubcategory(
        styles: styles,
        name: item.name,
        subCatImage: item.subCatImage,
        subCatNumber: item.subCatNumber,
      );
    }

    ownedStyles.notifyListeners();

    // Update corresponding product styles to match owned styles
    _syncProductWithOwnedStyles(product, ownedStyles);
  }

  void _syncProductWithOwnedStyles(
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    if (product.value.data == null || product.value.data!.isEmpty) return;

    final productSubcategories = product.value.data![0].gender?.categories?[0].subcategories;
    if (productSubcategories == null) return;

    // For each product subcategory
    for (var i = 0; i < productSubcategories.length; i++) {
      final productSubcat = productSubcategories[i];

      // Find matching subcategory in owned styles
      final ownedSubcatIndex =
          ownedStyles.value.indexWhere((e) => e.name?.toLowerCase() == productSubcat.name?.toLowerCase());

      // If this subcategory isn't in owned styles, reset its flags
      if (ownedSubcatIndex == -1) {
        for (var style in productSubcat.styles ?? []) {
          style.flag = false;
        }
        continue;
      }

      // Update style flags in product based on owned styles
      final ownedSubcat = ownedStyles.value[ownedSubcatIndex];

      for (var prodStyle in productSubcat.styles ?? []) {
        final ownedStyleIndex = ownedSubcat.styles
                ?.indexWhere((style) => style.catStyleName?.toLowerCase() == prodStyle.catStyleName?.toLowerCase()) ??
            -1;

        // If style exists in owned styles, match its flag
        if (ownedStyleIndex != -1) {
          prodStyle.flag = ownedSubcat.styles![ownedStyleIndex].flag;
        } else {
          prodStyle.flag = false; // Not in owned styles
        }
      }
    }

    product.notifyListeners();
  }

  void _showSetDefaultDialog(
    BuildContext context,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    int categoryIndex,
    int styleIndex,
    int existingIndex,
  ) {
    ReusableDailog(
      context: context,
      alertTitle: ReusableText(
        text: "Set Default",
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        fontFamily: AppFont.poppins,
      ),
      alertContent: ReusableText(
        text: "Are you sure you want set this Style as Default",
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        fontFamily: AppFont.poppins,
        maxLines: 4,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      alertActions: [
        ReusableButton(
          width: 120.w,
          hight: 45.h,
          onPressed: () => _setDefaultStyle(
            context,
            product,
            ownedStyles,
            categoryIndex,
            styleIndex,
            existingIndex,
          ),
          text: "Yes",
        ),
        ReusableButton(
          width: 120.w,
          hight: 45.h,
          buttonBackgroundColor: Colors.white,
          borderSideColor: AppColor.pinkButton,
          textColor: AppColor.pinkButton,
          onPressed: () => Navigator.pop(context),
          text: "No",
        ),
      ],
    ).alert();
  }

  void _setDefaultStyle(
    BuildContext context,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    int categoryIndex,
    int styleIndex,
    int existingIndex,
  ) {
    final selectedStyle =
        product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex].styles?[styleIndex];
    if (selectedStyle == null) {
      Navigator.pop(context);
      return;
    }

    // First, ensure this style is part of owned styles
    if (existingIndex == -1) {
      // Create new subcategory in owned styles
      final subcategory = product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex];
      if (subcategory != null) {
        // Add this subcategory to owned styles with just the selected style
        ownedStyles.value.add(
          ProductSubcategory(
            name: subcategory.name,
            subCatImage: subcategory.subCatImage,
            subCatNumber: subcategory.subCatNumber,
            styles: [
              ProductStyle(
                catStyleName: selectedStyle.catStyleName,
                catStyleNumber: selectedStyle.catStyleNumber,
                styleImage: selectedStyle.styleImage,
                flag: true, // Set as default
                id: selectedStyle.id ?? 'new',
              )
            ],
          ),
        );
        existingIndex = ownedStyles.value.length - 1;
      }
    } else {
      // Subcategory exists in owned styles
      final styleExists = ownedStyles.value[existingIndex].styles
              ?.any((s) => s.catStyleName?.toLowerCase() == selectedStyle.catStyleName?.toLowerCase()) ??
          false;

      if (!styleExists) {
        // Add style to existing subcategory
        ownedStyles.value[existingIndex].styles?.add(
          ProductStyle(
            catStyleName: selectedStyle.catStyleName,
            catStyleNumber: selectedStyle.catStyleNumber,
            styleImage: selectedStyle.styleImage,
            flag: true, // Set as default
            id: selectedStyle.id ?? 'new',
          ),
        );
      }
    }

    // Reset all flags in owned styles
    if (existingIndex != -1) {
      for (ProductStyle style in ownedStyles.value[existingIndex].styles ?? []) {
        style.flag = style.catStyleName?.toLowerCase() == selectedStyle.catStyleName?.toLowerCase();
      }
    }

    // Reset all flags in product styles for this subcategory
    for (ProductStyle style
        in product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex].styles ?? []) {
      style.flag = style.catStyleName?.toLowerCase() == selectedStyle.catStyleName?.toLowerCase();
    }

    ownedStyles.notifyListeners();
    product.notifyListeners();

    Navigator.pop(context);
  }

  void _showAddNewStyleDialog(
    BuildContext context,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    int categoryIndex,
  ) {
    ReusableStyleAdd(
      context: context,
      isSubStyle: true,
      imageitle: 'Sub Style',
      lable: 'Style Name',
      hinttext: 'Enter Style Name',
      styleLength: product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex].styles?.length ?? 0,
      onSave: (form) {
        // Create new style
        final newStyle = ProductStyle(
          catStyleName: form.name,
          catStyleNumber: form.subCatNumber,
          styleImage: form.subCatImage,
          flag: false, // New styles aren't default by default
          id: 'new',
        );

        // Add to product
        product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex].styles?.add(newStyle);

        // Also add to owned styles if this subcategory is already there
        final subcategoryName = product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex].name;
        final existingIndex = ownedStyles.value.indexWhere(
          (e) => e.name?.toLowerCase() == subcategoryName?.toLowerCase(),
        );

        if (existingIndex != -1) {
          // Add to existing subcategory in owned styles
          ownedStyles.value[existingIndex].styles?.add(
            ProductStyle.fromJson(newStyle.toJson()), // Create a deep copy
          );
          ownedStyles.notifyListeners();
        }

        product.notifyListeners();
      },
    ).show();
  }

  void _handleStyleDeletion(
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
    int categoryIndex,
    int styleIndex,
  ) {
    // Get references
    final subcategory = product.value.data?[0].gender?.categories?[0].subcategories?[categoryIndex];
    if (subcategory == null || subcategory.styles == null || styleIndex >= subcategory.styles!.length) {
      return;
    }

    final styleToDelete = subcategory.styles![styleIndex];
    final wasDefault = styleToDelete.flag == true;

    // Remove from product styles
    subcategory.styles!.removeAt(styleIndex);

    // If there are remaining styles and the deleted style was default, set a new default
    if (wasDefault && subcategory.styles!.isNotEmpty) {
      subcategory.styles![0].flag = true;
    }

    // Remove from owned styles
    final ownedSubcatIndex =
        ownedStyles.value.indexWhere((e) => e.name?.toLowerCase() == subcategory.name?.toLowerCase());

    if (ownedSubcatIndex != -1) {
      final ownedstyles = ownedStyles.value[ownedSubcatIndex].styles;
      if (ownedstyles != null) {
        // Find matching style in owned styles
        final ownedStyleIndex = ownedstyles
            .indexWhere((style) => style.catStyleName?.toLowerCase() == styleToDelete.catStyleName?.toLowerCase());

        if (ownedStyleIndex != -1) {
          // Remove the style
          ownedstyles.removeAt(ownedStyleIndex);

          // If this was the default and there are remaining styles, set a new default
          if (wasDefault && ownedstyles.isNotEmpty) {
            ownedstyles[0].flag = true;
          }

          // If no styles left, remove the subcategory from owned styles
          if (ownedstyles.isEmpty) {
            ownedStyles.value.removeAt(ownedSubcatIndex);
          }
        }
      }
    }

    product.notifyListeners();
    ownedStyles.notifyListeners();
  }

  Widget _buildSubmitButton(
    BuildContext context,
    QuickOrderSetupState state,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    return Center(
      child: ReusableButton(
        width: 137.w,
        hight: 50.h,
        isLoading: state is QuickOrderSetupLoadingState,
        onPressed: () => _submitProduct(context, product, ownedStyles),
        text: "Submit",
      ),
    );
  }

  void _submitProduct(
    BuildContext context,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    // Validate that each subcategory in owned styles has a default style
    for (var subcategory in ownedStyles.value) {
      bool hasDefault = false;
      for (var style in subcategory.styles ?? []) {
        if (style.flag == true) {
          hasDefault = true;
          break;
        }
      }

      if (!hasDefault && (subcategory.styles?.isNotEmpty ?? false)) {
        ReusableSnackbar(
          message: "Please set a default style for ${subcategory.name}",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
    }

    // Prepare request data
    final QuickOrderSetupProductRequest request = QuickOrderSetupProductRequest(
      isOwn: false,
      name: product.value.data![0].name,
      productNumber: product.value.data![0].productNumber,
      productImage: product.value.data![0].productImage,
      gender: Gender(
        name: product.value.data![0].gender!.name,
        categories: [
          Category(
            name: product.value.data![0].gender!.categories![0].name,
            subcategories: ownedStyles.value
                .map(
                  (e) => Subcategory(
                    name: e.name,
                    styles: e.styles
                            ?.map((s) => Style(
                                  catStyleName: s.catStyleName,
                                  catStyleNumber: s.catStyleNumber,
                                  flag: s.flag ?? false,
                                  styleImage: s.styleImage,
                                ))
                            .toList() ??
                        [],
                    subCatImage: e.subCatImage,
                    subCatNumber: e.subCatNumber,
                  ),
                )
                .toList(),
          )
        ],
      ),
    );

    // Submit request
    BlocProvider.of<QuickOrderSetupBloc>(context).add(
      QuickOrderSetupAddProductEvent(request: request, context: context),
    );
  }

  Widget _buildTreeViewButton(
    BuildContext context,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    return Container(
      width: double.maxFinite,
      alignment: Alignment.center,
      child: ReusableButton(
        isBoxDecoration: true,
        buttonBackgroundColor: Colors.white,
        boxShadowColor: Color.fromARGB(30, 246, 3, 208),
        textColor: AppColor.pinkButton,
        elevation: WidgetStatePropertyAll(0),
        onPressed: () => _navigateToTreeView(context, product, ownedStyles),
        width: 137.w,
        text: 'Tree View',
      ),
    );
  }

  void _navigateToTreeView(
    BuildContext context,
    ValueNotifier<QuickOrderSetupGetProductResponse> product,
    ValueNotifier<List<ProductSubcategory>> ownedStyles,
  ) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) =>
          LibraryProductStyleTree(ownedStyles.value, product.value.data![0].gender!.categories![0].name ?? ''),
    ));
  }
}
