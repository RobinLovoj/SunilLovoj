List<ShopProductRole>? shopRole = [
  ShopProductRole(
    isChecked: false,
    finalDiscount: 30,
    shopProductCheckBox: [
      ShopProductCheckBox(
          subLength: 10, totalPrice: 400, subPrice: 225, isChecked: false),
      ShopProductCheckBox(
          subLength: 20, totalPrice: 400, subPrice: 225, isChecked: false),
      ShopProductCheckBox(
          subLength: 10, totalPrice: 400, subPrice: 225, isChecked: false),
    ],
  ),
  ShopProductRole(
    isChecked: false,
    finalDiscount: 30,
    shopProductCheckBox: [
      ShopProductCheckBox(
          subLength: 5, totalPrice: 400, subPrice: 225, isChecked: false),
      ShopProductCheckBox(
          subLength: 10, totalPrice: 400, subPrice: 225, isChecked: false),
      ShopProductCheckBox(
          subLength: 5, totalPrice: 400, subPrice: 225, isChecked: false),
      ShopProductCheckBox(
          subLength: 10, totalPrice: 400, subPrice: 225, isChecked: false),
      ShopProductCheckBox(
          subLength: 20, totalPrice: 400, subPrice: 225, isChecked: false),
    ],
  ),
];

class ShopProductRole {
  final List<ShopProductCheckBox>? shopProductCheckBox;
  final int? finalLength;
  final int? finalDiscount;
  bool isChecked;
  ShopProductRole(
      {this.shopProductCheckBox,
      this.finalDiscount,
      this.finalLength,
      required this.isChecked});
}

class ShopProductCheckBox {
  final bool? isChecked;
  final int? subPrice;
  final int? totalPrice;

  final int? subLength;
  ShopProductCheckBox({
    this.isChecked,
    this.totalPrice,
    this.subLength,
    this.subPrice,
  });
}
