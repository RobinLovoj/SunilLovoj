class CutterItem {
  final String pId;
  final String orderId;
  final String cuttingTask;
  final String fabDashNo;
  final String fabCutting;
  final String fabAvailable;
  final String product;
  final String deliveryDate;
  final String warehouseNumber;
  final String rackNumber;
  final String rollNumber;
  final String status;
  final String imageUrl;

  CutterItem({
    required this.pId,
    required this.orderId,
    required this.cuttingTask,
    required this.fabDashNo,
    required this.fabCutting,
    required this.fabAvailable,
    required this.product,
    required this.deliveryDate,
    required this.warehouseNumber,
    required this.rackNumber,
    required this.rollNumber,
    required this.status,
    required this.imageUrl,
  });
}

List<CutterItem> cutterList = [
  CutterItem(
      pId: 'D105/4325/1',
      orderId: '4325',
      cuttingTask: 'Cutting Task #1',
      fabDashNo: 'D100F23',
      fabCutting: '2  Mtr',
      fabAvailable: '82  Mtr',
      product: 'Shirt',
      deliveryDate: '2023-11-15',
      warehouseNumber: 'W45',
      rackNumber: 'r23',
      rollNumber: 'r54',
      status: 'Not Deliver',
      imageUrl:
          'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png'),
  CutterItem(
      pId: 'D107/4345/2',
      orderId: '5326',
      cuttingTask: 'Cutting Task #2',
      fabDashNo: 'D100F43',
      fabCutting: '5  Mtr',
      fabAvailable: '92  Mtr',
      product: 'Blouse',
      deliveryDate: '2023-11-16',
      warehouseNumber: 'W87',
      rackNumber: 'r51',
      rollNumber: 'r21',
      status: 'Delivered',
      imageUrl:
          'https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png'),
];

class CutterFiltterItem {
  String title;
  String key;
  String value;
  CutterFiltterItem({
    required this.title,
    required this.key,
    required this.value,
  });
}

List<CutterFiltterItem> cutterFilterItem = [
  CutterFiltterItem(title: 'New to Old', key: 'NewToOld', value: ''),
  CutterFiltterItem(title: 'Old to New ', key: 'NewToOld', value: ''),
  CutterFiltterItem(title: 'Warehouse', key: 'Warehouse', value: ''),
];

class WareHouseList {
  String title;
  String key;
  String value;
  WareHouseList({
    required this.title,
    required this.key,
    required this.value,
  });
}

List<WareHouseList> wareHouseList = [
  WareHouseList(title: 'bksd', key: 'bksd', value: ''),
  WareHouseList(title: 'jljk', key: 'jljk', value: ''),
];
