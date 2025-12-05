List<MyOrderModelUI> salesmyOrderData = [
  MyOrderModelUI(
    orderId: 'IN1021127',
    orderStatus: 'Incomplete',
    // userEmail: 'bijay@gmail.com',
    userName: 'Bijay Sahoo',
    // userNumber: '9876786545',
    productDetails: [
      ProductItem(
        pId: '645',
        productName: 'Pant',
        fabricName: 'Rayon',
        fabricMaterial: 'Rayon',
        fabricQuantity: '1',
        orderStatus: 5,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
      ProductItem(
        pId: '559',
        productName: 'Kurta',
        fabricName: 'Silk',
        fabricMaterial: 'Silk',
        fabricQuantity: '4',
        orderStatus: 3,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
      ProductItem(
        pId: '457',
        productName: 'Shirt',
        fabricName: 'Cotton',
        fabricMaterial: 'Cotton',
        fabricQuantity: '2',
        orderStatus: 1,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
    ],
  ),
  MyOrderModelUI(
    orderId: 'IN1022128',
    orderStatus: 'In-Progress',
    // userEmail: 'piyush@gmail.com',
    userName: 'Atul',
    // userNumber: '8872386545',
    productDetails: [
      ProductItem(
        pId: '457',
        productName: 'Shirt',
        fabricName: 'Cotton',
        fabricMaterial: 'Cotton',
        fabricQuantity: '2',
        orderStatus: 1,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
      ProductItem(
        pId: '635',
        productName: 'Pant',
        fabricName: 'Rayon',
        fabricMaterial: 'Rayon',
        fabricQuantity: '1',
        orderStatus: 5,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
    ],
  ),
  MyOrderModelUI(
    orderId: 'IN1022129',
    orderStatus: 'In-Progress',
    // userEmail: 'swati@gmail.com',
    userName: 'Swati',
    // userNumber: '8992386539',
    productDetails: [
      ProductItem(
        pId: '456',
        productName: 'Pant',
        fabricName: 'Rayon',
        fabricMaterial: 'Rayon',
        fabricQuantity: '3',
        orderStatus: 2,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
      ProductItem(
        pId: '559',
        productName: 'Kurta',
        fabricName: 'Silk',
        fabricMaterial: 'Silk',
        fabricQuantity: '4',
        orderStatus: 3,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
    ],
  ),
  MyOrderModelUI(
    orderId: 'IN1032330',
    orderStatus: 'Incomplete',
    // userEmail: 'jyoti@gmail.com',
    userName: 'Jyoti',
    // userNumber: '88723286545',
    productDetails: [
      ProductItem(
        pId: '55',
        productName: 'Kurta',
        fabricName: 'Silk',
        fabricMaterial: 'Silk',
        fabricQuantity: '4',
        orderStatus: 3,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
      ProductItem(
        pId: '757',
        productName: 'Shirt',
        fabricName: 'Cotton',
        fabricMaterial: 'Cotton',
        fabricQuantity: '2',
        orderStatus: 1,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
      ProductItem(
        pId: '4325',
        productName: 'Pant',
        fabricName: 'Rayon',
        fabricMaterial: 'Rayon',
        fabricQuantity: '1',
        orderStatus: 5,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
      ),
    ],
  ),
  MyOrderModelUI(
    orderId: 'IN1022131',
    orderStatus: 'Returned',
    // userEmail: 'ram@gmail.com',
    userName: 'Ram',
    // userNumber: '8872386545',
    productDetails: [
      ProductItem(
        pId: '45',
        productName: 'Shirt',
        orderStatus: 4,
        deliveryDate: '2023-06-19',
        orderDate: '2023-06-19',
        quanityType: 'mtr',
        fabricName: 'Cotton',
        fabricMaterial: 'Cotton',
        fabricQuantity: '2',
      )
    ],
  ),
];

class MyOrderModelUI {
  String userName;
  String orderId;
  // String userEmail;
  // String userNumber;
  String orderStatus;

  final List<ProductItem> productDetails;

  MyOrderModelUI({
    required this.userName,
    required this.orderId,
    // required this.userEmail,
    // required this.userNumber,
    required this.orderStatus,
    required this.productDetails,
  });
}

class ProductItem {
  String pId;
  String productName;
  String fabricName;
  String fabricMaterial;
  String fabricQuantity;
  String quanityType;
  String orderDate;
  String deliveryDate;
  int orderStatus;
  ProductItem({
    required this.pId,
    required this.productName,
    required this.fabricName,
    required this.fabricMaterial,
    required this.fabricQuantity,
    required this.quanityType,
    required this.orderDate,
    required this.deliveryDate,
    required this.orderStatus,
  });
}
