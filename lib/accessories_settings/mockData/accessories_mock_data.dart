class AccessoriesDetailsList {
  final String productName;
  final String quantity;
  final String gender;
  final String hsnSacCode;
  final String productDiscription;

  AccessoriesDetailsList({
    required this.productName,
    required this.quantity,
    required this.gender,
    required this.hsnSacCode,
    required this.productDiscription,
  });
}

AccessoriesDetailsList showAccessoriesDetails = AccessoriesDetailsList(
  productName: "Shirt",
  quantity: "10",
  gender: "Men",
  hsnSacCode: "AB12345",
  productDiscription: "Lorem ipsum dolor sit amet, consectetur ",
);
