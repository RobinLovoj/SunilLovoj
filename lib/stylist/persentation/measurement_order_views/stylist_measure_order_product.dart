import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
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
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart' show Datum;
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product/product_search_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_product_add_model.dart';
import 'package:lovoj/stylist/model/stylist_product_search_model.dart';
import 'package:lovoj/stylist/model/stylist_product_update_model.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_product_box.dart';

class StylistMeasurementOrderPorduct extends HookWidget {
  const StylistMeasurementOrderPorduct({super.key});

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();
    var _filterList = useState<List<AllProduct>>([]);
    var _productList = useState<List<OrderProduct>>([]);
    var _listBlocs = useState<List<StylistBloc>>([]);
    final tablet = useListenable(isTablet);
    final showSearchWidget = useState<bool>(false);
    useEffect(() {
      print("🔍 DEBUG: ===== StylistMeasurementOrderPorduct useEffect START =====");
      
      // 1. Load existing order products if any
      if (QuickOrderFormState().order.value.orderProduct != null &&
          QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
        _productList.value = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
        _productList.notifyListeners();
        _listBlocs.value = List.generate(_productList.value.length, (index) => sl<StylistBloc>());
        _listBlocs.notifyListeners();
        print("🔍 DEBUG: Loaded ${_productList.value.length} existing order products");
      }
      
      // 2. Load all products by default when page loads
      print("🔍 DEBUG: Loading all products by default...");
      BlocProvider.of<StylistBloc>(context).add(
        StylistProductSearchEvent(query: ''), // Empty query = get all products
      );
      
      print("🔍 DEBUG: ===== useEffect END =====");
      return () {};
    }, []);
    void performSearch(String query) {
      print("🔍 DEBUG: performSearch called with query: '$query'");
      
      if (query.isNotEmpty) {
        // Search for specific products
        print("🔍 DEBUG: Searching for specific products...");
        BlocProvider.of<StylistBloc>(context).add(
          StylistProductSearchEvent(query: query),
        );
        showSearchWidget.value = true;
      } else {
        // Show all products when search is empty
        print("🔍 DEBUG: Showing all products...");
        BlocProvider.of<StylistBloc>(context).add(
          StylistProductSearchEvent(query: ''), // Empty query = get all products
        );
        showSearchWidget.value = false;
      }
    }

    void handleProductSelection(Datum selectedItem) {
      final List<OrderProductStyle> _productstyle = [];

      // Safely extract categories/subcategories/styles – they may be empty for custom/superadmin products
      final categories = selectedItem.gender?.categories;
      if (categories != null && categories.isNotEmpty) {
        final subcategories = categories.first.subcategories ?? [];
        for (final sub in subcategories) {
          final styles = sub.styles;
          if (styles != null && styles.isNotEmpty) {
            _productstyle.add(
              OrderProductStyle(
                styleCategory: sub.name,
                styleImage: styles.first.styleImage,
                styleName: styles.first.catStyleName,
                styleNumber: styles.first.catStyleNumber,
              ),
            );
          }
        }
      }

      // Build a minimal product even if there are no default styles to prevent crashes
      final String? categoryId = (categories != null && categories.isNotEmpty) ? categories.first.id : null;
      final String? categoryName = (categories != null && categories.isNotEmpty)
          ? categories.first.name
          : selectedItem.name;

      final newProduct = OrderProduct(
        id: 'new',
        categoryId: categoryId,
        productImage: selectedItem.productImage,
        productName: selectedItem.name,
        isSelf: true,
        isLovojFabric: true, // Set to true for store fabric by default
        productNumber: selectedItem.productNumber != null
            ? selectedItem.productNumber
            : "${_productList.value.length + 1}",
        orderProductStyles: _productstyle, // may be empty
        gender: selectedItem.gender?.name,
        category: categoryName,
      );
      
      // Debug logging for new product creation
      print("🔍 DEBUG: ===== NEW PRODUCT CREATION =====");
      print("🔍 DEBUG: Product Name: ${newProduct.productName}");
      print("🔍 DEBUG: isSelf: ${newProduct.isSelf}");
      print("🔍 DEBUG: isLovojFabric: ${newProduct.isLovojFabric}");
      print("🔍 DEBUG: ===== END NEW PRODUCT CREATION =====");
      
      _productList.value.add(newProduct);

      // Add corresponding bloc
      _listBlocs.value = List.from(_listBlocs.value)..add(sl<StylistBloc>());

      // Clear search
      _filterList.value = [];
      _productName.clear();
      showSearchWidget.value = false;
    }

    void saveProduct() {
      if (_productList.value.length > 0) {
        // Debug logging to see what data is being sent
        print("🔍 DEBUG: ===== SAVE PRODUCT API DATA =====");
        print("🔍 DEBUG: Total products: ${_productList.value.length}");
        
        for (int i = 0; i < _productList.value.length; i++) {
          final product = _productList.value[i];
          print("🔍 DEBUG: Product $i:");
          print("  - ID: ${product.id}");
          print("  - Name: ${product.productName}");
          print("  - isSelf: ${product.isSelf}");
          print("  - isLovojFabric: ${product.isLovojFabric}");
          print("  - Fabric Name: ${product.fabricName}");
          print("  - Customer Fabric Name: ${product.customerfabricName}");
          print("  - Fabric Quantity: ${product.fabricQuantiy}");
          print("  - Customer Fabric Quantity: ${product.customerfabricQuantiy}");
          print("  - Fabric ID: ${product.fabric?.id}");
          print("  - Category: ${product.category}");
          print("  - Gender: ${product.gender}");
        }
        
        print("🔍 DEBUG: ===== END PRODUCT DATA =====");
        
        BlocProvider.of<StylistBloc>(context).add(
          StylistProductAddorUpdateEvent(
            updateProduct: StylistProductUpdateModel(
              customerId: QuickOrderFormState().order.value.orderCustomer!.id,
              appointmentId: QuickOrderFormState().order.value.appointemnt!.id,
              products: _productList.value.where((e) => e.id != 'new').map((e) {
             
                
                final updateItem = ProductUpdateItem(
                  id: e.id,
                  fabricId: e.fabric?.id ?? 'customfabric',
                  category: e.category,
                  categoryId: e.categoryId,
                  fabDashNumber: e.fabDashNUmber,
                  customNumber: e.customerfabDashNUmber,
                  fabricImage: e.fabricImage ?? e.customerOwnFabricImage,
                  customerOwnFabricImage: e.customerOwnFabricImage,
                  fabricMaterial: e.fabricMaterial ?? e.customerfabricMaterial,
                  fabricName: e.fabricName ?? e.customerfabricName,
                  quantityType: (e.quanityType ?? 'mtr'),
                  fabricQuantity: (e.fabricQuantiy?.isNotEmpty == true
                      ? e.fabricQuantiy
                          : e.customerfabricQuantiy ?? '0')
                      .toString(),
                  gender: (e.gender ?? 'Men').toLowerCase(),
                  price: double.parse(e.fabric?.perMeterPrice ?? '199') *
                      double.parse(e.fabricQuantiy ?? e.customerfabricQuantiy ?? '0'),
                  productImageUrl: e.productImageUrl == null
                      ? []
                      : e.productImageUrl?.map((p) => SProductImageUrl.fromJson(p.toJson())).toList(),
                  unit: e.quanityType ?? 'mtr',
                  isLovojFabric: e.isSelf ? true : false, // True for store fabric, false otherwise
                );
                
                // Debug logging for final ProductUpdateItem
                print("🔍 DEBUG: ===== FINAL UPDATE ITEM =====");
                print("🔍 DEBUG: ProductUpdateItem JSON: ${updateItem.toJson()}");
                print("🔍 DEBUG: isLovojFabric in JSON: ${updateItem.toJson()['isLovojFabric']}");
                print("🔍 DEBUG: ===== END FINAL UPDATE ITEM =====");
                
                return ProductUpdateElement(
                  product: updateItem,
                  styles: e.orderProductStyles!.map((s) {
                    return ProductUpdateItemStyle(
                      image: s.styleImage,
                      name: s.styleCategory,
                      type: s.styleName,
                    );
                  }).toList(),
                );
              }).toList(),
            ),
            newProduct: StylistProductAddModel(
              customerId: QuickOrderFormState().order.value.orderCustomer!.id,
              appointmentId: QuickOrderFormState().order.value.appointemnt!.id,
              products: _productList.value.where((e) => e.id == 'new').map((e) {
          // jvdhjsdv
                final productItem = ProductItem(
                  fabricId: e.fabric?.id ?? 'customfabric',
                  category: e.category,
                  categoryId: e.categoryId,
                  fabDashNumber: e.fabDashNUmber,
                  customNumber: e.customerfabDashNUmber,
                  fabricImage: e.fabricImage ?? e.customerOwnFabricImage,
                  customerOwnFabricImage: e.customerOwnFabricImage,
                  fabricMaterial: e.fabricMaterial ?? e.customerfabricMaterial,
                  fabricName: e.fabricName ?? e.customerfabricName,
                  quantityType: e.quanityType ?? 'mtr',
                  fabricQuantity: (e.fabricQuantiy?.isNotEmpty == true
                          ? e.fabricQuantiy
                          : e.customerfabricQuantiy ?? '0')
                      .toString(),
                  gender: (e.gender ?? 'Men').toLowerCase(),
                  price: double.parse(e.fabric?.perMeterPrice ?? '199') *
                      double.parse(e.fabricQuantiy ?? e.customerfabricQuantiy ?? '0'),
                  unit: e.quanityType ?? 'mtr',
                  isLovojFabric: e.isSelf ? true : false,
                );

                return ProductElement(
                  product: productItem,
                  styles: e.orderProductStyles!.map((s) {
                    return ProductItemStyle(
                      image: s.styleImage,
                      name: s.styleCategory,
                      type: s.styleName,
                    );
                  }).toList(),
                );
              }).toList(),
            ),
            onSucess: (response) {
              if (_productList.value.where((e) => e.id == "new").length > 0) {
                for (int i = 0; i <= _productList.value.where((e) => e.id == "new").length; i++) {
                  var item = _productList.value.where((e) => e.id == "new").toList()[i];
                  item.id = response.data![i].productId;
                  item.orderProductStyles = response.data![i].styles!.map((s) {
                    return OrderProductStyle(
                      id: s.id,
                      styleImage: s.image,
                      styleCategory: s.name,
                      styleName: s.type,
                    );
                  }).toList();
                }
              }
              QuickOrderFormState().order.value.orderProduct = _productList.value;
              QuickOrderFormState().order.notifyListeners();
              context.pop();
            },
          ),
        );
             }
     }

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
                           BlocProvider.of<StylistBloc>(context).add(
                             StylistAddSuperAdminProductEvent(
                               name: value,
                               onSuccess: (data) {
                                 Navigator.of(ctx).pop();
                                 ReusableSnackbar(
                                   message: '✅ Product "${value}" added successfully!',
                                   isDefault: false,
                                 ).showSnackMessage();

                                 // Follow same UI update as quick order: add minimal product to local list
                                 final newOrderProduct = OrderProduct(
                                   id: 'new',
                                   productName: value,
                                   productImage: null,
                                   productNumber: "${_productList.value.length + 1}",
                                   orderProductStyles: <OrderProductStyle>[],
                                   isSelf: true,
                                   isLovojFabric: true, // Set to true for store fabric by default
                                   gender: null,
                                   category: value,
                                 );
                                 final _pl = List<OrderProduct>.from(_productList.value);
                                 _pl.insert(0, newOrderProduct);
                                 _productList.value = _pl;
                                 final _bl = List<StylistBloc>.from(_listBlocs.value);
                                 _bl.insert(0, sl<StylistBloc>());
                                 _listBlocs.value = _bl;

                                 _filterList.value = [];
                                 _productName.clear();
                                 showSearchWidget.value = false;
                               },
                               onFailure: (msg) {
                                 ReusableSnackbar(
                                   message: msg,
                                   isError: true,
                                   isDefault: false,
                                 ).showSnackMessage();
                               },
                             ),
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

     return Scaffold(
      backgroundColor: Color(0xffffffff),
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
      body: BlocConsumer<StylistBloc, StylistState>(
        listener: (context, state) {
          print("🔍 DEBUG: BlocConsumer listener - State: ${state.runtimeType}");
          
          if (state is StylistProductSearchedState && state.searchResult.allProducts != null) {
            print("🔍 DEBUG: Product search results received: ${state.searchResult.allProducts!.length} products");
            _filterList.value.clear();
            for (var e in state.searchResult.allProducts!) {
              _filterList.value.add(AllProduct.fromJson(e.toJson()));
            }
            _filterList.notifyListeners();
            print("🔍 DEBUG: Updated _filterList with ${_filterList.value.length} products");
          } else {
            print("🔍 DEBUG: No search results or different state");
            // Don't clear _filterList here to keep default products visible
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Container(
              width: double.maxFinite,
              padding: EdgeInsets.only(
                top: 20.h,
                left: 24.w,
                right: 24.w,
              ),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ReusableSearchBox(
                      textController: _productName,
                      searchHint: "Search Product Name",
                      onSearchTap: performSearch,
                      onSearchQuery: performSearch,
                    ),
                    // ReusableSearchBox(
                    //   textController: _productName,
                    //   searchHint: "Search Product Name",
                    //   onSearchTap: (query) {
                    //     if (query.isNotEmpty) {
                    //       BlocProvider.of<StylistBloc>(context).add(
                    //         StylistProductSearchEvent(query: query),
                    //       );
                    //     } else {
                    //       _filterList.value.clear();
                    //       _filterList.notifyListeners();
                    //     }
                    //   },
                    //   onSearchQuery: (value) {
                    //     if (value.isNotEmpty) {
                    //       BlocProvider.of<StylistBloc>(context).add(
                    //         StylistProductSearchEvent(query: value),
                    //       );
                    //     } else {
                    //       _filterList.value.clear();
                    //       _filterList.notifyListeners();
                    //     }
                    //   },
                    // ),
                    SizedBox(
                      height: 20.h,
                    ),
                    // Show loading skeleton when page first loads and no products yet
                    if (_filterList.value.isEmpty && _productList.value.isEmpty && !showSearchWidget.value && state is! StylistProductSearchedState)
                      ProductSearchShimmer()
                    // Show existing order products if any
                    else if (!showSearchWidget.value && _productList.value.isNotEmpty)
                      ListView.separated(
                        itemCount: _productList.value.length,
                        padding: EdgeInsets.zero,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return HookBuilder(
                            builder: (context) {
                              return BlocConsumer<StylistBloc, StylistState>(
                                bloc: _listBlocs.value[index],
                                listener: (context, itemstate) {
                                  if (itemstate is StylistProductFabricSearchedState) {
                                    if (itemstate.fabric != null) {
                                      _productList.value[index].isSelf = true;
                                      _productList.value[index].isLovojFabric = true; // Set to true for store fabric
                                      _productList.value[index].fabric = itemstate.fabric;
                                      _productList.value[index].fabricName = itemstate.fabric!.fabName;
                                      _productList.value[index].fabricMaterial =
                                          itemstate.fabric!.fabricMaterial?.firstOrNull ?? '';
                                      _productList.value[index].fabricImage = itemstate.fabric!.fabImage;
                                      _productList.value[index].fabDashNUmber = itemstate.fabric!.fabDashNumber;
                                      _productList.notifyListeners();
                                    } else {
                                      ReusableSnackbar(message: "No Fabric Found", isDefault: false, isError: true)
                                          .showSnackMessage();
                                    }
                                  }
                                },
                                builder: (context, itemstate) {
                                  return StylistProductBox(
                                    customBloc: _listBlocs.value[index],
                                    currentItem: _productList.value[index],
                                    toggleSelf: (toggle) {
                                      _productList.value[index].isSelf = toggle;
                                      _productList.value[index].isLovojFabric = toggle ? true : false; // Set isLovojFabric based on toggle
                                      _productList.notifyListeners();
                                    },
                                    onCopy: () {
                                      _productList.value.add(OrderProduct.fromJson(_productList.value[index].toJson()));
                                      _productList.value.last.id = 'new';
                                      _productList.notifyListeners();
                                      _listBlocs.value.add(sl<StylistBloc>());
                                      _listBlocs.notifyListeners();
                                    },
                                    onDelete: () {
                                      if (_productList.value[index].id != 'new' &&
                                          _productList.value[index].id != null) {
                                        if (_productList.value.where((e) => e.id != "new" && e.id != null).length > 1) {
                                          _listBlocs.value[index].add(StylistProductDeleteEvent(
                                            productId: _productList.value[index].id ?? '',
                                            callback: () {
                                              QuickOrderFormState().order.value.orderProduct?.removeAt(index);
                                              QuickOrderFormState().order.notifyListeners();
                                              _productList.value.removeAt(index);
                                              _productList.notifyListeners();
                                              _listBlocs.value.removeAt(index);
                                              _listBlocs.notifyListeners();
                                            },
                                          ));
                                        } else {
                                          ReusableSnackbar(
                                                  message: "You Can not remove all product from customer order",
                                                  isError: true,
                                                  isDefault: false)
                                              .showSnackMessage();
                                        }
                                      } else {
                                        _productList.value.removeAt(index);
                                        _productList.notifyListeners();
                                        _listBlocs.value.removeAt(index);
                                        _listBlocs.notifyListeners();
                                      }
                                    },
                                    onSearchTap: (dashNUmber) {
                                      if (itemstate is StylistFabricSearchingState == false) {
                                        _listBlocs.value[index].add(
                                          StylistProductFabricSearchEvent(
                                            dashNumber: dashNUmber,
                                          ),
                                        );
                                      }
                                    },
                                    onSearchStyle: (result) {
                                      if (result['index'] == -1) {
                                        _productList.value[index].orderProductStyles!.add(result['style']);
                                      } else {
                                        _productList.value[index].orderProductStyles![result['index']] =
                                            result['style'];
                                      }
                                      _productList.notifyListeners();
                                    },
                                    onStyleRemove: (styleIndex) {
                                      _productList.value[index].orderProductStyles!.removeAt(styleIndex);
                                      _productList.notifyListeners();
                                    },
                                    onFabricValueChanges: (fabricValues) {
                                      debugPrint("Fabric Quanity Changed");
                                      if (_productList.value[index].isSelf) {
                                        if (fabricValues.containsKey('fabricImage')) {
                                          _productList.value[index].fabricImage = fabricValues['fabricImage'];
                                        } else if (fabricValues.containsKey('fabricName')) {
                                          _productList.value[index].fabricName = fabricValues['fabricName'];
                                        } else if (fabricValues.containsKey('fabricMaterial')) {
                                          _productList.value[index].fabricMaterial = fabricValues['fabricMaterial'];
                                        } else if (fabricValues.containsKey('fabricQuantity')) {
                                          _productList.value[index].fabricQuantiy = fabricValues['fabricQuantity'];
                                        } else if (fabricValues.containsKey('quantityType')) {
                                          _productList.value[index].quanityType = fabricValues['quantityType'];
                                        }
                                      } else {
                                        if (fabricValues.containsKey('fabricImage')) {
                                          _productList.value[index].isSelf = false;
                                          _productList.value[index].isLovojFabric = false; // Set false for customer fabric
                                          _productList.value[index].customerOwnFabricImage =
                                              fabricValues['fabricImage'];
                                        } else if (fabricValues.containsKey('fabricName')) {
                                          _productList.value[index].isSelf = false;
                                          _productList.value[index].isLovojFabric = false; // Set false for customer fabric
                                          _productList.value[index].customerfabricName = fabricValues['fabricName'];
                                        } else if (fabricValues.containsKey('fabricMaterial')) {
                                          _productList.value[index].isSelf = false;
                                          _productList.value[index].isLovojFabric = false; // Set false for customer fabric
                                          _productList.value[index].customerfabricMaterial =
                                              fabricValues['fabricMaterial'];
                                        } else if (fabricValues.containsKey('fabricQuantity')) {
                                          _productList.value[index].isSelf = false;
                                          _productList.value[index].isLovojFabric = false; // Set false for customer fabric
                                          _productList.value[index].customerfabricQuantiy =
                                              fabricValues['fabricQuantity'];
                                        } else if (fabricValues.containsKey('quantityType')) {
                                          _productList.value[index].quanityType = fabricValues['quantityType'];
                                        }
                                      }

                                      // Notify UI
                                      _productList.notifyListeners();

                                      // Persist to global order state
                                      final orderProducts = QuickOrderFormState().order.value.orderProduct;
                                      if (orderProducts != null) {
                                        final pid = _productList.value[index].id;
                                        final oi = orderProducts.indexWhere((e) => e.id == pid);
                                        if (oi != -1) {
                                          orderProducts[oi]
                                            ..fabricImage = _productList.value[index].fabricImage
                                            ..customerOwnFabricImage = _productList.value[index].customerOwnFabricImage
                                            ..fabricName = _productList.value[index].fabricName
                                            ..customerfabricName = _productList.value[index].customerfabricName
                                            ..fabricMaterial = _productList.value[index].fabricMaterial
                                            ..customerfabricMaterial = _productList.value[index].customerfabricMaterial
                                            ..fabricQuantiy = _productList.value[index].fabricQuantiy
                                            ..customerfabricQuantiy = _productList.value[index].customerfabricQuantiy
                                            ..quanityType = _productList.value[index].quanityType;
                                          QuickOrderFormState().order.notifyListeners();
                                        }
                                      }
                                    },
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

                    Column(
                      children: [
                        // Show search results when actively searching OR default products only when no products selected
                        if (showSearchWidget.value || (_filterList.value.isNotEmpty && _productList.value.isEmpty)) ...[
                          if (state is StylistProductSearchingState)
                            ProductSearchShimmer()
                          else if (_filterList.value.isNotEmpty)
                            ProductSearchWidget(
                              isTablet: tablet.value,
                              onSelected: handleProductSelection,
                              items: _filterList.value.map((e) {
                                return Datum.fromJson(e.toJson());
                              }).toList(),
                              resultCount: _filterList.value.length.toString(),
                              resultTitle: _productName.text.isNotEmpty ? _productName.text : 'All Products',
                            )
                          // Avoid duplicate empty-state here; handled below when showSearchWidget is true
                          else if (_productList.value.isEmpty)
                            SizedBox.shrink(),
                        ],
                        // Show custom product add option when search results are empty
                        if (showSearchWidget.value && _filterList.value.isEmpty && state is! StylistProductSearchingState) ...[
                          SizedBox(height: 20.h),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ReusableProductSearch(
                                message: _productName.text.isNotEmpty
                                    ? 'No Product found for "${_productName.text}". Do You want to add this product for your store?'
                                    : 'No Products Available. Do You want to add a product for your store?',
                              ),
                              SizedBox(height: 12.h),
                              ReusableButton(
                                width: 160.w,
                                hight: 44.h,
                                isLoading: false,
                                onPressed: () {
                                  _showAddDialog();
                                },
                                isBoxDecoration: true,
                                text: 'Add Product',
                              ),
                            ],
                          ),
                        ],

                        // No duplicate skeleton/empty message here
                        SizedBox(height: 40.h),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    _productList.value.isNotEmpty
                        ? Center(
                            child: Container(
                              width: double.maxFinite,
                              alignment: Alignment.center,
                              child: ReusableButton(
                                width: 161.w,
                                hight: 50.w,
                                isLoading: state is StylistProductAddingState,
                                loadingColorRightDot: AppColor.white,
                                loadingColorLeftDot: AppColor.white,
                                onPressed: () {
                                  saveProduct();
                                },
                                isBoxDecoration: false,
                                shadowColor: WidgetStatePropertyAll(Colors.transparent),
                                elevation: WidgetStatePropertyAll(0),
                                boderWidth: 1.w,
                                borderRadius: 16.w,
                                text: "Save",
                              ),
                            ),
                          )
                                                 : SizedBox.shrink(),
                    SizedBox(
                      height: 40.h,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
