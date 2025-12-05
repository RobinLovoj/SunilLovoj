import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/mock_data/quick_measurements_list.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_contrast_model.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/measrurement_add_dailouge.dart';

class StylietMeasurementsCustom extends HookWidget with ValidationMixin {
  StylietMeasurementsCustom({
    required this.index,
    required this.type,
  });
  final String index;
  final String type;

  @override
  Widget build(BuildContext context) {
    // Debug: Log the incoming parameters
    debugPrint("StylietMeasurementsCustom: index=$index, type=$type");
    
    // Safety check: Validate index before proceeding
    if (type == 'product') {
      final orderProductList = QuickOrderFormState().order.value.orderProduct;
      final parsedIndex = int.tryParse(index) ?? 0;
      
      // Debug: Log the list details
      debugPrint("Product list length: ${orderProductList?.length ?? 0}");
      debugPrint("Parsed index: $parsedIndex");
      
      if (orderProductList == null || orderProductList.isEmpty || parsedIndex >= orderProductList.length) {
        debugPrint("ERROR: Invalid product index $parsedIndex for list with length ${orderProductList?.length ?? 0}");
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: ReusableAppBar(
            title: ReusableText(
              text: 'Measurement/Custom',
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff252836),
            ),
            leading: ReusablebackButton(),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  'Invalid Product Index',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Index $parsedIndex is out of bounds for product list with length ${orderProductList?.length ?? 0}',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600]),
                ),
                SizedBox(height: 16),
                Text(
                  'This usually happens when the product list has changed. Please go back and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Go Back'),
                ),
              ],
            ),
          ),
        );
      }
    } else if (type == 'alteration') {
      final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
      final parsedIndex = int.tryParse(index) ?? 0;
      
      // Debug: Log the list details
      debugPrint("Alteration list length: ${orderAlterationList?.length ?? 0}");
      debugPrint("Parsed index: $parsedIndex");
      
      if (orderAlterationList == null || orderAlterationList.isEmpty || parsedIndex >= orderAlterationList.length) {
        debugPrint("ERROR: Invalid alteration index $parsedIndex for list with length ${orderAlterationList?.length ?? 0}");
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: ReusableAppBar(
            title: ReusableText(
              text: 'Measurement/Custom',
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff252836),
            ),
            leading: ReusablebackButton(),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  'Invalid Alteration Index',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Index $parsedIndex is out of bounds for alteration list with length ${orderAlterationList?.length ?? 0}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                SizedBox(height: 16),
                Text(
                  'This usually happens when the alteration list has changed. Please go back and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Go Back'),
                ),
              ],
            ),
          ),
        );
      }
    }

    var _customerItem = useState<List<QuickMeasurementsList>>([]);
    var _productName = useState<String>('');
    var _product = useState<OrderProduct>(OrderProduct());
    var _form = useState<StylistProductMeasurementOrContrastModel>(
      StylistProductMeasurementOrContrastModel(
        measurement: [],
      ),
    );
    
    // Listen to global state changes to refresh data when needed
    final orderListenable = useListenable(QuickOrderFormState().order);

    useEffect(() {
      print("🔍 DEBUG: ===== measurement_custom_page useEffect START =====");
      print("🔍 DEBUG: Type: $type, Index: $index");
      
      if (type == 'product') {
        // Safe access to orderProduct with bounds checking
        final orderProductList = QuickOrderFormState().order.value.orderProduct;
        print("🔍 DEBUG: orderProductList length: ${orderProductList?.length ?? 0}");
        
        if (orderProductList != null && orderProductList.isNotEmpty) {
          final parsedIndex = int.tryParse(index) ?? 0;
          print("🔍 DEBUG: Parsed index: $parsedIndex");
          
          if (parsedIndex >= 0 && parsedIndex < orderProductList.length) {
            _product.value = orderProductList[parsedIndex];
            _productName.value = _product.value.category ?? '';
            print("🔍 DEBUG: Product loaded: ${_product.value.category}");
            print("🔍 DEBUG: Existing measurements: ${_product.value.orderProductMeasuremnet?.custom?.length ?? 0}");
            
            // Debug existing custom measurements
            if (_product.value.orderProductMeasuremnet?.custom != null) {
              for (final m in _product.value.orderProductMeasuremnet!.custom!) {
                print("🔍 DEBUG: Existing measurement: ${m.mesaurementName} - Size: ${m.size}, Alt1: ${m.alt1}, Alt2: ${m.alt2}");
              }
            }
            
            BlocProvider.of<StylistBloc>(context).add(
              StylistProductMeasurementGetEvent(
                category: _product.value.gender ?? 'Men',
                gender: _product.value.gender ?? 'Men',
              ),
            );
          } else {
            debugPrint("Error: Index $parsedIndex is out of bounds for orderProduct list with length ${orderProductList.length}");
          }
        } else {
          debugPrint("Error: orderProduct list is null or empty");
        }
      } else {
        print("🔍 DEBUG: Alteration type - loading existing measurements");
        _customerItem.value = measurementsStyle.value.map((e) {
          return QuickMeasurementsList(
            image: e.image,
            title: e.title,
          );
        }).toList();
        
        // Load existing alteration measurements
        final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
        if (orderAlterationList != null && orderAlterationList.isNotEmpty) {
          final parsedIndex = int.tryParse(index) ?? 0;
          if (parsedIndex >= 0 && parsedIndex < orderAlterationList.length) {
            final alteration = orderAlterationList[parsedIndex];
            print("🔍 DEBUG: Alteration loaded: ${alteration.alterProductName}");
            print("🔍 DEBUG: Existing alteration measurements: ${alteration.alterProductMeasuremnet?.custom?.length ?? 0}");
            
            // Populate existing measurements
            if (alteration.alterProductMeasuremnet?.custom != null) {
              for (final m in alteration.alterProductMeasuremnet!.custom!) {
                final existingIndex = _customerItem.value.indexWhere((e) => e.title == m.mesaurementName);
                if (existingIndex >= 0) {
                  _customerItem.value[existingIndex].size = m.size;
                  _customerItem.value[existingIndex].alt1 = m.alt1;
                  _customerItem.value[existingIndex].alt2 = m.alt2;
                  print("🔍 DEBUG: Updated existing measurement: ${m.mesaurementName} - Size: ${m.size}");
                } else {
                  // Add new custom measurement
                  _customerItem.value.add(QuickMeasurementsList(
                    id: 'new',
                    title: m.mesaurementName,
                    image: m.mesaurementImage ?? '',
                    size: m.size,
                    alt1: m.alt1,
                    alt2: m.alt2,
                  ));
                  print("🔍 DEBUG: Added new custom measurement: ${m.mesaurementName} - Size: ${m.size}");
                }
              }
              _customerItem.notifyListeners();
            }
          }
        }
      }
      
      print("🔍 DEBUG: ===== measurement_custom_page useEffect END =====");
      return () {};
    }, []);
    
    // Listen to global state changes and refresh data
    useEffect(() {
      print("🔍 DEBUG: ===== Global state change detected =====");
      print("🔍 DEBUG: Refreshing data from global state");
      
      if (type == 'product') {
        final orderProductList = QuickOrderFormState().order.value.orderProduct;
        if (orderProductList != null && orderProductList.isNotEmpty) {
          final parsedIndex = int.tryParse(index) ?? 0;
          if (parsedIndex >= 0 && parsedIndex < orderProductList.length) {
            final updatedProduct = orderProductList[parsedIndex];
            print("🔍 DEBUG: Product updated from global state: ${updatedProduct.category}");
            print("🔍 DEBUG: Updated measurements count: ${updatedProduct.orderProductMeasuremnet?.custom?.length ?? 0}");
            
            // Update local state with fresh data
            _product.value = updatedProduct;
            
            // Refresh measurements if they exist
            if (updatedProduct.orderProductMeasuremnet?.custom != null && 
                updatedProduct.orderProductMeasuremnet!.custom!.isNotEmpty) {
              print("🔍 DEBUG: Refreshing measurements from global state");
              
              // Update existing measurements in _customerItem
              for (final m in updatedProduct.orderProductMeasuremnet!.custom!) {
                final existingIndex = _customerItem.value.indexWhere((e) => e.title == m.mesaurementName);
                if (existingIndex >= 0) {
                  _customerItem.value[existingIndex].size = m.size;
                  _customerItem.value[existingIndex].alt1 = m.alt1;
                  _customerItem.value[existingIndex].alt2 = m.alt2;
                  print("🔍 DEBUG: Updated measurement: ${m.mesaurementName} - Size: ${m.size}");
                }
              }
              _customerItem.notifyListeners();
            }
          }
        }
      } else if (type == 'alteration') {
        final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
        if (orderAlterationList != null && orderAlterationList.isNotEmpty) {
          final parsedIndex = int.tryParse(index) ?? 0;
          if (parsedIndex >= 0 && parsedIndex < orderAlterationList.length) {
            final updatedAlteration = orderAlterationList[parsedIndex];
            print("🔍 DEBUG: Alteration updated from global state: ${updatedAlteration.alterProductName}");
            print("🔍 DEBUG: Updated measurements count: ${updatedAlteration.alterProductMeasuremnet?.custom?.length ?? 0}");
            
            // Refresh measurements if they exist
            if (updatedAlteration.alterProductMeasuremnet?.custom != null && 
                updatedAlteration.alterProductMeasuremnet!.custom!.isNotEmpty) {
              print("🔍 DEBUG: Refreshing alteration measurements from global state");
              
              // Update existing measurements in _customerItem
              for (final m in updatedAlteration.alterProductMeasuremnet!.custom!) {
                final existingIndex = _customerItem.value.indexWhere((e) => e.title == m.mesaurementName);
                if (existingIndex >= 0) {
                  _customerItem.value[existingIndex].size = m.size;
                  _customerItem.value[existingIndex].alt1 = m.alt1;
                  _customerItem.value[existingIndex].alt2 = m.alt2;
                  print("🔍 DEBUG: Updated alteration measurement: ${m.mesaurementName} - Size: ${m.size}");
                }
              }
              _customerItem.notifyListeners();
            }
          }
        }
      }
      
      print("🔍 DEBUG: ===== Global state refresh completed =====");
    }, [orderListenable.value.orderProduct, orderListenable.value.orderAlteration]);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Measurement/Custom',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: BlocConsumer<StylistBloc, StylistState>(
        listener: (context, state) {
          print("🔍 DEBUG: ===== BlocConsumer listener START =====");
          print("🔍 DEBUG: State type: ${state.runtimeType}");
          
          if (state is StylistProductMeasurementGetState && (state.measurements.allMesurments?.length ?? 0) > 0) {
            print("🔍 DEBUG: StylistProductMeasurementGetState received");
            print("🔍 DEBUG: Measurements count: ${state.measurements.allMesurments!.last.measurements?.length ?? 0}");
            
            if (state.measurements.allMesurments!.last.measurements != null &&
                state.measurements.allMesurments!.last.measurements!.isNotEmpty) {
              
              print("🔍 DEBUG: Building _customerItem from server measurements");
              _customerItem.value = state.measurements.allMesurments!.last.measurements!.map((e) {
                String alt1 = '';
                String alt2 = '';
                String size = '';
                
                print("🔍 DEBUG: Processing measurement: ${e.name}");
                
                if (_product.value.orderProductMeasuremnet != null &&
                    (_product.value.orderProductMeasuremnet!.custom?.length ?? 0) > 0) {
                  Custom? item = _product.value.orderProductMeasuremnet!.custom!
                      .where((m) => m.mesaurementName == e.name)
                      .firstOrNull;
                  if (item != null) {
                    alt1 = item.alt1 ?? '';
                    alt2 = item.alt2 ?? '';
                    size = item.size ?? '';
                    print("🔍 DEBUG: Found existing data for ${e.name}: Size=$size, Alt1=$alt1, Alt2=$alt2");
                  } else {
                    print("🔍 DEBUG: No existing data found for ${e.name}");
                  }
                } else {
                  print("🔍 DEBUG: No orderProductMeasuremnet.custom found");
                }
                
                return QuickMeasurementsList(
                  image: e.mesurmentImage,
                  title: e.name,
                  alt1: alt1,
                  alt2: alt2,
                  size: size,
                  id: e.id,
                );
              }).toList();

              // Append any saved custom entries that aren't part of the server-provided template
              print("🔍 DEBUG: Checking for additional custom entries");
              if (_product.value.orderProductMeasuremnet != null &&
                  (_product.value.orderProductMeasuremnet!.custom?.isNotEmpty ?? false)) {
                print("🔍 DEBUG: Found ${_product.value.orderProductMeasuremnet!.custom!.length} custom entries");
                
                for (final c in _product.value.orderProductMeasuremnet!.custom!) {
                  final exists = _customerItem.value.any((x) => (x.title ?? '') == (c.mesaurementName ?? ''));
                  print("🔍 DEBUG: Custom entry: ${c.mesaurementName} - Exists in UI: $exists");
                  
                  if (!exists && ((c.size?.isNotEmpty ?? false) || (c.alt1?.isNotEmpty ?? false) || (c.alt2?.isNotEmpty ?? false))) {
                    print("🔍 DEBUG: Adding new custom entry: ${c.mesaurementName}");
                    _customerItem.value.add(QuickMeasurementsList(
                      id: 'new',
                      title: c.mesaurementName,
                      image: c.mesaurementImage ?? '',
                      size: c.size,
                      alt1: c.alt1,
                      alt2: c.alt2,
                    ));
                  }
                }
              } else {
                print("🔍 DEBUG: No custom entries found in orderProductMeasuremnet");
              }
              
              print("🔍 DEBUG: Final _customerItem count: ${_customerItem.value.length}");
              _customerItem.notifyListeners();
              print("🔍 DEBUG: ===== BlocConsumer listener END =====");
            }
          }
        },
        builder: (ctx, state) {
          return state is StylistProductMeasurementLoadingState
              ? QuickOrderMeasurmentSkeleton()
              : Container(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 7,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        HookBuilder(
                          builder: (ctxb) {
                            return Card(
                              margin: EdgeInsets.all(0),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.w),
                                side: BorderSide(
                                  width: 1.w,
                                  color: Color(0xffABABAB),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 38.w,
                                      width: 120.w,
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12.w),
                                        color: Color(0xffFFAB07),
                                        border: Border.all(
                                          width: 1.w,
                                          color: Color(0xffFFAB07),
                                        ),
                                      ),
                                      child: Center(
                                        child: ReusableText(
                                          text: _productName.value,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.whiteText,
                                          fontFamily: AppFont.poppins,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    _customerItem.value.length > 0
                                        ? ListView.separated(
                                      separatorBuilder: (ctxc, index) => SizedBox(
                                        height: 10.h,
                                      ),
                                      itemCount: _customerItem.value.length,
                                      addAutomaticKeepAlives: false,
                                      addRepaintBoundaries: false,
                                      physics: BouncingScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder: (ctxc, innerIndex) {
                                        var item = _customerItem.value[innerIndex];
                                        return HookBuilder(
                                          builder: (ctxc) {
                                            var _size = useTextEditingController(text: item.size);
                                            var _alt1 = useTextEditingController(text: item.alt1);
                                            var _alt2 = useTextEditingController(text: item.alt2);

                                            // refresh Controller Values

                                            useEffect(() {
                                              _size.text = item.size ?? '';
                                              _alt1.text = item.alt1 ?? '';
                                              _alt2.text = item.alt2 ?? '';
                                              return () {};
                                            }, [item.size, item.alt1, item.alt2]);
                                            return Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    ReusableText(
                                                      text: item.title.toString(),
                                                      color: Color(0xff252836),
                                                      fontSize: 18.sp,
                                                      fontWeight: FontWeight.w500,
                                                      fontFamily: AppFont.poppins,
                                                    ),
                                                    item.id == 'new'
                                                        ? GestureDetector(
                                                      onTap: () {
                                                        _customerItem.value.removeAt(innerIndex);
                                                        _customerItem.notifyListeners();
                                                      },
                                                      child: ClipRRect(
                                                        child: SvgPicture.asset(
                                                          SvgImages.delete,
                                                          fit: BoxFit.none,
                                                        ),
                                                      ),
                                                    )
                                                        : SizedBox.shrink(),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Card(
                                                      elevation: 0,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(16.w),
                                                        side: BorderSide(
                                                          color: Color(0xffc1c5d6),
                                                          width: 1.w,
                                                        ),
                                                      ),
                                                      child: ReusableImage(
                                                        imageUrl: item.image,
                                                        reusableImageType: ReusableImageType.Network,
                                                        height: 79.w,
                                                        width: 79.w,
                                                        boxFit: BoxFit.cover,
                                                        borderRadius: BorderRadius.circular(16.w),
                                                      ),
                                                    ),
                                                    ReusableTextField(
                                                      border: OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color:
                                                              Color(0xff000000).withValues(alpha: 0.9)),
                                                          borderRadius:
                                                          BorderRadius.all(Radius.circular(4.0))),
                                                      boderRadius: 4.w,
                                                      height: 10.h,
                                                      width: 20.w,
                                                      keyboard:
                                                      TextInputType.numberWithOptions(decimal: true),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(8),
                                                      ],
                                                      controller: _size,
                                                      fillColor: Color(0xffFFFFFF),
                                                      hintText: 'Size',
                                                      textFormFiledWidth: 69.w,
                                                      textFormFiledHeight: 42.w,
                                                      textAlign: TextAlign.center,
                                                      contentPadding: EdgeInsets.symmetric(
                                                          horizontal: 6.w, vertical: 3.h),
                                                      hintStyle: TextStyle(
                                                        color: Color(0xffc1c5d6),
                                                        fontSize: 18.sp,
                                                        fontWeight: FontWeight.w500,
                                                        fontFamily: AppFont.poppins,
                                                      ),
                                                      onChanged: (value) {
                                                        _customerItem.value[innerIndex].size = value;
                                                        _customerItem.notifyListeners();
                                                      },
                                                    ),
                                                    ReusableTextField(
                                                      border: OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color:
                                                              Color(0xff000000).withValues(alpha: 0.9)),
                                                          borderRadius:
                                                          BorderRadius.all(Radius.circular(4.0))),
                                                      boderRadius: 4.w,
                                                      height: 10.h,
                                                      width: 20.w,
                                                      fillColor: Color(0xffFFFFFF),
                                                      hintText: 'alt1',
                                                      controller: _alt1,
                                                      keyboard:
                                                      TextInputType.numberWithOptions(decimal: true),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(8),
                                                      ],
                                                      textFormFiledWidth: 69.w,
                                                      textFormFiledHeight: 42.w,
                                                      hintColor: Color(0xffc1c5d6),
                                                      textAlign: TextAlign.center,
                                                      contentPadding: EdgeInsets.symmetric(
                                                          horizontal: 6.w, vertical: 3.h),
                                                      hintStyle: TextStyle(
                                                        color: Color(0xffc1c5d6),
                                                        fontSize: 18.sp,
                                                        fontWeight: FontWeight.w500,
                                                        fontFamily: AppFont.poppins,
                                                      ),
                                                      onChanged: (value) {
                                                        _customerItem.value[innerIndex].alt1 = value;
                                                        _customerItem.notifyListeners();
                                                      },
                                                    ),
                                                    ReusableTextField(
                                                      border: OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color:
                                                              Color(0xff000000).withValues(alpha: 0.9)),
                                                          borderRadius:
                                                          BorderRadius.all(Radius.circular(4.0))),
                                                      boderRadius: 4.w,
                                                      height: 10.h,
                                                      width: 20.w,
                                                      fillColor: Color(0xffFFFFFF),
                                                      hintText: 'alt2',
                                                      controller: _alt2,
                                                      keyboard:
                                                      TextInputType.numberWithOptions(decimal: true),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(8),
                                                      ],
                                                      textFormFiledWidth: 69.w,
                                                      textFormFiledHeight: 42.w,
                                                      textAlign: TextAlign.center,
                                                      contentPadding: EdgeInsets.symmetric(
                                                          horizontal: 6.w, vertical: 3.h),
                                                      hintColor: Color(0xffc1c5d6),
                                                      hintStyle: TextStyle(
                                                        color: Color(0xffc1c5d6),
                                                        fontSize: 18.sp,
                                                        fontWeight: FontWeight.w500,
                                                        fontFamily: AppFont.poppins,
                                                      ),
                                                      onChanged: (value) {
                                                        _customerItem.value[innerIndex].alt2 = value;
                                                        _customerItem.notifyListeners();
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                    )
                                        : Center(
                                      child: ReusableText(
                                        text: "No Measurement Found \nAdd Custom Measurements",
                                        textAlign: TextAlign.center,
                                        maxLines: 4,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 10.h),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          child: GestureDetector(
                                            onTap: () {
                                              StylistMeasurmentDailouge(
                                                lable: "Measurement Name",
                                                imageitle: "Measurement Image",
                                                hinttext: "Enter Measurement Name",
                                                context: context,
                                                onSave: (value) {
                                                  _customerItem.value.add(value);
                                                  _customerItem.notifyListeners();
                                                },
                                              ).show();
                                              ;
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                  width: 1.w,
                                                ),
                                                borderRadius: BorderRadius.all(Radius.circular(15)),
                                              ),
                                              width: 52.w,
                                              height: 52.w,
                                              child: Icon(
                                                Icons.add,
                                                color: AppColor.pinkButton,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        _customerItem.value.any((e) => ((e.size?.length ?? 0) > 0 ||
                            (e.alt1?.length ?? 0) > 0 ||
                            (e.alt2?.length ?? 0) > 0))
                            ? Center(
                          child: Container(
                            width: 161.w,
                            height: 52.h,
                            child: ReusableButton(
                              alignment: Alignment.center,
                              onPressed: () async {
                                bool? result = await showDialog(
                                    context: context,
                                    builder: (BuildContext ct) {
                                      return AlertDialog(
                                        contentPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(32.r)),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: <Widget>[
                                            Container(
                                                height: 60.w,
                                                width: MediaQuery.of(context).size.width,
                                                child: Center(
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.only(
                                                          left: 24.w,
                                                        ),
                                                        child: ReusableText(
                                                          text: 'Confirm',
                                                          textStyle: TextStyle(
                                                            color: Color(0xff0000000),
                                                            fontSize: 20.sp,
                                                            fontWeight: FontWeight.w700,
                                                          ),
                                                          fontFamily: AppFont.poppins,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(right: 24.w),
                                                        child: ReusableCloseIcon(
                                                          onTap: () {
                                                            Navigator.pop(context);
                                                          },
                                                          iconColor: AppColor.pinkButton,
                                                          size: 18.sp,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: 24.w, right: 79.w, top: 20.w, bottom: 20.w),
                                              child: ReusableText(
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.start,
                                                maxLines: 4,
                                                text: 'Do you really want to save Measurments data?',
                                                textStyle: TextStyle(
                                                    color: Color(0xff8C8C8C),
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400),
                                                fontFamily: AppFont.poppins,
                                              ),
                                            ),
                                            Padding(
                                                padding: const EdgeInsets.all(20.0),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                  children: [
                                                    ReusableButton(
                                                      hight: 52.w,
                                                      width: 115.w,
                                                      text: 'Cancel',
                                                      fontSize: 16.sp,
                                                      fontWeight: FontWeight.w600,
                                                      textColor: AppColor.pinkText,
                                                      borderSideColor: AppColor.pinkText,
                                                      buttonBackgroundColor: AppColor.whiteText,
                                                      fontFamily: AppFont.poppins,
                                                      onPressed: () {
                                                        Navigator.of(context, rootNavigator: true)
                                                            .pop(false);
                                                      },
                                                    ),
                                                    ReusableButton(
                                                      hight: 52.w,
                                                      width: 115.w,
                                                      text: 'Save',
                                                      fontSize: 16.sp,
                                                      fontWeight: FontWeight.w600,
                                                      textColor: AppColor.pinkText,
                                                      borderSideColor: AppColor.pinkText,
                                                      buttonBackgroundColor: AppColor.whiteText,
                                                      fontFamily: AppFont.poppins,
                                                                                                              onPressed: () {
                                                          print("🔍 DEBUG: ===== Save button pressed =====");
                                                          print("🔍 DEBUG: _customerItem count: ${_customerItem.value.length}");
                                                          
                                                          // Build new measurements from UI
                                                          final List<StylistProductMeasurement> newMsr = [];
                                                          for (var items in _customerItem.value) {
                                                            print("🔍 DEBUG: Processing item: ${items.title} - Size: ${items.size}, Alt1: ${items.alt1}, Alt2: ${items.alt2}");
                                                            
                                                            if (items.size != null ||
                                                                items.alt1 != null ||
                                                                items.alt2 != null) {
                                                              // FORCE unit and context to NEVER be null
                                                              final measurementUnit = 'cm'; // Always cm, never null
                                                              final measurementContext = type ?? 'product'; // Always string, never null
                                                              
                                                              print("🔍 DEBUG: Creating measurement with FORCED values:");
                                                              print("🔍 DEBUG: - Unit: '$measurementUnit' (type: ${measurementUnit.runtimeType})");
                                                              print("🔍 DEBUG: - Context: '$measurementContext' (type: ${measurementContext.runtimeType})");
                                                              
                                                              newMsr.add(
                                                                StylistProductMeasurement(
                                                                  imageUrl: items.image,
                                                                  type: items.title,
                                                                  unit: measurementUnit,        // FORCED: Always "cm", never null
                                                                  value: items.size ?? '',
                                                                  alt1: items.alt1 ?? '',
                                                                  alt2: items.alt2 ?? '',
                                                                  context: measurementContext,  // FORCED: Always string, never null
                                                                ),
                                                              );
                                                              print("🔍 DEBUG: Added measurement: ${items.title} - Size: ${items.size}, Unit: $measurementUnit, Context: $measurementContext");
                                                            } else {
                                                              print("🔍 DEBUG: Skipped item (no data): ${items.title}");
                                                            }
                                                          }
                                                          
                                                          print("🔍 DEBUG: Total measurements to save: ${newMsr.length}");
                                                          
                                                          // Validate measurements before saving
                                                          for (final measurement in newMsr) {
                                                            print("🔍 DEBUG: Validating measurement: ${measurement.type}");
                                                            print("🔍 DEBUG: - Unit: '${measurement.unit}' (type: ${measurement.unit.runtimeType})");
                                                            print("🔍 DEBUG: - Context: '${measurement.context}' (type: ${measurement.context.runtimeType})");
                                                            print("🔍 DEBUG: - Value: '${measurement.value}' (type: ${measurement.value.runtimeType})");
                                                            
                                                            // Ensure all required fields are properly set
                                                            if (measurement.unit == null || measurement.unit!.isEmpty) {
                                                              measurement.unit = 'cm'; // Default to cm
                                                              print("🔍 DEBUG: Fixed null unit to 'cm'");
                                                            }
                                                            if (measurement.context == null || measurement.context!.isEmpty) {
                                                              measurement.context = type ?? 'product'; // Default context
                                                              print("🔍 DEBUG: Fixed null context to '${measurement.context}'");
                                                            }
                                                            if (measurement.value == null || measurement.value!.isEmpty) {
                                                              measurement.value = ''; // Ensure empty string instead of null
                                                              print("🔍 DEBUG: Fixed null value to empty string");
                                                            }
                                                          }
                                                          
                                                          // Merge into form: remove only entries for this context, keep others
                                                          _form.value.measurement = (_form.value.measurement ?? [])
                                                              .where((m) => m.context != type)
                                                              .toList();
                                                          _form.value.measurement!.addAll(newMsr);
                                                          _form.notifyListeners();
                                                          
                                                          // FINAL VALIDATION: Double-check before API call
                                                          print("🔍 DEBUG: ===== FINAL VALIDATION BEFORE API CALL =====");
                                                          for (final measurement in _form.value.measurement!) {
                                                            print("🔍 DEBUG: Final check - ${measurement.type}:");
                                                            print("🔍 DEBUG: - Unit: '${measurement.unit}' (null: ${measurement.unit == null})");
                                                            print("🔍 DEBUG: - Context: '${measurement.context}' (null: ${measurement.context == null})");
                                                            
                                                            // LAST RESORT: Force values if somehow still null
                                                            if (measurement.unit == null || measurement.unit!.isEmpty) {
                                                              measurement.unit = 'cm';
                                                              print("🔍 DEBUG: LAST RESORT: Fixed unit to 'cm'");
                                                            }
                                                            if (measurement.context == null || measurement.context!.isEmpty) {
                                                              measurement.context = type ?? 'product';
                                                              print("🔍 DEBUG: LAST RESORT: Fixed context to '${measurement.context}'");
                                                            }
                                                          }
                                                          print("🔍 DEBUG: ===== FINAL VALIDATION COMPLETED =====");

                                                        // Persist into global order state for rehydration
                                                        final order = QuickOrderFormState().order.value;
                                                        final productIdx = int.tryParse(index);
                                                        if (productIdx != null &&
                                                            order.orderProduct != null &&
                                                            productIdx >= 0 &&
                                                            productIdx < order.orderProduct!.length) {
                                                          final op = order.orderProduct![productIdx];
                                                          op.orderProductMeasuremnet ??= OrderProductMeasuremnet(custom: []);
                                                          // Replace custom list with current form values mapped to 'Custom'
                                                          op.orderProductMeasuremnet!.custom = _form.value.measurement!
                                                              .where((m) => m.context == type)
                                                              .map((m) => Custom(
                                                            mesaurementName: m.type,
                                                            mesaurementImage: m.imageUrl,
                                                            size: m.value,
                                                            alt1: m.alt1,
                                                            alt2: m.alt2,
                                                          ))
                                                              .toList();
                                                          QuickOrderFormState().order.notifyListeners();
                                                        }

                                                        Navigator.of(context, rootNavigator: true).pop(true);
                                                      },
                                                    ),
                                                  ],
                                                ))
                                          ],
                                        ),
                                      );
                                    });
                                if (result == true &&
                                    _form.value.measurement != null &&
                                    _form.value.measurement!
                                        .where(
                                            (e) => e.value != null || e.alt1 != null || e.alt2 != null)
                                        .length >
                                        0) {
                                  // Safe access to orderProduct or orderAlteration based on type
                                  final parsedIndex = int.tryParse(index) ?? 0;
                                  List<String> voiceNotes = [];
                                  String readyMade = '';
                                  dynamic currentProduct;
                                  List<dynamic>? orderProductList;
                                  
                                  if (type == 'product') {
                                    orderProductList = QuickOrderFormState().order.value.orderProduct;
                                    if (orderProductList == null || orderProductList.isEmpty) {
                                      debugPrint("Error: orderProduct list is null or empty");
                                      return;
                                    }
                                    
                                    if (parsedIndex < 0 || parsedIndex >= orderProductList.length) {
                                      debugPrint("Error: Index $parsedIndex is out of bounds for orderProduct list with length ${orderProductList.length}");
                                      return;
                                    }
                                    
                                    currentProduct = orderProductList[parsedIndex];
                                    voiceNotes = currentProduct
                                        .orderProductMeasuremnet
                                        ?.voiceNote ??
                                        [];
                                    readyMade = currentProduct
                                        .orderProductMeasuremnet
                                        ?.readymade ??
                                        '';
                                  } else if (type == 'alteration') {
                                    final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                                    if (orderAlterationList == null || orderAlterationList.isEmpty) {
                                      debugPrint("Error: orderAlteration list is null or empty");
                                      return;
                                    }
                                    
                                    if (parsedIndex < 0 || parsedIndex >= orderAlterationList.length) {
                                      debugPrint("Error: Index $parsedIndex is out of bounds for orderAlteration list with length ${orderAlterationList.length}");
                                      return;
                                    }
                                    
                                    currentProduct = orderAlterationList[parsedIndex];
                                    voiceNotes = currentProduct
                                        .alterProductMeasuremnet
                                        ?.voiceNote ??
                                        [];
                                    readyMade = currentProduct
                                        .alterProductMeasuremnet
                                        ?.readymade ??
                                        '';
                                  } else {
                                    debugPrint("Error: Unknown type: $type");
                                    return;
                                  }
                                  BlocProvider.of<StylistBloc>(context)
                                      .add(
                                    type == 'product'
                                        ? StylistProductAddMeasurementEvent(
                                      productId: currentProduct.id ?? '',
                                      voiceNotes: voiceNotes,
                                      readyMadeMeasurement: readyMade,
                                      measurements: _form.value.measurement!,
                                      onMeasurementAdded: () {
                                        // Safe update of orderProductMeasuremnet
                                        if (orderProductList != null && parsedIndex < orderProductList.length) {
                                          orderProductList[parsedIndex].orderProductMeasuremnet =
                                              OrderProductMeasuremnet(
                                                  custom: _form.value.measurement!.map((e) {
                                                    return Custom(
                                                      alt1: e.alt1 ?? '',
                                                      alt2: e.alt2 ?? '',
                                                      size: e.value ?? '',
                                                      mesaurementImage: e.imageUrl,
                                                      mesaurementName: e.type,
                                                    );
                                                  }).toList());
                                          QuickOrderFormState().order.notifyListeners();
                                        }
                                        context.pop();
                                        context.pop();
                                      },
                                    )
                                        : StylistAlterationMeasurementAddEvent(
                                      customerId: QuickOrderFormState().order.value.orderCustomer?.id ?? '',
                                      orderId: QuickOrderFormState().order.value.id ?? '',
                                      products: [
                                        {
                                          "productId": QuickOrderFormState()
                                              .order
                                              .value
                                              .orderAlteration?[int.tryParse(index) ?? 0]?.id ?? '',
                                          "name": QuickOrderFormState()
                                              .order
                                              .value
                                              .orderAlteration?[int.tryParse(index) ?? 0]?.alterProductName ?? '',
                                          "MeasurmentVoiceRecording": voiceNotes.isNotEmpty ? voiceNotes.first : null,
                                          "MeasurmentSizePreference": readyMade,
                                          "mesurments": _form.value.measurement!
                                              .map((e) => {
                                            "mesurmentName": e.type,
                                            "mesurmentNumber": e.context,
                                            if (e.imageUrl != null) "mesurmentImage": e.imageUrl,
                                            if ((e.imageUrl == null || e.imageUrl!.isEmpty) && e.alt1 != null)
                                              "customerOwnMeasurmentImage": e.alt1,
                                            "size": e.value,
                                            "alt1": e.alt1,
                                            "alt2": e.alt2,
                                          })
                                              .toList(),
                                        }
                                      ],
                                      onSuccess: () {
                                        // Update local state for tick and ui - safe access
                                        final orderAlterationList = QuickOrderFormState().order.value.orderAlteration;
                                        final parsedIndex = int.tryParse(index) ?? 0;
                                        if (orderAlterationList != null && parsedIndex < orderAlterationList.length) {
                                          orderAlterationList[parsedIndex].alterProductMeasuremnet =
                                              OrderProductMeasuremnet(
                                                  custom: _form.value.measurement!.map((e) {
                                                    return Custom(
                                                      alt1: e.alt1 ?? '',
                                                      alt2: e.alt2 ?? '',
                                                      size: e.value ?? '',
                                                      mesaurementImage: e.imageUrl,
                                                      mesaurementName: e.type,
                                                    );
                                                  }).toList());
                                          QuickOrderFormState().order.notifyListeners();
                                        }
                                        context.pop();
                                        context.pop();
                                      },
                                    ),
                                  );
                                }
                              },
                              text: 'Save',
                              fontSize: 16.sp,
                              loadingColorRightDot: AppColor.white,
                              loadingColorLeftDot: AppColor.white,
                              isLoading: state is StylistProductMeasurementAddingState,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.poppins,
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
              ],
            ),
          );
          // : Center(
          //     child: ReusableText(
          //       textAlign: TextAlign.center,
          //       text: "No Measurment Setup Is Available For this Product.",
          //       maxLines: 2,
          //       fontSize: 16.sp,
          //       fontWeight: FontWeight.w400,
          //       color: AppColor.black,
          //       fontFamily: AppFont.poppins,
          //     ),
          //   );
        },
      ),
    );
  }
}

class CutomMesaurments {
  String title;

  List<QuickMeasurementsList> styles;
  CutomMesaurments({
    required this.title,
    required this.styles,
  });
}