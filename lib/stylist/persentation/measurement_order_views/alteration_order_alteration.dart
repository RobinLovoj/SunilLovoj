import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/quick_order/model/alteration/alteration_product_add_response.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/alteration/alteration_dialog_page.dart';
import 'package:lovoj/quick_order/widget/alteration/alteration_image_upload_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';


class StylishAlterationPage extends HookWidget {
  const StylishAlterationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final alterationProducts = useState<List<OrderAlterationProduct>>([]);
    final refreshTrigger = useState(0); // Add this to trigger rebuilds
    final isAddingProduct = useState(false); // Prevent multiple rapid additions
    
    // Listen to global state changes to refresh UI when needed
    useEffect(() {
      final listener = () {
        print("🔍 DEBUG: Global state listener triggered");
        print("🔍 DEBUG: Current refreshTrigger: ${refreshTrigger.value}");
        refreshTrigger.value = refreshTrigger.value + 1;
        print("🔍 DEBUG: New refreshTrigger: ${refreshTrigger.value}");
      };
      
      print("🔍 DEBUG: Setting up global state listener");
      QuickOrderFormState().order.addListener(listener);
      
      return () {
        print("🔍 DEBUG: Removing global state listener");
        QuickOrderFormState().order.removeListener(listener);
      };
    }, []);
    
    // Get all products - both saved and new, ensuring no duplicates
    // Use refreshTrigger to ensure this rebuilds when deletion happens
    final savedProducts = QuickOrderFormState().order.value.orderAlteration ?? [];
    final newProducts = alterationProducts.value;
    
    // Access refreshTrigger to ensure rebuild when it changes
    final _ = refreshTrigger.value;
    
    // Create a combined list with no duplicates
    final Map<String, OrderAlterationProduct> allProductsMap = {};
    
    // Add saved products first (they have priority)
    for (final product in savedProducts) {
      if (product.id != null && product.id != 'new') {
        allProductsMap[product.id!] = product;
      }
    }
    
    // Add new products (they have unique IDs)
    for (final product in newProducts) {
      final key = product.id ?? 'new_${product.alterProductName}';
      if (!allProductsMap.containsKey(key)) {
        allProductsMap[key] = product;
      } else {
        print("🔍 DEBUG: Duplicate key found: $key for product: ${product.alterProductName}");
      }
    }
    
    // Convert back to list
    final allProducts = allProductsMap.values.toList();
    
    // Debug logging
    print("🔍 DEBUG: ===== allProducts COMPUTATION =====");
    print("🔍 DEBUG: refreshTrigger: ${refreshTrigger.value}");
    print("🔍 DEBUG: savedProducts length: ${savedProducts.length}");
    print("🔍 DEBUG: savedProducts: ${savedProducts.map((p) => '${p.alterProductName} (${p.id})').toList()}");
    print("🔍 DEBUG: newProducts length: ${newProducts.length}");
    print("🔍 DEBUG: newProducts: ${newProducts.map((p) => '${p.alterProductName} (${p.id})').toList()}");
    print("🔍 DEBUG: allProducts computed - length: ${allProducts.length}");
    print("🔍 DEBUG: allProducts: ${allProducts.map((p) => '${p.alterProductName} (${p.id})').toList()}");
    print("🔍 DEBUG: ===== allProducts COMPUTATION END =====");

    // No need to clear products - they persist naturally

    void _showDiscardDialog(BuildContext context, bool hasChanges) {
      if (!hasChanges) {
        context.pop();
        return;
      }

      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext ctx) => CupertinoAlertDialog(
          title: const Text("Discard"),
          content: const Text('Do you want to Discard the Changes...'),
          actions: <CupertinoDialogAction>[
            CupertinoDialogAction(
              onPressed: () => context.pop(),
              child: const Text('No'),
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                alterationProducts.value.clear();
                context.pop();
                context.pop();
              },
              child: const Text('Yes'),
            ),
          ],
        ),
      );
    }

    void _handleAddProduct(AlterationProductCategory value) {
      print("🔍 DEBUG: ===== _handleAddProduct START =====");
      print("🔍 DEBUG: Called with productName = ${value.productName}");
      print("🔍 DEBUG: isAddingProduct: ${isAddingProduct.value}");
      print("🔍 DEBUG: Current timestamp: ${DateTime.now().millisecondsSinceEpoch}");
      
      // Prevent multiple rapid additions
      if (isAddingProduct.value) {
        print("🔍 DEBUG: Already adding a product, skipping this call");
        print("🔍 DEBUG: ===== _handleAddProduct SKIPPED =====");
        return;
      }
      
      isAddingProduct.value = true;
      print("🔍 DEBUG: Set isAddingProduct to true");
      
      try {
        print("🔍 DEBUG: Before adding - alterationProducts.value.length = ${alterationProducts.value.length}");
        print("🔍 DEBUG: Current products: ${alterationProducts.value.map((p) => '${p.alterProductName} (${p.id})').toList()}");
        
        // Check if product with same name already exists to prevent duplicates
        final existingProduct = alterationProducts.value.any((p) => p.alterProductName == value.productName);
        if (existingProduct) {
          print("🔍 DEBUG: Product with name '${value.productName}' already exists, skipping duplicate");
          ReusableSnackbar(
            message: "Product '${value.productName}' already exists",
            isDefault: false,
            isError: true,
          ).showSnackMessage();
          print("🔍 DEBUG: ===== _handleAddProduct DUPLICATE SKIPPED =====");
          return;
        }
        
        print("🔍 DEBUG: Creating new product...");
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final uniqueId = 'new_${value.productName}_$timestamp';
        
        final newProduct = OrderAlterationProduct(
          id: uniqueId,
          alterProductName: value.productName,
          alterfrontImages: value.frontImages,
          alterbackImages: value.backImages,
          alterProductMeasuremnet: OrderProductMeasuremnet(),
          alterProductSpeacialInstruction: [],
        );
        
        print("🔍 DEBUG: New product created: ${newProduct.alterProductName} (${newProduct.id})");
        print("🔍 DEBUG: Unique ID: $uniqueId");
        
        alterationProducts.value = [
          ...alterationProducts.value,
          newProduct
        ];

        print("🔍 DEBUG: After adding - alterationProducts.value.length = ${alterationProducts.value.length}");
        print("🔍 DEBUG: All products: ${alterationProducts.value.map((p) => '${p.alterProductName} (${p.id})').toList()}");
        
        alterationProducts.notifyListeners();
        print("🔍 DEBUG: Listeners notified");
        
        print("🔍 DEBUG: Product added successfully");
        print("🔍 DEBUG: ===== _handleAddProduct SUCCESS =====");
      } catch (e) {
        print("🔍 DEBUG: Error in _handleAddProduct: $e");
        print("🔍 DEBUG: ===== _handleAddProduct ERROR =====");
      } finally {
        // Reset the flag after a short delay to allow normal operation
        Future.delayed(const Duration(milliseconds: 500), () {
          isAddingProduct.value = false;
          print("🔍 DEBUG: Reset isAddingProduct to false");
        });
      }
    }

    // ignore: unused_element
    void _handleDuplicateProduct(int index) {
      // Find the product in alterationProducts by name since index might be from savedProducts
      final productName = savedProducts[index].alterProductName;
      final product = alterationProducts.value.firstWhere(
        (p) => p.alterProductName == productName,
        orElse: () => alterationProducts.value[index],
      );
      
      alterationProducts.value = [
        ...alterationProducts.value,
        OrderAlterationProduct(
          id: 'new',
          alterProductName: '${product.alterProductName} (Copy)',
          alterbackImages: product.alterbackImages?.toList(),
          alterfrontImages: product.alterfrontImages?.toList(),
        ),
      ];
    }

    // ignore: unused_element
    Future<void> _handleDeleteProduct(int index) async {
      final shouldDelete = await deleteAlterationProduct(context);
      if (shouldDelete) {
        // Find the product in alterationProducts by name since index might be from savedProducts
        final productName = savedProducts[index].alterProductName;
        final productIndex = alterationProducts.value.indexWhere(
          (p) => p.alterProductName == productName,
        );
        
        if (productIndex >= 0) {
          alterationProducts.value = [
            ...alterationProducts.value.sublist(0, productIndex),
            ...alterationProducts.value.sublist(productIndex + 1),
          ];
        }
      }
    }

    void _handleRemoveImage(int productIndex, String side, int imageIndex) {
      // Find the product in alterationProducts by name since index might be from savedProducts
      final productName = savedProducts[productIndex].alterProductName;
      final actualIndex = alterationProducts.value.indexWhere(
        (p) => p.alterProductName == productName,
      );
      
      if (actualIndex >= 0) {
        final products = alterationProducts.value;
        final product = products[actualIndex];
        final frontImages = product.alterfrontImages ?? [];
        final backImages = product.alterbackImages ?? [];

        if (side == 'Front') {
          if (imageIndex < frontImages.length - 1 || backImages.isNotEmpty) {
            frontImages.removeAt(imageIndex);
          } else {
            ReusableSnackbar(
              message: "Atleast One Image is Required",
              isDefault: false,
              isError: true,
            ).showSnackMessage();
            return;
          }
        } else {
          if (imageIndex < backImages.length - 1 || frontImages.isNotEmpty) {
            backImages.removeAt(imageIndex);
          } else {
            ReusableSnackbar(
              message: "Atleast One Image is Required",
              isDefault: false,
              isError: true,
            ).showSnackMessage();
            return;
          }
        }

        alterationProducts.value = [...products];
      }
    }

    void _handleAddImage(int productIndex, String side, dynamic file) {
      // Find the product in alterationProducts by name since index might be from savedProducts
      final productName = savedProducts[productIndex].alterProductName;
      final actualIndex = alterationProducts.value.indexWhere(
        (p) => p.alterProductName == productName,
      );
      
      if (actualIndex >= 0) {
        final products = alterationProducts.value;
        final product = products[actualIndex];

        if (side == 'Front') {
          product.alterfrontImages = [...product.alterfrontImages ?? [], file];
        } else {
          product.alterbackImages = [...product.alterbackImages ?? [], file];
        }

        alterationProducts.value = [...products];
      }
    }

    bool _hasChanges() {
      // Only check if there are new products being added
      return alterationProducts.value.isNotEmpty;
    }

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        centerTitle: true,
        title: ReusableText(
          text: "Alteration",
          textStyle: TextStyle(
            fontSize: tablet.value ? 24.sp : 18.sp,
            color: const Color(0xff252836),
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: ReusablebackButton(
          onPress: () => _showDiscardDialog(context, _hasChanges()),
        ),
        actions: [
          ReusableButton(
            hight: 47.h,
            width: tablet.value ? 90.w : 60.w,
            onPressed: isAddingProduct.value ? null : () {
              print("🔍 DEBUG: ===== ADD BUTTON PRESSED =====");
              print("🔍 DEBUG: Button pressed at: ${DateTime.now().millisecondsSinceEpoch}");
              print("🔍 DEBUG: isAddingProduct: ${isAddingProduct.value}");
              print("🔍 DEBUG: Current alterationProducts length: ${alterationProducts.value.length}");
              
              AlterationAdddDialog(
                context,
                onSave: _handleAddProduct,
              ).show();
              
              print("🔍 DEBUG: Dialog shown");
              print("🔍 DEBUG: ===== ADD BUTTON ACTION COMPLETED =====");
            },
            text: '+ Add',
            textColor: AppColor.pinkButton,
            fontFamily: AppFont.poppins,
            fontSize: tablet.value ? 20.sp : 16.sp,
            buttonBackgroundColor: Colors.white,
            fontWeight: FontWeight.w600,
            isBoxDecoration: true,
          ),
          SizedBox(width: 13.w),
        ],
      ),
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        BlocConsumer<StylistBloc, StylistState>(
          listener: (context, state) {
            print("🔍 DEBUG: BlocConsumer listener triggered with state: ${state.runtimeType}");
            
            if (state is StylistAlterationSavedState) {
              print("🔍 DEBUG: StylistAlterationSavedState - clearing alterationProducts");
              // Force UI rebuild when alteration is saved
              alterationProducts.value = [];
              alterationProducts.notifyListeners();
            } else if (state is StylistProductDeletingState) {
              print("🔍 DEBUG: StylistProductDeletingState - incrementing refreshTrigger");
              // Force UI rebuild when alteration is being deleted
              // This will refresh the allProducts list
              refreshTrigger.value = refreshTrigger.value + 1;
            }
          },
          buildWhen: (previous, current) => 
              current is StylistAlterationSavingState || 
              current is StylistProductDeletingState,
          builder: (context, state) {
                         final hasValidProducts = alterationProducts.value.any((e) =>
                 e.alterProductName != null &&
                 ((e.alterbackImages?.isNotEmpty ?? false) ||
                     (e.alterfrontImages?.isNotEmpty ?? false)));

            return ReusableButton(
              width: tablet.value ? 200.w : 160.w,
              hight: 48.h,
              isLoading: state is StylistAlterationSavingState,
              onPressed: hasValidProducts
                  ? () {
                                 final newProducts = alterationProducts.value.toList();
                print("🔍 DEBUG: alterationProducts.value.length = ${alterationProducts.value.length}");
                print("🔍 DEBUG: newProducts.length = ${newProducts.length}");
                print("🔍 DEBUG: newProducts = $newProducts");
                if (newProducts.isEmpty) {
                  ReusableSnackbar(
                    message: "No New Alteration Product is Added",
                    isError: true,
                    isDefault: false,
                  ).showSnackMessage();
                  return;
                }
                final bodyProducts = newProducts.map((e) => {
                  "name": e.alterProductName,
                  "productNumber": e.alterProductName,
                  "type": "alteration",
                  "categories": [
                    {
                      "name": e.alterProductName,
                      "alteration": [
                        {
                          "alterationFrontImage": e.alterfrontImages ?? [],
                          "alterationBackImage": e.alterbackImages ?? [],
                        }
                      ]
                    }
                  ]
                }).toList();
                                 final bloc = context.read<StylistBloc>();
                 if ((bloc.selectedCustomerId == null || bloc.selectedCustomerId!.isEmpty)) {
                   bloc.selectedCustomerId = QuickOrderFormState().order.value.appointemnt?.customerData?.id
                       ?? QuickOrderFormState().order.value.orderCustomer?.id;
                 }
                 final customerId = bloc.selectedCustomerId
                     ?? QuickOrderFormState().order.value.orderCustomer?.id
                     ?? QuickOrderFormState().order.value.appointemnt?.customerData?.id
                     ?? '';
                 var orderId = QuickOrderFormState().order.value.id
                     ?? QuickOrderFormState().order.value.productID
                     ?? QuickOrderFormState().order.value.productAlterationID
                     ?? '';
                 // Do not fall back to product.id (backend expects order id)
                 // Keep orderId strictly from order fields
 
                 print("custommmmmm " + customerId);
 
                if (customerId.isEmpty) {
                  debugPrint('[STYLIST][ALTER][MISSING] customerId is empty. blocCustomer=${bloc.selectedCustomerId} qfCustomer=${QuickOrderFormState().order.value.orderCustomer?.id} appointCustomer=${QuickOrderFormState().order.value.appointemnt?.customerData?.id}');
                  ReusableSnackbar(message: 'Missing order/customer id. Select customer in Stylist and save products once.', isError: true, isDefault: false)
                      .showSnackMessage();
                  return;
                }
                if (orderId.isEmpty) {
                  debugPrint('[STYLIST][ALTER][MISSING] orderId is empty. customerId=$customerId blocCustomer=${bloc.selectedCustomerId} qfCustomer=${QuickOrderFormState().order.value.orderCustomer?.id} appointCustomer=${QuickOrderFormState().order.value.appointemnt?.customerData?.id}');
                  ReusableSnackbar(message: 'Missing order id. Please add/save a product once in Stylist.', isError: true, isDefault: false)
                      .showSnackMessage();
                  return;
                }
                debugPrint('[STYLIST][ALTER] POST stylist/order/alterationProduct body => ' + {
                  'customerId': customerId,
                  'orderId': orderId,
                  'product': bodyProducts,
                }.toString());

                context.read<StylistBloc>().add(StylistAlterationAddEvent(
                  customerId: customerId,
                  orderId: orderId,
                  products: List<Map<String, dynamic>>.from(bodyProducts),
                  onSuccess: () {
                    context.pop();
                  },
                ));
              }
                  : null,
              buttonBackgroundColor: hasValidProducts
                  ? AppColor.pinkButton
                  : const Color(0xff989898),
              text: "Save",
              borderRadius: 12.r,
              fontSize: tablet.value ? 20.sp : 16.sp,
            );
          },
        )
      ],
             body: SingleChildScrollView(
         child: Container(
           width: double.maxFinite,
           padding: EdgeInsets.symmetric(
             horizontal: 20.w,
             vertical: 20.h,
           ),
           child: Column(
             children: [
               // Show all products (saved + new, no duplicates)
               if (allProducts.isNotEmpty)
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     ReusableText(
                       text: "Products",
                       fontSize: tablet.value ? 20.sp : 16.sp,
                       fontWeight: FontWeight.w600,
                       fontFamily: AppFont.poppins,
                       color: const Color(0xff252836),
                     ),
                     SizedBox(height: 10.h),
                     _ProductListView(
                       products: allProducts,
                       onDuplicate: (index) {
                         print("🔍 DEBUG: Duplicate requested for product at index: $index");
                         // Simple duplicate - add to new products list
                         final product = allProducts[index];
                         final duplicatedProduct = OrderAlterationProduct(
                           id: 'new',
                           alterProductName: '${product.alterProductName} (Copy)',
                           alterfrontImages: product.alterfrontImages?.toList(),
                           alterbackImages: product.alterbackImages?.toList(),
                           alterProductMeasuremnet: product.alterProductMeasuremnet,
                           alterProductSpeacialInstruction: product.alterProductSpeacialInstruction?.toList() ?? [],
                         );
                         
                         alterationProducts.value = [
                           ...alterationProducts.value,
                           duplicatedProduct
                         ];
                         alterationProducts.notifyListeners();
                         print("🔍 DEBUG: Product duplicated: ${duplicatedProduct.alterProductName}");
                       },
                                              onDelete: (index) async {
                         final product = allProducts[index];
                         print("🔍 DEBUG: Delete requested for product: ${product.alterProductName}, ID: ${product.id}");
                         
                         if (product.id == 'new') {
                           // Delete new product from local state
                           print("🔍 DEBUG: Deleting new product from local state");
                           final shouldDelete = await deleteAlterationProduct(context);
                           if (shouldDelete) {
                             final productName = product.alterProductName;
                             alterationProducts.value = alterationProducts.value
                                 .where((p) => p.alterProductName != productName)
                                 .toList();
                             alterationProducts.notifyListeners();
                             print("🔍 DEBUG: New product deleted from local state");
                           }
                         } else {
                           // Delete saved product from backend and local state
                           print("🔍 DEBUG: Deleting saved product from backend and local state");
                           final shouldDelete = await deleteAlterationProduct(context);
                           if (shouldDelete) {
                             // Get order ID and customer ID
                             final orderId = QuickOrderFormState().order.value.id ?? '';
                             final customerId = QuickOrderFormState().order.value.orderCustomer?.id ?? 
                                               QuickOrderFormState().order.value.appointemnt?.customerData?.id ?? '';
                             
                             print("🔍 DEBUG: Order ID: $orderId, Customer ID: $customerId");
                             
                             if (orderId.isNotEmpty && customerId.isNotEmpty) {
                               print("🔍 DEBUG: Calling StylistBloc to delete alteration");
                               // Call StylistBloc to delete alteration
                               BlocProvider.of<StylistBloc>(context).add(
                                 StylistAlterationDeleteEvent(
                                   alterationId: product.id ?? '',
                                   orderId: orderId,
                                   callback: () {
                                     // This callback will be called when deletion is successful
                                     print("🔍 DEBUG: Stylist alteration deletion successful");
                                     ReusableSnackbar(
                                       message: "Product deleted successfully",
                                       isDefault: false,
                                       isError: false,
                                     ).showSnackMessage();
                                   },
                                 ),
                               );
                               
                               // StylistBloc will handle the local state update
                               print("🔍 DEBUG: Deletion request sent to StylistBloc");
                             } else {
                               print("🔍 DEBUG: Cannot delete - missing order or customer info");
                               ReusableSnackbar(
                                 message: "Cannot delete: Missing order or customer information",
                                 isDefault: false,
                                 isError: true,
                               ).showSnackMessage();
                             }
                           }
                         }
                       },
                       onRemoveImage: (productIndex, side, imageIndex) {
                         final product = allProducts[productIndex];
                         
                         if (product.id == 'new') {
                           // Handle image removal for new products
                           _handleRemoveImage(productIndex, side, imageIndex);
                         } else {
                           // Handle image removal for saved products
                           final savedProducts = List<OrderAlterationProduct>.from(QuickOrderFormState().order.value.orderAlteration ?? []);
                           final savedIndex = savedProducts.indexWhere((p) => p.id == product.id);
                           if (savedIndex >= 0) {
                             final savedProduct = savedProducts[savedIndex];
                             final frontImages = List<String>.from(savedProduct.alterfrontImages ?? []);
                             final backImages = List<String>.from(savedProduct.alterbackImages ?? []);

                             if (side == 'Front') {
                               if (imageIndex >= 0 && imageIndex < frontImages.length && (imageIndex < frontImages.length - 1 || backImages.isNotEmpty)) {
                                 frontImages.removeAt(imageIndex);
                                 savedProduct.alterfrontImages = frontImages;
                               } else {
                                 ReusableSnackbar(
                                   message: "Atleast One Image is Required",
                                   isDefault: false,
                                   isError: true,
                                 ).showSnackMessage();
                                 return;
                               }
                             } else {
                               if (imageIndex >= 0 && imageIndex < backImages.length && (imageIndex < backImages.length - 1 || frontImages.isNotEmpty)) {
                                 backImages.removeAt(imageIndex);
                                 savedProduct.alterbackImages = backImages;
                               } else {
                                 ReusableSnackbar(
                                   message: "Atleast One Image is Required",
                                   isDefault: false,
                                   isError: true,
                                 ).showSnackMessage();
                                 return;
                               }
                             }
                             savedProducts[savedIndex] = savedProduct;
                             QuickOrderFormState().order.value.orderAlteration = savedProducts;
                             QuickOrderFormState().order.notifyListeners();
                           }
                         }
                       },
                       onAddImage: (productIndex, side, file) {
                         final product = allProducts[productIndex];
                         
                         if (product.id == 'new') {
                           _handleAddImage(productIndex, side, file);
                         } else {
                           final savedProducts = List<OrderAlterationProduct>.from(QuickOrderFormState().order.value.orderAlteration ?? []);
                           final savedIndex = savedProducts.indexWhere((p) => p.id == product.id);
                           if (savedIndex >= 0) {
                             final savedProduct = savedProducts[savedIndex];

                             if (side == 'Front') {
                               savedProduct.alterfrontImages = [...savedProduct.alterfrontImages ?? [], file];
                             } else {
                               savedProduct.alterbackImages = [...savedProduct.alterbackImages ?? [], file];
                             }
                             savedProducts[savedIndex] = savedProduct;
                             QuickOrderFormState().order.value.orderAlteration = savedProducts;
                             QuickOrderFormState().order.notifyListeners();
                           }
                         }
                       },
                       isTablet: tablet.value,
                     ),
                     SizedBox(height: 20.h),
                   ],
                 ),
               if (alterationProducts.value.isNotEmpty)
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [

                     SizedBox(height: 10.h),
                     // Removed duplicate _ProductListView - using only the first one with allProducts
                   ],
                 ),
               if (savedProducts.isEmpty && alterationProducts.value.isEmpty)
                 _EmptyState(
                   onAdd: () => AlterationAdddDialog(
                     context,
                     onSave: _handleAddProduct,
                   ).show(),
                   isTablet: tablet.value,
                 ),
             ],
           ),
         ),
       ),
    );
  }
}

class _ProductListView extends StatelessWidget {
  final List<OrderAlterationProduct> products;
  final Function(int) onDuplicate;
  final Function(int) onDelete;
  final Function(int, String, int) onRemoveImage;
  final Function(int, String, dynamic) onAddImage;
  final bool isTablet;

  const _ProductListView({
    required this.products,
    required this.onDuplicate,
    required this.onDelete,
    required this.onRemoveImage,
    required this.onAddImage,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    print("🔍 DEBUG: _ProductListView building with ${products.length} products");
    print("🔍 DEBUG: Products: ${products.map((p) => '${p.alterProductName} (${p.id})').toList()}");
    
    return ListView.separated(
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true, // Allow ListView to take only required space
      itemCount: products.length,
      separatorBuilder: (_, __) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final item = products[index];
        print("🔍 DEBUG: Building product item $index: ${item.alterProductName} (${item.id})");
        return _ProductItem(
          product: item,
          index: index,
          onDuplicate: () => onDuplicate(index),
          onDelete: () => onDelete(index),
          onRemoveImage: (side, imageIndex) =>
              onRemoveImage(index, side, imageIndex),
          onAddImage: (side, file) => onAddImage(index, side, file),
          isTablet: isTablet,
        );
      },
    );
  }
}

class _ProductItem extends StatelessWidget {
  final OrderAlterationProduct product;
  final int index;
  final VoidCallback onDuplicate;
  final VoidCallback onDelete;
  final Function(String, int) onRemoveImage;
  final Function(String, dynamic) onAddImage;
  final bool isTablet;

  const _ProductItem({
    required this.product,
    required this.index,
    required this.onDuplicate,
    required this.onDelete,
    required this.onRemoveImage,
    required this.onAddImage,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffCBCBCB)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                height: isTablet ? 60.h : 48.h,
                width: isTablet ? 250.w : 200.w,
                decoration: BoxDecoration(
                  color: const Color(0xffFFAB07),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: ReusableText(
                  text: product.alterProductName,
                  fontSize: isTablet ? 24.sp : 18.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.poppins,
                  color: const Color(0xffFFFFFF),
                  textAlign: TextAlign.center,
                ),
              ),
              Row(
                children: [
                  ShrinkButton(
                    onPressed: onDuplicate,
                    child: Container(
                      padding: EdgeInsets.all(isTablet ? 12.w : 6.w),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xffE8E6EA)),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: ReusableSvg(
                        imageName: SvgImages.copyIcon,
                        fit: isTablet ? BoxFit.contain : BoxFit.none,
                        width: isTablet ? 28.w : 32.w,
                        height: isTablet ? 28.w : 32.w,
                      ),
                    ),
                  ),
                  SizedBox(width: 15.w),
                  ShrinkButton(
                    onPressed: onDelete,
                    child: Container(
                      padding: EdgeInsets.all(isTablet ? 12.w : 6.w),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xffE8E6EA)),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: ReusableSvg(
                        imageName: SvgImages.delete,
                        fit: isTablet ? BoxFit.contain : BoxFit.none,
                        width: isTablet ? 28.w : 32.w,
                        height: isTablet ? 28.w : 32.w,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20.h),
          if (product.alterfrontImages != null)
            DesignImageListWidget(
              title: "Front",
              onRemove: (imageIndex) => onRemoveImage("Front", imageIndex),
              list: product.alterfrontImages!,
              onAdd: (_, file) => onAddImage("Front", file),
            ),
          if (product.alterfrontImages?.isNotEmpty ?? false)
            SizedBox(height: 10.h),
          if (product.alterbackImages != null)
            DesignImageListWidget(
              title: "Back",
              onRemove: (imageIndex) => onRemoveImage("Back", imageIndex),
              list: product.alterbackImages!,
              onAdd: (_, file) => onAddImage("Back", file),
            ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  final bool isTablet;

  const _EmptyState({
    required this.onAdd,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ReusableEmptyBox(productTitle: "Add Product For Alteration"),
        ReusableButton(
          width: 160.w,
          hight: 45.h,
          borderRadius: 12.r,
          onPressed: onAdd,
          fontSize: isTablet ? 18.sp : 14.sp,
          text: "+ Add",
        ),
      ],
    );
  }
}
