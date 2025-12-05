import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_measurement_product_box.dart';

class StylistMeasurementContrastListPage extends HookWidget {
  final String type;
  const StylistMeasurementContrastListPage({
    super.key,
    this.type = 'contrast',
  });

  @override
  Widget build(BuildContext context) {
    final _productName = useTextEditingController();
    var _filterList = useState<List<SearchItem>>([]);
    final _searchPoduct = useTextEditingController();
    var _productList = useState<List<OrderProduct>>([]);
    var _alterList = useState<List<OrderAlterationProduct>>([]);
    final tablet = useListenable(isTablet);
    // Rebuild on global order changes
    final orderListenable = useListenable(QuickOrderFormState().order);
    // Products | Alteration toggle (only for measurement/instruction)
    final selectedTab = useState<String>('product');

    useEffect(() {
      Future.microtask(() {
        print("🔍 DEBUG: ===== measurement_contrast_list useEffect =====");
        
        if (QuickOrderFormState().order.value.orderProduct != null &&
            QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
          _productList.value = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
          print("🔍 DEBUG: Products loaded: ${_productList.value.length}");
        } else {
          _productList.value = [];
          print("🔍 DEBUG: No products found");
        }
        
        if (QuickOrderFormState().order.value.orderAlteration != null &&
            QuickOrderFormState().order.value.orderAlteration!.isNotEmpty) {
          // Remove duplicates from alteration list
          final rawAlterations = QuickOrderFormState().order.value.orderAlteration ?? [];
          print("🔍 DEBUG: Raw alterations count: ${rawAlterations.length}");
          print("🔍 DEBUG: Raw alterations: ${rawAlterations.map((p) => '${p.alterProductName} (${p.id})').toList()}");
          
          // Create a map to remove duplicates based on ID
          final Map<String, OrderAlterationProduct> uniqueAlterations = {};
          for (final alteration in rawAlterations) {
            final key = alteration.id ?? alteration.alterProductName ?? '';
            if (key.isNotEmpty && !uniqueAlterations.containsKey(key)) {
              uniqueAlterations[key] = alteration;
            } else if (key.isNotEmpty) {
              print("🔍 DEBUG: Duplicate alteration found and removed: ${alteration.alterProductName} (${alteration.id})");
            }
          }
          
          _alterList.value = uniqueAlterations.values.toList();
          print("🔍 DEBUG: Unique alterations loaded: ${_alterList.value.length}");
          print("🔍 DEBUG: Unique alterations: ${_alterList.value.map((p) => '${p.alterProductName} (${p.id})').toList()}");
        } else {
          _alterList.value = [];
          print("🔍 DEBUG: No alterations found");
        }
        
        print("🔍 DEBUG: ===== useEffect completed =====");
      });
      return null;
    }, [orderListenable.value.orderProduct, orderListenable.value.orderAlteration]);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: type == 'contrast' ? 'Contrast' : 'Measurement/Spl. Instruction',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
        actions: [
          // Debug: Add refresh button to test data loading
          IconButton(
            onPressed: () {
              print("🔍 DEBUG: Refresh button pressed");
              print("🔍 DEBUG: Current orderProduct: ${QuickOrderFormState().order.value.orderProduct?.length ?? 0}");
              print("🔍 DEBUG: Current orderAlteration: ${QuickOrderFormState().order.value.orderAlteration?.length ?? 0}");
              
              // Force refresh by updating the lists
              if (QuickOrderFormState().order.value.orderProduct != null) {
                _productList.value = List.from(QuickOrderFormState().order.value.orderProduct!);
                _productList.notifyListeners();
              }
              if (QuickOrderFormState().order.value.orderAlteration != null) {
                _alterList.value = List.from(QuickOrderFormState().order.value.orderAlteration!);
                _alterList.notifyListeners();
              }
            },
            icon: Icon(Icons.refresh, color: AppColor.pinkButton),
          ),
        ],
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 24.h,
          ),
          height: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Toggle only when showing measurement/instruction
                if (type != 'contrast')
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => selectedTab.value = 'product',
                          child: Container(
                            height: 40.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selectedTab.value == 'product' ? AppColor.pinkButton : Colors.white,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(color: AppColor.pinkButton),
                            ),
                            child: ReusableText(
                              text: 'Products (${(QuickOrderFormState().order.value.orderProduct?.length ?? 0)})',
                              color: selectedTab.value == 'product' ? Colors.white : AppColor.pinkButton,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => selectedTab.value = 'alteration',
                          child: Container(
                            height: 40.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selectedTab.value == 'alteration' ? AppColor.pinkButton : Colors.white,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(color: AppColor.pinkButton),
                            ),
                            child: ReusableText(
                              text: 'Alteration (${(QuickOrderFormState().order.value.orderAlteration?.length ?? 0)})',
                              color: selectedTab.value == 'alteration' ? Colors.white : AppColor.pinkButton,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                if (type != 'contrast') SizedBox(height: 12.h),
                ReusableSearchBox(
                  textController: _searchPoduct,
                  searchHint: "Search Product Name",
                  onSearchTap: (query) {
                    if (selectedTab.value == 'product') {
                      if (QuickOrderFormState().order.value.orderProduct != null &&
                          QuickOrderFormState().order.value.orderProduct!.isNotEmpty) {
                        if (query.replaceAll(" ", "").isNotEmpty) {
                          List<OrderProduct> _tmp = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
                          _productList.value =
                              _tmp.where((e) => (e.productName ?? e.category ?? '').toLowerCase().contains(query.toLowerCase())).toList();
                          _productList.notifyListeners();
                        } else {
                          _productList.value = List.from(QuickOrderFormState().order.value.orderProduct ?? []);
                          _productList.notifyListeners();
                        }
                      }
                    } else {
                      // alteration search
                      if (QuickOrderFormState().order.value.orderAlteration != null &&
                          QuickOrderFormState().order.value.orderAlteration!.isNotEmpty) {
                        if (query.replaceAll(" ", "").isNotEmpty) {
                          List<OrderAlterationProduct> _tmp =
                              List.from(QuickOrderFormState().order.value.orderAlteration ?? []);
                          _alterList.value = _tmp
                              .where((e) => (e.alterProductName ?? '').toLowerCase().contains(query.toLowerCase()))
                              .toList();
                          _alterList.notifyListeners();
                        } else {
                          _alterList.value = List.from(QuickOrderFormState().order.value.orderAlteration ?? []);
                          _alterList.notifyListeners();
                        }
                      }
                    }
                  },
                  onSearchQuery: (value) {},
                ),
                SizedBox(
                  height: tablet.value ? 20.h : 10.h,
                ),
                _filterList.value.isEmpty || _productName.text.isEmpty
                    ? // primary list rendering
                    (type == 'contrast'
                        ? _buildProductList(context, tablet.value, _productList.value)
                        : (selectedTab.value == 'product'
                            ? _buildProductList(context, tablet.value, _productList.value)
                            : _buildAlterationList(context, tablet.value, _alterList.value)))
                    : SearchResultWidget(
                        resultTitle: _productName.text,
                        resultCount: _filterList.value.length.toString(),
                        items: _filterList.value,
                        onSelected: (item) {},
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductList(BuildContext context, bool isTablet, List<OrderProduct> list) {
    if (list.isEmpty) {
      return Center(
        child: Text("No Products Added yet", style: TextStyle(color: AppColor.black)),
      );
    }

    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) => SizedBox(
        height: 20.h,
      ),
      reverse: true,
      itemCount: type == 'contrast' ? list.where((e) => (e.appointmentContrast?.length ?? 0) > 0).length : list.length,
      itemBuilder: (context, index) {
        var item = (type == 'contrast' ? list.where((e) => (e.appointmentContrast?.length ?? 0) > 0) : list).toList()[index];
        return HookBuilder(
          builder: (context) {
            return BlocConsumer<StylistBloc, StylistState>(
              listener: (context, state) {},
              builder: (context, state) {
                return Stack(
                  children: [
                    StylistProductListItemCardWidget(
                      item: item,
                      onCardTap: type == 'contrast'
                          ? () {
                              if ((QuickOrderFormState().order.value.orderProduct?.length ?? 0) > 0) {
                                int i = QuickOrderFormState().order.value.orderProduct!.indexOf(item);
                                context.push("${AppRouteName.stylistproductContrast}/${i}");
                              }
                            }
                          : null,
                      showButton: type != 'contrast',
                      onMeasurementTap: () {
                        final orderProductList = QuickOrderFormState().order.value.orderProduct;
                        if (orderProductList != null && orderProductList.isNotEmpty) {
                          // Find the correct index by searching for the item
                          int correctIndex = -1;
                          for (int i = 0; i < orderProductList.length; i++) {
                            if (orderProductList[i] == item) {
                              correctIndex = i;
                              break;
                            }
                          }
                          
                          if (correctIndex != -1) {
                            context.push("${AppRouteName.stylistmeasurmentMainPage}/${correctIndex}/product");
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Product not found in order. Please refresh and try again.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('No products found in order.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      onContrastTap: () {
                        final orderProductList = QuickOrderFormState().order.value.orderProduct;
                        if (orderProductList != null && orderProductList.isNotEmpty) {
                          // Find the correct index by searching for the item
                          int correctIndex = -1;
                          for (int i = 0; i < orderProductList.length; i++) {
                            if (orderProductList[i] == item) {
                              correctIndex = i;
                              break;
                            }
                          }
                          
                          if (correctIndex != -1) {
                            context.push("${AppRouteName.stylistproductInstruction}/${correctIndex}");
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Product not found in order. Please refresh and try again.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('No products found in order.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),
                    // Debug right tick logic for products
                    (() {
                      final hasProductMeasurement = item.orderProductMeasuremnet != null &&
                          ((item.orderProductMeasuremnet!.custom != null && item.orderProductMeasuremnet!.custom!.isNotEmpty) ||
                              (item.orderProductMeasuremnet!.voiceNote != null && item.orderProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                              (item.orderProductMeasuremnet!.readymade != null && item.orderProductMeasuremnet!.readymade!.isNotEmpty));
                      
                      final hasProductInstruction = item.ordereProductSpeacialInstruction != null &&
                          (item.ordereProductSpeacialInstruction!.isNotEmpty &&
                              item.ordereProductSpeacialInstruction!.every((e) =>
                                  (e.pictures != null && e.pictures!.isNotEmpty) ||
                                  (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                                  (e.notes != null && e.notes!.isNotEmpty) ||
                                  (e.drawings != null && e.drawings!.isNotEmpty)));
                      
                      final shouldShowTick = hasProductMeasurement || hasProductInstruction;
                      
                      print("🔍 DEBUG: Right tick logic for product ${item.category}:");
                      print("🔍 DEBUG: - hasProductMeasurement: $hasProductMeasurement");
                      print("🔍 DEBUG: - hasProductInstruction: $hasProductInstruction");
                      print("🔍 DEBUG: - shouldShowTick: $shouldShowTick");
                      print("🔍 DEBUG: - custom measurements: ${item.orderProductMeasuremnet?.custom?.length ?? 0}");
                      print("🔍 DEBUG: - voice notes: ${item.orderProductMeasuremnet?.voiceNote?.length ?? 0}");
                      print("🔍 DEBUG: - readymade: ${item.orderProductMeasuremnet?.readymade?.isNotEmpty ?? false}");
                      print("🔍 DEBUG: - instruction count: ${item.ordereProductSpeacialInstruction?.length ?? 0}");
                      
                      return shouldShowTick
                          ? Positioned(
                              top: 5,
                              right: 5,
                              child: Container(
                                padding: EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            )
                          : SizedBox.shrink();
                    })()
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildAlterationList(BuildContext context, bool isTablet, List<OrderAlterationProduct> list) {
    print("🔍 DEBUG: _buildAlterationList called with ${list.length} items");
    print("🔍 DEBUG: List items: ${list.map((p) => '${p.alterProductName} (${p.id})').toList()}");
    
    if (list.isEmpty) {
      return Center(
        child: Text("No Alteration Added yet", style: TextStyle(color: AppColor.black)),
      );
    }

    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) => SizedBox(
        height: 20.h,
      ),
      reverse: true,
      itemCount: list.length,
      itemBuilder: (context, index) {
        print("🔍 DEBUG: Building alteration item $index: ${list[index].alterProductName} (${list[index].id})");
        final item = list[index];
        final hasMeasurement = item.alterProductMeasuremnet != null &&
            ((item.alterProductMeasuremnet!.custom?.isNotEmpty ?? false) ||
                (item.alterProductMeasuremnet!.voiceNote?.isNotEmpty ?? false) ||
                (item.alterProductMeasuremnet!.readymade?.isNotEmpty ?? false));
        final hasInstruction = item.alterProductSpeacialInstruction != null &&
            item.alterProductSpeacialInstruction!.any((e) =>
                (e.pictures?.isNotEmpty ?? false) ||
                (e.voiceNotes?.isNotEmpty ?? false) ||
                (e.notes?.isNotEmpty ?? false) ||
                (e.drawings?.isNotEmpty ?? false));
        
        // Debug right tick logic
        print("🔍 DEBUG: Right tick logic for ${item.alterProductName}:");
        print("🔍 DEBUG: - hasMeasurement: $hasMeasurement");
        print("🔍 DEBUG: - alterProductMeasuremnet: ${item.alterProductMeasuremnet != null}");
        print("🔍 DEBUG: - custom measurements: ${item.alterProductMeasuremnet?.custom?.length ?? 0}");
        print("🔍 DEBUG: - voice notes: ${item.alterProductMeasuremnet?.voiceNote?.length ?? 0}");
        print("🔍 DEBUG: - readymade: ${item.alterProductMeasuremnet?.readymade?.isNotEmpty ?? false}");
        print("🔍 DEBUG: - hasInstruction: $hasInstruction");
        print("🔍 DEBUG: - alterProductSpeacialInstruction: ${item.alterProductSpeacialInstruction != null}");
        if (item.alterProductSpeacialInstruction != null) {
          print("🔍 DEBUG: - instruction count: ${item.alterProductSpeacialInstruction!.length}");
          for (int i = 0; i < item.alterProductSpeacialInstruction!.length; i++) {
            final inst = item.alterProductSpeacialInstruction![i];
            print("🔍 DEBUG: - Instruction $i: pictures=${inst.pictures?.length ?? 0}, notes=${inst.notes?.length ?? 0}, voice=${inst.voiceNotes?.length ?? 0}, drawings=${inst.drawings?.length ?? 0}");
          }
        }

        return Stack(
          children: [
            Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(23.w),
                border: Border.all(color: const Color(0xffCBCBCB)),
                color: Colors.white,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: isTablet ? 120.w : 100.w,
                          height: isTablet ? 139.w : 110.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            color: const Color(0xffEDEDED),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: (item.alterfrontImages?.isNotEmpty ?? false)
                              ? ReusableImage(
                                  imageUrl: item.alterfrontImages!.first,
                                  reusableImageType: ReusableImageType.Network,
                                  gaplessPlayback: true,
                                  boxFit: BoxFit.fitHeight,
                                )
                              : Center(child: ReusableSvg(imageName: SvgImages.defaultUploadImage)),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(color: const Color(0xffffab07), borderRadius: BorderRadius.circular(10.r)),
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                                child: ReusableText(
                                  text: item.alterProductName ?? 'Alteration',
                                  color: Colors.white,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              ReusableText(
                                text: 'Front: ${(item.alterfrontImages?.length ?? 0)} | Back: ${(item.alterbackImages?.length ?? 0)}',
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            ReusableButton(
                              borderRadius: 10.r,
                              onPressed: () {
                                final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                                if (orderAlterationList != null && index >= 0 && index < orderAlterationList.length) {
                                  context.push("${AppRouteName.stylistmeasurmentMainPage}/${index}/alteration");
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Invalid alteration index. Cannot access measurements.'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              hight: isTablet ? 50.h : 40.h,
                              width: isTablet ? 220.w : 155.w,
                              fontSize: isTablet ? 16.sp : 14.sp,
                              borderSideColor: AppColor.pinkButton,
                              buttonBackgroundColor: Colors.white,
                              textColor: AppColor.pinkButton,
                              text: '+ Measurement',
                            ),
                            // Show green tick only when measurement is complete
                            if (hasMeasurement)
                              Positioned(
                                top: 0, 
                                right: 0, 
                                child: Container(
                                  padding: EdgeInsets.all(4.w),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 16.sp,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        Stack(
                          children: [
                            ReusableButton(
                              borderRadius: 10.r,
                              onPressed: () {
                                final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                                if (orderAlterationList != null && index >= 0 && index < orderAlterationList.length) {
                                  context.push("${AppRouteName.stylistproductInstruction}/${index}?type=alteration");
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Invalid alteration index. Cannot access instructions.'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              hight: isTablet ? 50.h : 40.h,
                              width: isTablet ? 220.w : 155.w,
                              fontSize: isTablet ? 16.sp : 14.sp,
                              borderSideColor: AppColor.pinkButton,
                              buttonBackgroundColor: Colors.white,
                              textColor: AppColor.pinkButton,
                              text: '+ Spl. Instruction',
                            ),
                            // Show green tick only when instruction is complete
                            if (hasInstruction)
                              Positioned(
                                top: 0, 
                                right: 0, 
                                child: Container(
                                  padding: EdgeInsets.all(4.w),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 16.sp,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

          ],
        );
      },
    );
  }
}
