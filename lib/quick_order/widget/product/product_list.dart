class AllProductList {
  List<ProductList>? customiseLeft;
  List<ProductList>? customiseRight;

  List<ProductList>? contrastLeft;
  List<ProductList>? contrastRight;

  AllProductList({
    this.customiseLeft,
    this.customiseRight,
    this.contrastLeft,
    this.contrastRight,
  });
}

List<AllProductList> productList = [
  AllProductList(
    customiseLeft: [
      ProductList(title: 'Fit'),
      ProductList(title: 'Placket'),
      ProductList(title: 'Collar'),
      ProductList(title: 'Back'),
      ProductList(title: 'Sleeves'),
    ],
    customiseRight: [
      ProductList(title: 'Bottom Cut'),
      ProductList(title: 'Cuff'),
      ProductList(title: 'Monogram'),
      ProductList(title: 'Pocket'),
      ProductList(title: 'Button'),
    ],
    contrastLeft: [
      ProductList(title: 'Embroidery'),
      ProductList(title: 'Customize\nCuff'),
    ],
    contrastRight: [
      ProductList(title: 'Collar\nContrast'),
      ProductList(title: 'Buttons &\nThreads'),
    ],
  ),
];

class ProductList {
  String? title;
  ProductList({
    this.title,
  });
}
