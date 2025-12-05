import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/reusable_empty_product/reusabel_product_search.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart';
import 'package:lovoj/quick_order/model/quick_product/quick_order_add_product.dart';
import 'package:lovoj/quick_order/model/quick_product/quick_order_product_update.dart';
import 'package:lovoj/quick_order/model/quick_product/add_product_reponse.dart' as AddResp;
import 'package:lovoj/quick_order/repo/quick_order_product_repo.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product/product_item_box.dart';
import 'package:lovoj/quick_order/widget/product/product_search_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class QuickProduct extends HookWidget {
  QuickProduct();

  @override
  Widget build(BuildContext context) {
    final productName = useTextEditingController();
    final filterList = useState<List<Datum>>([]);
    final productList = useState<List<OrderProduct>>([]);
    final listBlocs = useState<List<QuickOrderBloc>>([]);
    final showSearchWidget = useState<bool>(true);
    final hasSearched = useState<bool>(false);
    final isEditingMode = useState<bool>(false);
      final tablet = useListenable(isTablet);
    final scrollController = useScrollController();

    // Cache frequently accessed values
    final globalDataCubit = useMemoized(() => context.read<GlobalDataCubit>(), []);
    final storeId = useMemoized(() => globalDataCubit.loginModel?.user?.storeId, []);
    final quickOrderBloc = useMemoized(() => BlocProvider.of<QuickOrderBloc>(context), []);

    void _showAddDialog() {
      final nameController = TextEditingController();
      bool isLoading = false;
      bool isFormValid = false;
      
      // Validate form on text change
      void validateForm() {
        isFormValid = nameController.text.trim().length >= 3;
      }
      
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          return StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                title: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: AppColor.pinkButton.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.add_business,
                        color: AppColor.pinkButton,
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ReusableText(
                        text: 'Add New Product',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ],
                ),
                content: Container(
                  width: 400.w,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: 'Enter product details to add it to your store catalog.',
                        fontSize: 14.sp,
                        color: Colors.grey[600],
                        fontFamily: AppFont.poppins,
                      ),
                      SizedBox(height: 20.h),
                      ReusableText(
                        text: 'Product Name *',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                      SizedBox(height: 8.h),
                      TextField(
                        controller: nameController,
                        onChanged: (value) {
                          validateForm();
                          setState(() {});
                        },
                        enabled: !isLoading,
                        maxLength: 50,
                        decoration: InputDecoration(
                          hintText: 'e.g., Men\'s Formal Shirt, Women\'s Dress',
                          hintStyle: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 14.sp,
                            fontFamily: AppFont.poppins,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: Colors.grey[300]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: AppColor.pinkButton, width: 2),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: Colors.red[300]!),
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                          suffixIcon: nameController.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(Icons.clear, color: Colors.grey[400]),
                                  onPressed: () {
                                    nameController.clear();
                                    validateForm();
                                    setState(() {});
                                  },
                                )
                              : null,
                        ),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(
                            nameController.text.length >= 3 
                                ? Icons.check_circle 
                                : Icons.info_outline,
                            color: nameController.text.length >= 3 
                                ? Colors.green 
                                : Colors.orange,
                            size: 16.sp,
                          ),
                          SizedBox(width: 8.w),
                          ReusableText(
                            text: nameController.text.length >= 3 
                                ? 'Product name looks good!' 
                                : 'Minimum 3 characters required',
                            fontSize: 12.sp,
                            color: nameController.text.length >= 3 
                                ? Colors.green 
                                : Colors.orange,
                            fontFamily: AppFont.poppins,
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: Colors.blue[200]!),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.blue[600],
                              size: 16.sp,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: ReusableText(
                                text: 'This product will be added to your store catalog and can be used in future orders.',
                                fontSize: 12.sp,
                                color: Colors.blue[700],
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: isLoading ? null : () {
                      Navigator.of(ctx).pop();
                    },
                    child: ReusableText(
                      text: 'Cancel',
                      fontSize: 16.sp,
                      color: Colors.grey[600],
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  ElevatedButton(
                    onPressed: (isFormValid && !isLoading) ? () async {
                      final value = nameController.text.trim();
                      if (value.isNotEmpty) {
                        isLoading = true;
                        setState(() {});
                        
                        try {
                          final repo = sl<QuickOrderProductRepo>();
                          final result = await repo.addProduct(name: value);
                          
                          result.when(
                            success: (data) {
                              Navigator.of(ctx).pop();
                              ReusableSnackbar(
                                message: '✅ Product "${value}" added successfully!',
                                isDefault: false,
                              ).showSnackMessage();

                              try {
                                // Map response to OrderProduct inline to avoid forward reference issues
                                final parsed = AddResp.QuickOrderAddProductResponse.fromJson(data);
                                final apiProd = (parsed.updatedCustomerProduct?.product != null &&
                                        parsed.updatedCustomerProduct!.product!.isNotEmpty)
                                    ? parsed.updatedCustomerProduct!.product!.first
                                    : null;
                                if (apiProd != null) {
                                  final mappedStyles = <OrderProductStyle>[];
                                  for (final c in apiProd.categories ?? const <AddResp.Category>[]) {
                                    for (final s in c.styles ?? const <AddResp.Style>[]) {
                                      mappedStyles.add(
                                        OrderProductStyle(
                                          styleCategory: c.name,
                                          styleImage: s.styleImage,
                                          styleName: s.styleName,
                                          styleNumber: s.styleType ?? s.id,
                                        ),
                                      );
                                    }
                                  }
                                  final newOrderProduct = OrderProduct(
                                    id: 'new',
                                    productName: apiProd.name,
                                    productImage: null,
                                    productNumber: "${productList.value.length + 1}",
                                    orderProductStyles: mappedStyles,
                                    isSelf: true,
                                    gender: apiProd.gender,
                                    category: (apiProd.categories?.isNotEmpty ?? false) ? apiProd.categories!.first.name : apiProd.name,
                                    fabricImage: apiProd.fabricImage,
                                    fabricName: apiProd.fabricName,
                                    fabricMaterial: apiProd.fabricMaterial,
                                    fabDashNUmber: apiProd.fabDashNumber,
                                    fabricQuantiy: apiProd.fabricQuantity,
                                    quanityType: apiProd.quantityType,
                                  );
                                  final _pl = List<OrderProduct>.from(productList.value);
                                  _pl.insert(0, newOrderProduct);
                                  productList.value = _pl;
                                  final _bl = List<QuickOrderBloc>.from(listBlocs.value);
                                  _bl.insert(0, sl<QuickOrderBloc>());
                                  listBlocs.value = _bl;

                                  // Clear search and show product editor like a tapped item
                                  filterList.value = [];
                                  productName.clear();
                                  hasSearched.value = false;
                                  showSearchWidget.value = false;
                                  isEditingMode.value = true; // lock into editor view
                                } else {
                                  // Fallback: build a minimal product from the entered name and open editor
                                  final newOrderProduct = OrderProduct(
                                    id: 'new',
                                    productName: value,
                                    productImage: null,
                                    productNumber: "${productList.value.length + 1}",
                                    orderProductStyles: <OrderProductStyle>[],
                                    isSelf: true,
                                    gender: null,
                                    category: value,
                                  );
                                  final _pl = List<OrderProduct>.from(productList.value);
                                  _pl.insert(0, newOrderProduct);
                                  productList.value = _pl;
                                  final _bl = List<QuickOrderBloc>.from(listBlocs.value);
                                  _bl.insert(0, sl<QuickOrderBloc>());
                                  listBlocs.value = _bl;

                                  filterList.value = [];
                                  productName.clear();
                                  hasSearched.value = false;
                                  showSearchWidget.value = false;
                                  isEditingMode.value = true;
                                }
                              } catch (_) {
                                // On parse issues, still refresh
                                if (storeId != null) {
                                  quickOrderBloc.add(QuickOrderGetAllProductEvent(storeId: storeId));
                                }
                              }
                            },
                            failure: (error) {
                              ReusableSnackbar(
                                message: '❌ Failed to add product. Please try again.',
                                isError: true,
                                isDefault: false,
                              ).showSnackMessage();
                            },
                            noInterNet: () {
                              ReusableSnackbar(
                                message: '🌐 No internet connection. Please check your network.',
                                isError: true,
                                isDefault: false,
                              ).showSnackMessage();
                            },
                          );
                        } catch (e) {
                          ReusableSnackbar(
                            message: '⚠️ Error: ${e.toString()}',
                            isError: true,
                            isDefault: false,
                          ).showSnackMessage();
                        } finally {
                          isLoading = false;
                          setState(() {});
                        }
                      }
                    } : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.pinkButton,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                    ),
                    child: isLoading
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 16.w,
                                height: 16.h,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              ReusableText(
                                text: 'Adding...',
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontFamily: AppFont.poppins,
                              ),
                            ],
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add, size: 18.sp),
                              SizedBox(width: 8.w),
                              ReusableText(
                                text: 'Add Product',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                fontFamily: AppFont.poppins,
                              ),
                            ],
                          ),
                  ),
                ],
              );
            },
          );
        },
      );
    }

    useEffect(() {
      if (storeId != null && productList.value.isEmpty) {
        quickOrderBloc.add(QuickOrderGetAllProductEvent(storeId: storeId));
      }

      final existingProducts = QuickOrderFormState().order.value.orderProduct;
      if (existingProducts != null && existingProducts.isNotEmpty) {
        productList.value = List.from(existingProducts);
        listBlocs.value = List.generate(productList.value.length, (index) => sl<QuickOrderBloc>());
        showSearchWidget.value = false;
      }

      return () {
        for (final bloc in listBlocs.value) {
          bloc.close();
        }
      };
    }, []);

    bool isProductListValid(List<OrderProduct> products) {
      return products.isNotEmpty &&
          products.every((product) {
            debugPrint("Fabric Dash nUmve ${product.fabDashNUmber}");
            return (product.isSelf == true &&
                    product.fabricName?.isNotEmpty == true &&
                    product.fabricQuantiy?.isNotEmpty == true &&
                    product.fabricImage?.isNotEmpty == true &&
                    product.fabDashNUmber != null) ||
                (product.isSelf == false &&
                    product.customerfabricQuantiy?.isNotEmpty == true &&
                    product.customerOwnFabricImage?.isNotEmpty == true);
          });
    }

    final isButtonValid = useMemoized(() {
      return productList.value.isNotEmpty &&
          productList.value
              .every((e) => (e.fabricQuantiy?.isNotEmpty == true) || (e.customerfabricQuantiy?.isNotEmpty == true));
    }, [productList.value]);

    void performSearch(String query) {
      // Any search interaction exits editor mode
      isEditingMode.value = false;
      if (query.isNotEmpty && storeId != null) {
        hasSearched.value = true;
        quickOrderBloc.add(QuickOrderProductSearchEvent(
          storeid: storeId,
          query: query,
        ));
        showSearchWidget.value = true;
      } else {
        hasSearched.value = false;
        filterList.value = [];
        if (storeId != null) {
          quickOrderBloc.add(QuickOrderGetAllProductEvent(storeId: storeId));
        }
        showSearchWidget.value = productList.value.isEmpty;
      }
    }


    List<ProductUpdateCategory> _mapToProductUpdateCategories(List<OrderProductStyle>? styles) {
      return styles
              ?.map((item) => ProductUpdateCategory(
                    name: item.styleCategory,
                    styles: [
                      UpdatedStyle(
                        styleImage: item.styleImage,
                        styleName: item.styleName,
                        styleType: item.styleName,
                      )
                    ],
                  ))
              .toList() ??
          [];
    }

    List<AddCategory> _mapToAddCategories(List<OrderProductStyle>? styles) {
      return styles
              ?.map((item) => AddCategory(
                    name: item.styleCategory,
                    styles: [
                      AddStyle(
                        styleImage: item.styleImage,
                        styleName: item.styleName,
                        styleType: item.styleName,
                      )
                    ],
                  ))
              .toList() ??
          [];
    }

    UpdatedProduct _mapToUpdatedProduct(OrderProduct product) {
      debugPrint("Getting Measurement ${product.gender}");

      if (product.isSelf == true) {
        return UpdatedProduct(
          id: product.id,
          fabricName: product.fabricName,
          fabricImage: product.fabricImage,
          fabricQuantity: product.fabricQuantiy!,
          quantityType: product.quanityType,
          fabricMaterial: product.fabricMaterial,
          name: product.category,
          fabDashNumber: product.fabDashNUmber,
          gender: product.gender,
          categories: _mapToProductUpdateCategories(product.orderProductStyles),
        );
      } else {
        return UpdatedProduct(
          id: product.id,
          fabricName: product.customerfabricName ?? 'NA',
          customerOwnFabricImage: product.customerOwnFabricImage,
          fabricQuantity: product.customerfabricQuantiy!,
          quantityType: product.quanityType,
          fabricMaterial: product.customerfabricMaterial ?? 'NA',
          name: product.category,
          fabDashNumber: product.fabDashNUmber,
          gender: product.gender,
          categories: _mapToProductUpdateCategories(product.orderProductStyles),
        );
      }
    }

    AddProduct _mapToAddProduct(OrderProduct product, int index) {
      if (product.isSelf == true) {
        return AddProduct(
          fabricName: product.fabricName,
          fabricImage: product.fabricImage,
          fabricQuantity: product.fabricQuantiy!,
          quantityType: product.quanityType,
          fabricMaterial: product.fabricMaterial,
          name: product.category,
          productNumber: index.toString(),
          gender: product.gender,
          fabDashNumber: product.fabDashNUmber,
          categories: _mapToAddCategories(product.orderProductStyles),
          isLovojFabric: true,
        );
      } else {
        return AddProduct(
          fabricName: product.customerfabricName ?? 'NA',
          customerOwnFabricImage: product.customerOwnFabricImage,
          fabricQuantity: product.customerfabricQuantiy!,
          quantityType: product.quanityType,
          fabricMaterial: product.customerfabricMaterial ?? 'NA',
          name: product.category,
          productNumber: index.toString(),
          fabDashNumber: product.fabDashNUmber,
          gender: product.gender,
          categories: _mapToAddCategories(product.orderProductStyles),
          isLovojFabric: false,
        );
      }
    }

    void handleProductSelection(Datum selectedItem) {
      final productStyles = <OrderProductStyle>[];

      for (var sub in selectedItem.gender?.categories?[0].subcategories ?? []) {
        for (var style in sub.styles ?? []) {
          if (style.flag == true) {
            productStyles.add(OrderProductStyle(
              styleCategory: sub.name,
              styleImage: style.styleImage,
              styleName: style.catStyleName,
              styleNumber: style.catStyleNumber,
            ));
          }
        }
      }

      if (productStyles.isEmpty) {
        ReusableSnackbar(
          message: "Please Set ${selectedItem.gender?.categories?[0].name} Default Styles first",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      // Add new product
      productList.value = List.from(productList.value)
        ..add(
          OrderProduct(
            id: 'new',
            productImage: selectedItem.productImage,
            productName: selectedItem.name,
            isSelf: true,
            productNumber: selectedItem.productNumber ?? "${productList.value.length + 1}",
            orderProductStyles: productStyles,
            gender: selectedItem.gender?.name,
            category: selectedItem.gender?.categories?[0].name,
          ),
        );

      // Add corresponding bloc
      listBlocs.value = List.from(listBlocs.value)..add(sl<QuickOrderBloc>());

      // Clear search
      filterList.value = [];
      productName.clear();
      showSearchWidget.value = false;
    }

    void _removeProductAtIndex(int index) {
      listBlocs.value[index].close();

      productList.value = List.from(productList.value)..removeAt(index);
      listBlocs.value = List.from(listBlocs.value)..removeAt(index);

      if ((QuickOrderFormState().order.value.orderProduct?.length ?? 0) > index) {
        QuickOrderFormState().order.value.orderProduct?.removeAt(index);
        QuickOrderFormState().order.notifyListeners();
      }

      showSearchWidget.value = productList.value.isEmpty;
    }

    void handleProductDelete(int index) {
      final product = productList.value[index];

      if (product.id != 'new' && product.id != null) {
        final orderId = QuickOrderFormState().order.value.id;
        if (orderId != null) {
          listBlocs.value[index].add(QuickOrderCusotmerDeleteProductEvent(
            orderId: orderId,
            productId: product.id!,
            callback: () {
              _removeProductAtIndex(index);
            },
          ));
        }
      } else {
        _removeProductAtIndex(index);
      }
      if (storeId != null && productList.value.isEmpty) {
        quickOrderBloc.add(QuickOrderGetAllProductEvent(storeId: storeId));
      }
    }

    void handleProductCopy(int index) {
      final copiedProduct = OrderProduct.fromJson(productList.value[index].toJson());
      copiedProduct.id = 'new';

      productList.value = List.from(productList.value)..add(copiedProduct);
      listBlocs.value = List.from(listBlocs.value)..add(sl<QuickOrderBloc>());
    }

    void saveProduct() {
      // debugPrint("is Valid Product ${productList.value.length}");
      bool isValid = isProductListValid(productList.value);
      if (!isValid || productList.value.isEmpty) {
        ReusableSnackbar(
          message: "Product Fabric Quantity is Required",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      final orderId = QuickOrderFormState().order.value.productID;
      final customerId = QuickOrderFormState().order.value.orderCustomer?.id;

      if (customerId == null || storeId == null) {
        return;
      }

      final newProducts = productList.value.where((e) => e.id == 'new').toList();
      final updateProducts = productList.value.where((e) => e.id != 'new').toList();

      quickOrderBloc.add(QuickOrderCustomerAddProductEvent(
        orderId: orderId,
        haveNew: newProducts.isNotEmpty,
        haveUpdate: updateProducts.isNotEmpty,
        updateProduct: QuickOrderProductUpdate(
          storeId: storeId,
          customerId: customerId,
          productData: updateProducts.map(_mapToUpdatedProduct).toList(),
        ),
        product: QuickOrderProductAddModel(
          customerId: customerId,
          product: newProducts.asMap().entries.map((entry) {
            return _mapToAddProduct(entry.value, entry.key);
          }).toList(),
        ),
        context: context,
      ));
    }

    return Scaffold(
        backgroundColor: const Color(0xffffffff),
        appBar: ReusableAppBar(
          leading: ReusablebackButton(),
          centerTitle: true,
          title: ReusableText(
            text: 'Product',
            fontSize: tablet.value ? 20.sp : 18.sp,
            fontWeight: FontWeight.w500,
            fontFamily: AppFont.poppins,
          ),
        ),
        persistentFooterAlignment: AlignmentDirectional.bottomCenter,
        persistentFooterButtons: [
          BlocBuilder<QuickOrderBloc, QuickOrderState>(
            buildWhen: (previous, current) =>
                current is QuickOrderProductSavingState ||
                (previous is QuickOrderProductSavingState && current is! QuickOrderProductSavingState),
            builder: (context, state) {
              final isLoading = state is QuickOrderProductSavingState && state.isSaving;

              return ReusableButton(
                width: 161.w,
                hight: 47.h,
                isLoading: isLoading,
                loadingColorRightDot: AppColor.white,
                loadingColorLeftDot: AppColor.white,
                onPressed: isButtonValid ? saveProduct : null,
                isBoxDecoration: false,
                shadowColor: const WidgetStatePropertyAll(Colors.transparent),
                elevation: const WidgetStatePropertyAll(0),
                boderWidth: 1.w,
                borderRadius: 16.r,
                buttonBackgroundColor: isButtonValid ? AppColor.pinkButton : AppColor.greyBackground,
                fontSize: tablet.value ? 20.sp : 16.sp,
                text: "Save",
              );
            },
          ),
        ],
        body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listenWhen: (previous, current) => true,
          listener: (context, state) {
            // If user is in editor mode, ignore list search updates
            if (isEditingMode.value) return;
            if (state is QuickOrderProductSearchState && state.products.data != null) {
              filterList.value = state.products.data!.map((e) => Datum.fromJson(e.toJson())).toList();
            } else if (state is QuickOrderAllProductState && state.products.data != null) {
              filterList.value = state.products.data!.map((e) => Datum.fromJson(e.toJson())).toList();
            } else if (state is QuickOrderLoadingState) {
              // keep shimmer until result arrives
            } else {
              // Do not force search UI on unrelated states; just clear results
              filterList.value = [];
            }
          },
          buildWhen: (previous, current) => true,
          builder: (context, state) {
            return SafeArea(
              child: Column(
                children: [
                  // Fixed search box at the top
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(
                      top: 20.h,
                      left: 24.w,
                      right: 24.w,
                      bottom: 20.h,
                    ),
                    child: ReusableSearchBox(
                      textController: productName,
                      searchHint: "Search Product Name",
                      onSearchTap: performSearch,
                      onSearchQuery: performSearch,
                    ),
                  ),

                  // Scrollable content below
                  Expanded(
                    child: CustomScrollView(
                      controller: scrollController,
                      physics: BouncingScrollPhysics(),
                      slivers: [
                        // Product list (force show when editing mode)
                        if ((isEditingMode.value && productList.value.isNotEmpty) ||
                            (!showSearchWidget.value && productList.value.isNotEmpty))
                          SliverPadding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            sliver: SliverList.separated(
                              itemCount: productList.value.length,
                              itemBuilder: (context, index) {
                                return ProductItemWidget(
                                  key: ValueKey('product_${productList.value[index].id}_$index'),
                                  product: productList.value[index],
                                  bloc: listBlocs.value[index],
                                  onToggleSelf: (toggle) {
                                    final updatedList = List<OrderProduct>.from(productList.value);
                                    updatedList[index].isSelf = toggle;
                                    productList.value = updatedList;
                                  },
                                  onCopy: () => handleProductCopy(index),
                                  onDelete: () => handleProductDelete(index),
                                  onSearchFabric: (dashNumber) {
                                    if (storeId != null) {
                                      listBlocs.value[index].add(
                                        QuickOrderProductFabricSearchEvent(
                                          fabDashNumber: dashNumber,
                                          storeNumber: globalDataCubit.storeNumber.toString(),
                                          token: globalDataCubit.token.toString(),
                                        ),
                                      );
                                    }
                                  },

                                  // push again 
                                  onStyleUpdate: (result) {
                                    final updatedList = List<OrderProduct>.from(productList.value);
                                    if (result['index'] == -1) {
                                      updatedList[index].orderProductStyles?.add(result['style']);
                                    } else {
                                      updatedList[index].orderProductStyles?[result['index']] = result['style'];
                                    }
                                    productList.value = updatedList;
                                  },
                                  onStyleRemove: (styleIndex) {
                                    final updatedList = List<OrderProduct>.from(productList.value);
                                    updatedList[index].orderProductStyles?.removeAt(styleIndex);
                                    productList.value = updatedList;
                                  },
                                  onFabricChange: (fabricValues) {
                                    final updatedList = List<OrderProduct>.from(productList.value);
                                    final product = updatedList[index];

                                    if (product.isSelf) {
                                      fabricValues.forEach((key, value) {
                                        switch (key) {
                                          case 'fabricImage':
                                            product.fabricImage = value;
                                            break;
                                          case 'fabricName':
                                            product.fabricName = value;
                                            break;
                                          case 'fabricMaterial':
                                            product.fabricMaterial = value;
                                            break;
                                          case 'fabricQuantity':
                                            product.fabricQuantiy = value;
                                            break;
                                          case 'quantityType':
                                            product.quanityType = value;
                                            break;
                                          case 'fabDashNumber':
                                            product.fabDashNUmber = value;
                                        }
                                      });
                                    } else {
                                      fabricValues.forEach((key, value) {
                                        switch (key) {
                                          case 'fabricImage':
                                            product.customerOwnFabricImage = value;
                                            break;
                                          case 'fabricName':
                                            product.customerfabricName = value;
                                            break;
                                          case 'fabricMaterial':
                                            product.customerfabricMaterial = value;
                                            break;
                                          case 'fabricQuantity':
                                            product.customerfabricQuantiy = value;
                                            break;
                                          case 'quantityType':
                                            product.quanityType = value;
                                            break;
                                        }
                                      });
                                    }

                                    productList.value = updatedList;
                                    productList.notifyListeners();
                                  },
                                );
                              },
                              separatorBuilder: (context, index) => SizedBox(height: 15.h),
                            ),
                          ),


                        // Search widget or empty state (hidden during editing)
                        if (!isEditingMode.value)
                          SliverPadding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          sliver: SliverToBoxAdapter(
                            child: Column(
                              children: [
                                if (showSearchWidget.value) ...[
                                  if (state is QuickOrderLoadingState)
                                    ProductSearchShimmer()
                                  else if (filterList.value.isNotEmpty)
                                    ProductSearchWidget(
                                      isTablet: tablet.value,
                                      onSelected: handleProductSelection,
                                      items: filterList.value,
                                      resultCount: filterList.value.length.toString(),
                                      resultTitle: productName.text.isNotEmpty ? productName.text : 'All Products',
                                    )
                                  else if (hasSearched.value)
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ReusableProductSearch(
                                          message: 'No Product found for your Store . Do You want to add this product for your store ?',
                                        ),
                                        SizedBox(height: 12.h),
                                        ReusableButton(
                                          width: 160.w,
                                          hight: 44.h,
                                          isLoading: false,
                                          onPressed: () {
                                            isEditingMode.value = false; // entering add flow exits editor mode
                                            _showAddDialog();
                                          },
                                          isBoxDecoration: true,
                                          text: 'Add',
                                        ),
                                      ],
                                    )
                                  else
                                    SizedBox.shrink(),
                                ],
                                if (productList.value.isEmpty && !showSearchWidget.value)
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ReusableProductSearch(
                                        message:
                                            'No Product found for your Store . Do You want to add this product for your store ?',
                                      ),
                                      SizedBox(height: 12.h),
                                      ReusableButton(
                                        width: 160.w,
                                        hight: 44.h,
                                        isLoading: false,
                                        onPressed: () {
                                          isEditingMode.value = false; // entering add flow exits editor mode
                                          _showAddDialog();
                                        },
                                        isBoxDecoration: true,
                                        text: 'Add',
                                      ),
                                    ],
                                  ),
                                SizedBox(height: 40.h),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ));
  }
}

class ProductItemWidget extends StatelessWidget {
  final OrderProduct product;
  final QuickOrderBloc bloc;
  final Function(bool) onToggleSelf;
  final VoidCallback onCopy;
  final VoidCallback onDelete;
  final Function(String) onSearchFabric;
  final Function(Map<String, dynamic>) onStyleUpdate;
  final Function(int) onStyleRemove;
  final Function(Map<String, dynamic>) onFabricChange;

  const ProductItemWidget({
    Key? key,
    required this.product,
    required this.bloc,
    required this.onToggleSelf,
    required this.onCopy,
    required this.onDelete,
    required this.onSearchFabric,
    required this.onStyleUpdate,
    required this.onStyleRemove,
    required this.onFabricChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuickOrderBloc, QuickOrderState>(
      bloc: bloc,
      listenWhen: (previous, current) => current is QuickOrderProductFabricSearchState,
      listener: (context, state) {
        if (state is QuickOrderProductFabricSearchState && state.qOSearchFabric?.fabrics?.isNotEmpty == true) {
          final fabric = state.qOSearchFabric!.fabrics![0];

          // Update fabric properties
          onFabricChange({
            'fabricName': fabric.fabName,
            'fabricImage': fabric.fabImage,
            'fabricMaterial': fabric.fabricMaterial?.isNotEmpty == true ? fabric.fabricMaterial![0] : null,
          });

          // Update additional properties if needed
          final additionalChanges = <String, dynamic>{};
          if (fabric.tilex != null) additionalChanges['tileX'] = fabric.tilex.toString();
          if (fabric.tiley != null) additionalChanges['tileY'] = fabric.tiley.toString();
          if (fabric.rotation != null) additionalChanges['rotation'] = fabric.rotation.toString();
          if (fabric.glossy != null) additionalChanges['glossy'] = fabric.glossy;
          if (fabric.fabDashNumber != null) additionalChanges['fabDashNumber'] = fabric.fabDashNumber;

          if (additionalChanges.isNotEmpty) {
            onFabricChange(additionalChanges);
          }
        }
      },
      buildWhen: (previous, current) => false, // Only rebuild when needed
      builder: (context, state) {
        return ProductItemBox(
          customBloc: bloc,
          currentItem: product,
          toggleSelf: onToggleSelf,
          onCopy: onCopy,
          onDelete: onDelete,
          onSearchTap: onSearchFabric,
          onSearchStyle: onStyleUpdate,
          onStyleRemove: onStyleRemove,
          onFabricValueCahnges: onFabricChange,
        );
      },
    );
  }
}
