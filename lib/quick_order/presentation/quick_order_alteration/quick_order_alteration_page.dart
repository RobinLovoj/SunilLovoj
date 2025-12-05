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
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/alteration/alteration_product_add_response.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/alteration/alteration_dialog_page.dart';
import 'package:lovoj/quick_order/widget/alteration/alteration_image_upload_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AddAlterationPage extends HookWidget {
  const AddAlterationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final alterationProducts = useState<List<OrderAlterationProduct>>(
      QuickOrderFormState().order.value.orderAlteration ?? [],
    );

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
      alterationProducts.value = [
        ...alterationProducts.value,
        OrderAlterationProduct(
          id: 'new',
          alterProductName: value.productName,
          alterfrontImages: value.frontImages,
          alterbackImages: value.backImages,
          alterProductMeasuremnet: OrderProductMeasuremnet(),
          alterProductSpeacialInstruction: [],
        )
      ];

      alterationProducts.notifyListeners();
    }

    void _handleDuplicateProduct(int index) {
      final product = alterationProducts.value[index];
      alterationProducts.value = [
        ...alterationProducts.value,
        OrderAlterationProduct(
          id: 'new',
          alterProductName: product.alterProductName,
          alterbackImages: product.alterbackImages?.toList(),
          alterfrontImages: product.alterfrontImages?.toList(),
        ),
      ];
    }

    Future<void> _handleDeleteProduct(int index) async {
      final shouldDelete = await deleteAlterationProduct(context);
      if (shouldDelete) {
        alterationProducts.value = [
          ...alterationProducts.value.sublist(0, index),
          ...alterationProducts.value.sublist(index + 1),
        ];
      }
    }

    void _handleRemoveImage(int productIndex, String side, int imageIndex) {
      final products = alterationProducts.value;
      final product = products[productIndex];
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

    void _handleAddImage(int productIndex, String side, dynamic file) {
      final products = alterationProducts.value;
      final product = products[productIndex];

      if (side == 'Front') {
        product.alterfrontImages = [...product.alterfrontImages ?? [], file];
      } else {
        product.alterbackImages = [...product.alterbackImages ?? [], file];
      }

      alterationProducts.value = [...products];
    }

    bool _hasChanges() {
      final original = QuickOrderFormState().order.value.orderAlteration ?? [];
      return original.length != alterationProducts.value.length;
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
            onPressed: () => AlterationAdddDialog(
              context,
              onSave: _handleAddProduct,
            ).show(),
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
        BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (context, state) {},
          buildWhen: (previous, current) =>
              current is QuickOrderAlterationSavingState,
          builder: (context, state) {
            final hasValidProducts = alterationProducts.value.any((e) =>
                e.id == 'new' &&
                e.alterProductName != null &&
                ((e.alterbackImages?.isNotEmpty ?? false) ||
                    (e.alterfrontImages?.isNotEmpty ?? false)));

            return ReusableButton(
              width: tablet.value ? 200.w : 160.w,
              hight: 48.h,
              isLoading: state is QuickOrderAlterationSavingState,
              onPressed: hasValidProducts
                  ? () {
                      final newProducts = alterationProducts.value
                          .where((e) => e.id == 'new')
                          .toList();
                      if (newProducts.isEmpty) {
                        ReusableSnackbar(
                          message: "No New Alteration Product is Added",
                          isError: true,
                          isDefault: false,
                        ).showSnackMessage();
                        return;
                      }

                      BlocProvider.of<QuickOrderBloc>(context).add(
                        AlterationProductEvent(
                          context: context,
                          customerId: QuickOrderFormState()
                              .order
                              .value
                              .orderCustomer!
                              .id!,
                          product: newProducts,
                        ),
                      );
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
      body: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 20.h,
        ),
        child: alterationProducts.value.isNotEmpty
            ? _ProductListView(
                products: alterationProducts.value,
                onDuplicate: _handleDuplicateProduct,
                onDelete: _handleDeleteProduct,
                onRemoveImage: _handleRemoveImage,
                onAddImage: _handleAddImage,
                isTablet: tablet.value,
              )
            : _EmptyState(
                onAdd: () => AlterationAdddDialog(
                  context,
                  onSave: _handleAddProduct,
                ).show(),
                isTablet: tablet.value,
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
    return ListView.separated(
      physics: const ClampingScrollPhysics(),
      itemCount: products.length,
      separatorBuilder: (_, __) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final item = products[index];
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
