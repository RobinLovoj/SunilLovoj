List<ProductDetailsList> productList = [
  ProductDetailsList(title: 'Fabric Category', sub_title: 'Shirting'),
  ProductDetailsList(title: 'Fabric Sub-Category', sub_title: 'Limited'),
  ProductDetailsList(title: 'Fabric Material', sub_title: 'Saree'),
  ProductDetailsList(title: 'Fabric Brand', sub_title: 'ALUMO'),
  ProductDetailsList(title: 'Fabric Pattern', sub_title: 'Plain'),
  ProductDetailsList(title: 'Fabric Types', sub_title: 'Oxford'),
  ProductDetailsList(title: 'Fabric Characterstics', sub_title: 'Easy Iron'),
  ProductDetailsList(title: 'Fabric Season', sub_title: 'Summer'),
  ProductDetailsList(title: 'Fabric Location', sub_title: 'Bhubaneshwar'),
  ProductDetailsList(title: 'Shop Type', sub_title: 'Wholesaler'),
];

class ProductDetailsList {
  String title;
  String sub_title;
  ProductDetailsList({required this.title, required this.sub_title});
}
