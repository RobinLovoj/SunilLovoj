// ignore_for_file: public_member_api_docs, sort_constructors_first
List<FilterItem> findFabricFilterData = [
  FilterItem(title: 'Category', key: 'category', value: ''),
  FilterItem(title: 'Brands', key: 'brand', value: ''),
  FilterItem(title: 'Colors', key: 'color', value: ''),
  FilterItem(title: 'Sub-Category', key: 'fabricSubCategory', value: ''),
  FilterItem(title: 'Material', key: 'material', value: ''),
  FilterItem(title: 'Patterns', key: 'pattern', value: ''),
  FilterItem(title: 'Fabric Types', key: 'fabricType', value: ''),
  FilterItem(
      title: 'Fabric Characteristics', key: 'characteristics', value: ''),
  FilterItem(title: 'Fabric Season', key: 'season', value: ''),
  FilterItem(title: 'GSM', key: 'gms', value: ''),
  FilterItem(title: 'Location', key: 'location', value: ''),
  FilterItem(title: 'Delivery Time', key: 'deliveryTime', value: ''),
  FilterItem(title: 'Price', key: 'proce', value: ''),
  FilterItem(title: 'Discounts/Offers', key: 'discount', value: ''),
  FilterItem(title: 'Shop Types', key: 'shopTypes', value: ''),
];

class FilterItem {
  String title;
  String key;
  String value;
  FilterItem({
    required this.title,
    required this.key,
    required this.value,
  });
}
