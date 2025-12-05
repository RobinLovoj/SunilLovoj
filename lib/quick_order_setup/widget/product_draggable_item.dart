part of '../presentation/product_setup/library/quick_order_setup_library_add.dart';

class ProductSubStyleItemDraggable extends HookWidget {
  final ProductSubcategory item;
  final List<ProductStyle>? existingStyle;
  final Function(List<ProductStyle>?) onCheck;
  final Function(int) onStyleTap;
  final Function() onAddNew;
  final Function(int) onDelete;

  const ProductSubStyleItemDraggable({
    Key? key,
    required this.item,
    required this.existingStyle,
    required this.onCheck,
    required this.onStyleTap,
    required this.onAddNew,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      child: ProductSubStyleItem(
        item: item,
        existingStyle: existingStyle,
        onCheck: onCheck,
        onStyleTap: onStyleTap,
        onAddNew: onAddNew,
        onDelete: onDelete,
      ),
    );
  }
}
