import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_state.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_delivery.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class DeliveryBottomSheet extends HookWidget {
  final BuildContext parentContext;
  final MyOrderAdminDeliveryEvent event;
  final VoidCallback onSuccess;
  final VoidCallback onDeliveryChange;
  final OfflineCustomer item;

  const DeliveryBottomSheet({
    required this.parentContext,
    required this.event,
    required this.onSuccess,
    required this.onDeliveryChange,
    required this.item,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final orderBLoc = useMemoized(() => sl<MyOrderBloc>());
    final _selectedItem = useState<List<String>>([]);
    final _totalItem = useState<int>(0);
    final amountController = useTextEditingController();

    void _initializeItems() {
      _totalItem.value = 0;
      _selectedItem.value = [];

      // Initialize products
      if (item.productData?.isNotEmpty == true && item.productData![0].product?.isNotEmpty == true) {
        _totalItem.value += item.productData![0].product!.length.toInt();
        _selectedItem.value = [item.productData![0].product!.first.id!];
      }

      // Initialize alterations
      if (item.producAltreationtData?.isNotEmpty == true && item.producAltreationtData![0].alteration?.isNotEmpty == true) {
        _totalItem.value += item.producAltreationtData![0].alteration!.length.toInt();
        _selectedItem.value = [item.producAltreationtData![0].alteration!.first.id!];
      }

      // Initialize readymade products
      if (item.readymadeProductData?.isNotEmpty == true && item.readymadeProductData![0].products?.isNotEmpty == true) {
        _totalItem.value += item.readymadeProductData![0].products!.length.toInt();
      }

      // Initialize readymade accessories
      if (item.readymadeAccessoriesData?.isNotEmpty == true &&
          item.readymadeAccessoriesData![0].accessories?.isNotEmpty == true) {
        _totalItem.value += item.readymadeAccessoriesData![0].accessories!.length.toInt();
      }
    }

    void _handleCheckboxChange(String id) {
      if (_selectedItem.value.contains(id)) {
        _selectedItem.value.remove(id);
      } else {
        _selectedItem.value.add(id);
      }
      _selectedItem.notifyListeners();
    }

    useEffect(() {
      _initializeItems();
      return () {};
    }, []);

    void _handleSuccess(MyOrderAdminDeliveryResponse data) {
      if (data.updatedQuickOrderStatus?.deliveryStatus?.isNotEmpty == true) {
        item.quickOrderStatus?.deliveryStatus =
            data.updatedQuickOrderStatus!.deliveryStatus!.map((e) => CutterStatus.fromJson(e.toJson())).toList();
        onSuccess();
        onDeliveryChange();
      } else {
        // Fallback: if API does not echo deliveryStatus, update locally to reflect UI immediately
        try {
          final now = DateTime.now();
          final current = List<CutterStatus>.from(item.quickOrderStatus?.deliveryStatus ?? []);
          for (final pid in _selectedItem.value) {
            if (current.indexWhere((s) => s.productId == pid) == -1) {
              current.add(CutterStatus(status: 'Completed', productId: pid, timmer: now));
            }
          }
          item.quickOrderStatus?.deliveryStatus = current;
          onSuccess();
          onDeliveryChange();
        } catch (_) {}
      }

      // Proactively mark delivery via status-change endpoint so stepper and sockets update
      try {
        for (final pid in _selectedItem.value) {
          orderBLoc.add(MyOrderProductStatusChangeEvent(
            productId: pid,
            id: item.id ?? '',
            role: 'delivery',
          ));
        }
      } catch (_) {}

      if (data.updatedInvoice?.invoiceData?.coastSection?.isNotEmpty == true) {
        item.billingData?[0].coastSection = [
          CoastSection.fromJson(data.updatedInvoice!.invoiceData!.coastSection!.firstOrNull!.toJson())
        ];
        onDeliveryChange();
      }
    }

    void _handleSubmit() {
      if (_selectedItem.value.isEmpty) {
        ReusableSnackbar(
          message: "Select Product to be Delivered",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if (amountController.text.isEmpty) {
        ReusableSnackbar(
          message: "Enter Collected Amount to Proceed",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      final pendingAmount = double.parse(
        (item.billingData?.isNotEmpty ?? false) && (item.billingData![0].coastSection?.isNotEmpty ?? false)
            ? item.billingData![0].coastSection![0].pendingAmount?.toString() ?? "0"
            : "0",
      );

      final collectedAmount = double.parse(amountController.text);

      if (collectedAmount > pendingAmount) {
        ReusableSnackbar(
          message: "Collected Amount Can't be More then Pending Amount",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      orderBLoc.add(
        event.copyWith(
          productIds: _selectedItem.value,
          pendingAmount: (pendingAmount - collectedAmount).toString(),
          callback: (data) {
            // Return selected productIds so parent can update stepper immediately (close only the sheet)
            Navigator.of(context).pop(List<String>.from(_selectedItem.value));
            _handleSuccess(data);
          },
        ),
      );
    }

    return BlocConsumer<MyOrderBloc, MyOrderState>(
      bloc: orderBLoc,
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          width: double.maxFinite,
          height: _calculateSheetHeight(_totalItem.value, context),
          padding: EdgeInsets.only(
            left: 28.w,
            right: 28.w,
            top: 10.h,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildHeader(context),
                SizedBox(height: 10.h),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildProductList(item, _selectedItem, _handleCheckboxChange),
                        _buildAlterationList(item, _selectedItem, _handleCheckboxChange),
                        _buildReadymadeProductList(item, _selectedItem, _handleCheckboxChange),
                        _buildAccessoriesList(item, _selectedItem, _handleCheckboxChange),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                _buildBottomControls(context, state, amountController, _handleSubmit),
              ],
            ),
          ),
        );
      },
    );
  }

  double _calculateSheetHeight(int itemCount, BuildContext context) {
    final baseHeight = itemCount >= 3 ? 850.h : (itemCount == 2 ? 700.h : (itemCount == 1 ? 600.h : 300.h));
    return baseHeight + MediaQuery.of(context).viewInsets.bottom;
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ReusableText(
          text: "Delivery",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textStyle: TextStyle(
            fontSize: 20.sp,
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontFamily: AppFont.poppins,
          ),
        ),
        ReusableCloseIcon(
          onTap: () => Navigator.pop(context),
          iconColor: AppColor.pinkButton,
          size: 24.sp,
        ),
      ],
    );
  }

  Widget _buildProductList(
      OfflineCustomer item, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    if (item.productData?.isEmpty == true || item.productData![0].product?.isEmpty == true) {
      return const SizedBox.shrink();
    }

    final undeliveredProducts = item.productData![0].product!
        .where((e) => item.quickOrderStatus?.deliveryStatus?.where((qe) => qe.productId == e.id).isEmpty ?? true)
        .toList();

    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: 15.h),
      itemCount: undeliveredProducts.length,
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, i) {
        final product = undeliveredProducts[i];
        return _buildProductItem(product, selectedItem, onCheckboxChange);
      },
    );
  }

  Widget _buildProductItem(
      Product product, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ReusableImage(
                reusableImageType: ReusableImageType.Network,
                imageUrl: product.fabricImage ?? product.customerOwnFabricImage ?? '',
                height: 99.h,
                width: 99.w,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 92.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffffab07),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        child: ReusableText(
                          textAlign: TextAlign.center,
                          text: product.name ?? '',
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 9.h),
                  _buildProductDetailRow('Fabric Name: ${product.fabricName}'),
                  _buildProductDetailRow('Fabric Material: ${product.fabricMaterial}'),
                  _buildProductDetailRow(
                    "Fabric Quantity: ${product.fabricQuantity}/${product.quantityType}",
                    isMultiLine: false,
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: _buildCheckbox(product.id ?? '', selectedItem, onCheckboxChange),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildProductDetailRow(String text, {bool isMultiLine = true}) {
    return Column(
      children: [
        ReusableText(
          text: text,
          fontSize: 12.sp,
          maxLines: isMultiLine ? 2 : 1,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        SizedBox(height: 1.h),
      ],
    );
  }

  Widget _buildAlterationList(
      OfflineCustomer item, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    if (item.producAltreationtData?.isEmpty == true || item.producAltreationtData![0].alteration?.isEmpty == true) {
      return const SizedBox.shrink();
    }

    final undeliveredAlterations = item.producAltreationtData![0].alteration!
        .where((e) => item.quickOrderStatus?.deliveryStatus?.where((qe) => qe.productId == e.id).isEmpty ?? true)
        .toList();

    return Column(
      children: [
        SizedBox(height: 15.h),
        ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 15.h),
          itemCount: undeliveredAlterations.length,
          padding: EdgeInsets.zero,
          physics: const BouncingScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, i) {
            final alteration = undeliveredAlterations[i];
            return _buildAlterationItem(alteration, selectedItem, onCheckboxChange);
          },
        ),
      ],
    );
  }

  Widget _buildAlterationItem(
      ProductAlteration alteration, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    return SizedBox(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 10.w,
            children: [
              Expanded(
                flex: 9,
                child: Container(
                  width: 220.w,
                  height: 38.h,
                  decoration: BoxDecoration(
                    color: const Color(0xffffab07),
                    borderRadius: BorderRadius.circular(10.w),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  child: Center(
                    child: ReusableText(
                      textAlign: TextAlign.center,
                      text: alteration.name?.toString().toTitleCase() ?? '',
                      maxLines: 1,
                      fontSize: (alteration.name?.length ?? 0) > 8 ? 12.sp : 13.sp,
                      color: Colors.white,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: _buildCheckbox(alteration.id ?? '', selectedItem, onCheckboxChange),
              )
            ],
          ),
          SizedBox(height: 10.h),
          _buildAlterationImages(alteration),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  Widget _buildAlterationImages(ProductAlteration alteration) {
    final hasFrontImages =
        alteration.categories?.firstOrNull?.alteration?.firstOrNull?.alterationFrontImage?.isNotEmpty == true;
    final hasBackImages =
        alteration.categories?.firstOrNull?.alteration?.firstOrNull?.alterationBackImage?.isNotEmpty == true;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (hasFrontImages)
          _buildAlterationImageSection('Front', alteration.categories!.first.alteration!.first.alterationFrontImage!),
        if (hasFrontImages && hasBackImages) SizedBox(width: 10.w),
        if (hasBackImages)
          _buildAlterationImageSection('Back', alteration.categories!.first.alteration!.first.alterationBackImage!),
      ],
    );
  }

  Widget _buildAlterationImageSection(String label, List<String> images) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: label,
          fontSize: 16.sp,
          textAlign: TextAlign.start,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w600,
          maxLines: 1,
        ),
        SizedBox(height: 5.h),
        ReusableImage(
          imageUrl: images[0],
          boxFit: BoxFit.cover,
          height: 97.h,
          width: 97.w,
          borderRadius: BorderRadius.circular(10.r),
        ),
        if (images.length > 1) ...[
          SizedBox(height: 5.h),
          _buildThumbnailImages(images),
        ],
      ],
    );
  }

  Widget _buildThumbnailImages(List<String> images) {
    return Row(
      children: [
        SizedBox(height: 27.h),
        ReusableImage(
          imageUrl: images[1],
          boxFit: BoxFit.cover,
          height: 46.h,
          width: 47.w,
          borderRadius: BorderRadius.circular(10.r),
        ),
        if (images.length > 2) ...[
          SizedBox(width: 5.w),
          Stack(
            children: [
              ReusableImage(
                imageUrl: images[2],
                boxFit: BoxFit.cover,
                height: 46.h,
                width: 47.w,
                borderRadius: BorderRadius.circular(10.r),
              ),
              if (images.length > 3)
                Container(
                  height: 46.h,
                  width: 47.w,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Center(
                    child: ReusableText(
                      text: '+${images.length - 3}',
                      color: AppColor.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
                  ),
                )
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildReadymadeProductList(
      OfflineCustomer item, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    if (item.readymadeProductData?.isEmpty == true || item.readymadeProductData![0].products?.isEmpty == true) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(height: 15.h),
        ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 15.h),
          itemCount: item.readymadeProductData![0].products!.length,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, i) {
            final product = item.readymadeProductData![0].products![i];
            return _buildReadymadeProductItem(product, selectedItem, onCheckboxChange);
          },
        ),
      ],
    );
  }

  Widget _buildReadymadeProductItem(ReadymadeProductDatumProduct product, ValueNotifier<List<String>> selectedItem,
      Function(String) onCheckboxChange) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ReusableImage(
                reusableImageType: ReusableImageType.Network,
                imageUrl:
                    product.productImage ?? 'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                height: 99.h,
                width: 99.w,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 102.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffffab07),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        child: ReusableText(
                          textAlign: TextAlign.center,
                          text: product.productName,
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 9.h),
                  ReusableText(
                    text: 'Price: ${product.productPrice}',
                    fontSize: 16.sp,
                    maxLines: 1,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  SizedBox(height: 1.h),
                  ReusableText(
                    text: _buildSizeText(product.size),
                    fontSize: 12.sp,
                    maxLines: 2,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: _buildCheckbox(product.id ?? '', selectedItem, onCheckboxChange),
            )
          ],
        ),
      ],
    );
  }

  String _buildSizeText(dynamic size) {
    if (size == null) return "M : 1";

    return size.m != null
        ? "M : ${size.m}"
        : size.l != null
            ? "L : ${size.l}"
            : size.s != null
                ? "S : ${size.s}"
                : size.xl != null
                    ? "XL : ${size.xl}"
                    : size.xxl != null
                        ? "XXL : ${size.xxl}"
                        : size.xxxl != null
                            ? "XXXL : ${size.xxxl}"
                            : size.xs != null
                                ? "XS : ${size.xs}"
                                : "M : 1";
  }

  Widget _buildAccessoriesList(
      OfflineCustomer item, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    if (item.readymadeAccessoriesData?.isEmpty == true ||
        item.readymadeAccessoriesData![0].accessories?.isEmpty == true) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(height: 15.h),
        ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 15.h),
          itemCount: item.readymadeAccessoriesData![0].accessories!.length,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, i) {
            final accessory = item.readymadeAccessoriesData![0].accessories![i];
            return _buildAccessoryItem(accessory, selectedItem, onCheckboxChange);
          },
        ),
      ],
    );
  }

  Widget _buildAccessoryItem(
      Accessory accessory, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ReusableImage(
                reusableImageType: ReusableImageType.Network,
                imageUrl: accessory.accessoriesImage ??
                    'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                height: 99.h,
                width: 99.w,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 102.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffffab07),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        child: ReusableText(
                          textAlign: TextAlign.center,
                          text: accessory.accessoriesName,
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 9.h),
                  ReusableText(
                    text: 'Price: ${accessory.accessoriesPrice}',
                    fontSize: 16.sp,
                    maxLines: 1,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  SizedBox(height: 1.h),
                  ReusableText(
                    text: 'Quantity: ${accessory.quantity}',
                    fontSize: 12.sp,
                    maxLines: 2,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: _buildCheckbox(accessory.id ?? '', selectedItem, onCheckboxChange),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildCheckbox(String id, ValueNotifier<List<String>> selectedItem, Function(String) onCheckboxChange) {
    return Checkbox(
      value: selectedItem.value.contains(id),
      activeColor: AppColor.pinkButton,
      side: BorderSide(width: 0.8.w, color: Colors.black),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5.r),
        side: BorderSide(width: 0.5.w, color: Colors.black),
      ),
      onChanged: (_) => onCheckboxChange(id),
    );
  }

  Widget _buildBottomControls(
      BuildContext context, MyOrderState state, TextEditingController amountController, VoidCallback onSubmit) {
    final pendingAmount =
        item.billingData?.isNotEmpty == true ? (item.billingData![0].coastSection?[0].pendingAmount ?? '0') : "??";

    return SizedBox(
      width: double.maxFinite,
      child: Column(
        spacing: 10.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReusableRichText(
            richData: [
              RichTextModel(
                textColor: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
                text: 'Pending Amount: ₹ ',
              ),
              RichTextModel(
                text: pendingAmount,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
                textColor: const Color(0XFFC80404),
              )
            ],
          ),
          _buildAmountInputField(amountController),
          _buildSubmitButton(state, onSubmit),
          _buildPaymentLinkButton(context),
          SizedBox(height: MediaQuery.of(context).padding.bottom.h),
        ],
      ),
    );
  }

  Widget _buildAmountInputField(TextEditingController controller) {
    return ReusableTextField(
      controller: controller,
      width: double.maxFinite,
      hintText: "Enter Collected Amount",
      maxLine: 1,
      isLabelExcluded: false,
      validationType: TextFormFieldInputValidationType.Number,
      keyboard: TextInputType.numberWithOptions(decimal: true),
      color: AppColor.pinkButton,
      hintStyle: TextStyle(
        fontSize: 14.sp,
        color: const Color(0xff8C8C8C),
        fontWeight: FontWeight.w400,
        fontFamily: AppFont.poppins,
      ),
      boderRadius: 12.w,
      border: OutlineInputBorder(
        borderSide: BorderSide(
          width: 1.w,
          color: const Color(0xffE7E7F6),
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  Widget _buildSubmitButton(MyOrderState state, VoidCallback onSubmit) {
    return ReusableButton(
      isBoxDecoration: true,
      isLoading: state is MyOrderDeliveryLoading,
      onPressed: onSubmit,
      text: 'Collect Amount',
      fontSize: 16.sp,
      width: double.maxFinite,
      fontWeight: FontWeight.w600,
      textColor: AppColor.whiteText,
      borderSideColor: AppColor.pinkButtonShadowColor,
      fontFamily: AppFont.poppins,
    );
  }

  Widget _buildPaymentLinkButton(BuildContext context) {
    return ReusableButton(
      width: double.maxFinite,
      isBoxDecoration: false,
      onPressed: () {
        Navigator.pop(context);
        _createPaymentLink(context);
      },
      text: 'Create Payment Link',
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      textColor: AppColor.pinkText,
      fontFamily: AppFont.poppins,
      borderSideColor: AppColor.pinkButtonShadowColor,
      buttonBackgroundColor: AppColor.whiteText,
    );
  }

  void _createPaymentLink(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
          height: 375.h,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "Create Payment Link",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableCloseIcon(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    iconColor: AppColor.pinkButton,
                    size: 24.sp,
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableTextField(
                excludedLabelText: 'Purpose of Payment',
                excludedLabelStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
                hintText: "Enter Purpose of Payment",
                maxLine: 3,
                isLabelExcluded: true,
                color: AppColor.pinkButton,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xff8C8C8C),
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
                boderRadius: 12.w,
                border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffE7E7F6),
                    ),
                    borderRadius: BorderRadius.circular(12.r)),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableTextField(
                excludedLabelText: 'Amount',
                excludedLabelStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
                hintText: "₹0",
                maxLine: 3,
                isLabelExcluded: true,
                color: AppColor.pinkButton,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xff8C8C8C),
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
                boderRadius: 12.w,
                border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffE7E7F6),
                    ),
                    borderRadius: BorderRadius.circular(12.w)),
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableButton(
                isBoxDecoration: true,
                hight: 52.h,
                onPressed: () {
                  Navigator.pop(context);
                  copyShare(context);
                },
                text: 'Generate Link',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                textColor: AppColor.whiteText,
                borderSideColor: AppColor.pinkButtonShadowColor,
                fontFamily: AppFont.poppins,
              ),
            ],
          ),
        )).simple();
  }

  void copyShare(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
          height: 280.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "Create Payment Link",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableCloseIcon(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    iconColor: AppColor.pinkButton,
                    size: 24.sp,
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableText(
                text: "Amount",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text:
                    "₹${item.billingData != null && item.billingData!.isNotEmpty ? item.billingData![0].coastSection![0].pendingAmount : "??"}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black.withValues(alpha: 0.50),
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableText(
                text: "Payment Link",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: "https://razorpay.com/payment-links/",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.black.withValues(alpha: 0.50),
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: ReusableButton(
                        hight: 43.h,
                        width: 142.w,
                        isBoxDecoration: true,
                        boxShadowColor: AppColor.white,
                        buttonBackgroundColor: AppColor.white,
                        textColor: AppColor.pinkText,
                        onPressed: () async {},
                        prefixIcon: Icon(
                          Icons.copy_outlined,
                          color: AppColor.pinkText,
                          size: 18.sp,
                        ),
                        text: " Copy Link",
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Expanded(
                    flex: 1,
                    child: ReusableButton(
                      hight: 43.h,
                      width: 142.w,
                      isBoxDecoration: true,
                      onPressed: () async {},
                      prefixIcon: Icon(
                        Icons.share_outlined,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                      text: " Share Link",
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        )).simple();
  }
}
