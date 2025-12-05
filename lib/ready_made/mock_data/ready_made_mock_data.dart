class ReadyMadeDetailsList {
  final String productName;
  final String gender;
  final String hsnSacCode;
  final String productDiscription;

  final List<ShowReadyMadeDetails> tableData;

  ReadyMadeDetailsList({required this.productName, required this.gender, required this.hsnSacCode, required this.productDiscription, required this.tableData});
}

class ShowReadyMadeDetails {
  final String size;
  final String quantity;

  ShowReadyMadeDetails({
    required this.size,
    required this.quantity,
  });
}

ReadyMadeDetailsList showreadyMadeDetails = ReadyMadeDetailsList(
  productName: "Shirt",
  gender: "Men",
  hsnSacCode: "AB12345",
  productDiscription: "Lorem ipsum dolor sit amet, consectetur ",
  tableData: [
    ShowReadyMadeDetails(
      size: "XS",
      quantity: "10",
    ),
    ShowReadyMadeDetails(
      size: "S",
      quantity: "10",
    ),
    ShowReadyMadeDetails(
      size: "M",
      quantity: "10",
    ),
    ShowReadyMadeDetails(
      size: "L",
      quantity: "10",
    ),
    ShowReadyMadeDetails(
      size: "XL",
      quantity: "10",
    ),
    ShowReadyMadeDetails(
      size: "XXL",
      quantity: "10",
    ),
  ],
);
