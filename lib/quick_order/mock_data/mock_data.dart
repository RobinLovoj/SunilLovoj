import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

List<ContrastVarientItem> cuffContrastVarientList = [
  ContrastVarientItem(image: 'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702631828346.png', name: 'All'),
  ContrastVarientItem(
      image: "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702632191381.png", name: 'Inner Fabric'),
];

List<ContrastVarientItem> collarContrastVarientList = [
  ContrastVarientItem(image: "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702632229330.jpg", name: 'All'),
  ContrastVarientItem(
      image: "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702632250332.jpg", name: 'Inner Fabric'),
];
List<ContrastVarientItem> lapelContrastVarientList = [
  ContrastVarientItem(image: "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702636297148.png", name: 'Flap'),
  ContrastVarientItem(
      image: "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702636328861.png", name: 'Lapel'),
];

class ContrastVarientItem {
  final String image;
  final String name;

  ContrastVarientItem({required this.image, required this.name});
}

class MenAiSimulationList {
  String title;
  List<String> subtitle;

  MenAiSimulationList({
    required this.title,
    required this.subtitle,
  });
}

List<MenAiSimulationList> menAiSimulationList = [
  MenAiSimulationList(subtitle: ['Straight', 'Moderate', 'Leaning', 'Broad'], title: 'Shoulder'),
  MenAiSimulationList(subtitle: ['Sturdy', 'Moderate', 'Bulky'], title: 'Chest'),
  MenAiSimulationList(subtitle: ['Thin', 'Average', 'Large'], title: 'Abdomen'),
  MenAiSimulationList(subtitle: ['Narrow', 'Moderately', 'Average', 'Wide'], title: 'Waist'),
  MenAiSimulationList(subtitle: ['Slim', 'Regular', 'Stocky', 'Heavy'], title: 'Body Type')
];

List<MenAiSimulationList> womenAiSimulationList = [
  MenAiSimulationList(subtitle: ['Straight', 'Moderate', 'Tilted', 'Broad'], title: 'Shoulder'),
  MenAiSimulationList(subtitle: ['Small', 'Average', 'Moderately Full'], title: 'Breast'),
  MenAiSimulationList(subtitle: ['Moderate', 'Moderate Lage', 'Large'], title: 'Abdomen'),
  MenAiSimulationList(subtitle: ['Narrow', 'Moderately Narrow', 'Average', 'Wide'], title: 'Waist'),
  MenAiSimulationList(subtitle: ['Narrow', 'Moderately', 'Average', 'Wide'], title: 'Hips'),
  MenAiSimulationList(subtitle: ['Slim', 'Regular', 'Stocky', 'Heavy'], title: 'Body Type')
];

List<String> suitung = [
  "Blazers",
  "Suits",
  "Sherwani Set",
  "Tuxedo Women Blazer (Formal Suit)",
  "Women Formal Pant",
  "Women Blazer (Tuxedo)",
  "Women Pants (Tuxedo)",
  "Women Vest (Tuxedo) Blazer",
  "Trouser (Casual and Trouser Style)",
  "Ceremonial Blazer",
  "Ceremonial Pant",
  "Ceremonial Vest",
  "Blazer (Tuxedo)",
  "Pants (Tuxedo)",
  "Vest (Tuxedo)",
];
List<String> shirting = [
  "Formal blouses",
  "shirt",
  "polo shirts",
  "T-shirt",
  "Women Shirt",
  "Women Causal Shirt",
  "Women Sweatshirt",
  "Top Shirt",
  "T-shirt",
  "Casual Shirt",
  "Polo Shirt",
  "Ceremonial Shirt",
];
List<String> lining = [
  "Blazers",
  "Dress/Gown",
  "Suits",
  "Sherwani Set",
  "Skirt (Formal)",
  "Petticoat",
  "Ceremonial Blouse",
  "Formal Blouse",
  "Ceremonial Suit",
];
List<String> sportswear = [
  "Jogger",
  "Shorts",
];
List<String> sarees = [
  "Saree / Lehenga",
];
List<String> printed = [
  "Blouse (Formal)",
  "Dress/Gown",
  "Kurti/Kurtas Set",
  "Shirt",
  "Skirt (Formal)",
  "Dress",
  "Anarkali Suit",
  "Pant (Anarkali Suit)",
  "Skirt (Anarkali Suit)",
  "Dupattas (Anarkali Suit)",
  "Ceremonial Blouse",
  "Sarees",
  "Ceremonial Suit",
  "Kurti (Ceremonial Suit)",
];
List<String> jeans = [
  "Jeans",
  "women jeans",
];
List<String> leather = [
  "Blazers",
  "Jackets",
  "Pants",
  "Trousers",
  "Shorts",
  "Skirt (Formal) Tuxedo",
];
List<String> others = [
  "pajama",
  "Gown",
  "Dress",
  "abaya",
];

String getProductCategoryType(String productName) {
  print("Selecting category ${productName}");
  if (suitung
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Suiting';
  } else if (shirting
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Shirting';
  } else if (lining
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Linning';
  } else if (sportswear
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Sportswear';
  } else if (sarees
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Sarees';
  } else if (printed
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Printed';
  } else if (jeans
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Jeans';
  } else if (leather
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Leather';
  } else if (others
          .where((e) => e.toString().trim().toLowerCase().contains(productName.toString().trim().toLowerCase()))
          .length >
      0) {
    return 'Others';
  } else {
    return 'Shirting';
  }
}

bool enabled(int index) {
  switch (index) {
    case 0:
      return true;
    case 1:
      return QuickOrderFormState().order.value.orderCustomer != null &&
          QuickOrderFormState().order.value.orderCustomer!.id!.isNotEmpty;
    case 2:
      return QuickOrderFormState().order.value.orderCustomer != null &&
          QuickOrderFormState().order.value.orderCustomer!.id!.isNotEmpty;
    case 3:
      return ((QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty) ||
          (QuickOrderFormState().order.value.orderAlteration != null &&
              QuickOrderFormState().order.value.orderAlteration!.isNotEmpty));

    // case 4:
    //   return ((QuickOrderFormState().order.value.orderProduct != null &&
    //           QuickOrderFormState().order.value.orderProduct!.isNotEmpty) ||
    //       (QuickOrderFormState().order.value.orderAlteration != null &&
    //           QuickOrderFormState().order.value.orderAlteration!.isNotEmpty));

    case 4:
      return QuickOrderFormState().order.value.orderCustomer != null &&
          QuickOrderFormState().order.value.orderCustomer!.id!.isNotEmpty;
    case 5:
      return ((QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty &&
              QuickOrderFormState().order.value.orderProduct!.every(
                    (element) => ((element.orderProductMeasuremnet != null &&
                            ((element.orderProductMeasuremnet!.custom != null &&
                                    element.orderProductMeasuremnet!.custom!.isNotEmpty) ||
                                (element.orderProductMeasuremnet!.voiceNote != null &&
                                    element.orderProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                                (element.orderProductMeasuremnet!.readymade != null &&
                                    element.orderProductMeasuremnet!.readymade!.isNotEmpty))) ||
                        (element.ordereProductSpeacialInstruction != null &&
                            element.ordereProductSpeacialInstruction!.any((e) =>
                                (e.notes != null && e.notes!.isNotEmpty) ||
                                (e.pictures != null && e.pictures!.isNotEmpty) ||
                                (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                                (e.drawings != null && e.drawings!.isNotEmpty)))),
                  )) ||
          (QuickOrderFormState().order.value.orderReadyMade != null &&
              QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty) ||
          (QuickOrderFormState().order.value.orderAccessories != null &&
              QuickOrderFormState().order.value.orderAccessories!.isNotEmpty) ||
          (((QuickOrderFormState().order.value.orderProduct != null &&
                  QuickOrderFormState().order.value.orderProduct!.isNotEmpty) ||
              (QuickOrderFormState().order.value.orderAlteration != null &&
                  QuickOrderFormState().order.value.orderAlteration!.isNotEmpty &&
                  QuickOrderFormState().order.value.orderAlteration!.every(
                        (element) => ((element.alterProductMeasuremnet != null &&
                                ((element.alterProductMeasuremnet!.custom != null &&
                                        element.alterProductMeasuremnet!.custom!.isNotEmpty) ||
                                    (element.alterProductMeasuremnet!.voiceNote != null &&
                                        element.alterProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                                    (element.alterProductMeasuremnet!.readymade != null &&
                                        element.alterProductMeasuremnet!.readymade!.isNotEmpty))) ||
                            (element.alterProductSpeacialInstruction != null &&
                                element.alterProductSpeacialInstruction!.any((e) =>
                                    (e.notes != null && e.notes!.isNotEmpty) ||
                                    (e.pictures != null && e.pictures!.isNotEmpty) ||
                                    (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                                    (e.drawings != null && e.drawings!.isNotEmpty)))),
                      )))));
    default:
      return false;
  }
}

bool showComplete(int index) {
  final order = QuickOrderFormState().order.value;
  final customer = order.orderCustomer;
  final products = order.orderProduct;
  final alterations = order.orderAlteration;
  final readyMade = order.orderReadyMade;
  final accessories = order.orderAccessories;
  // final bill = order.bill;

  // Helper functions for common checks
  bool hasValidProduct(OrderProduct product) => product.id != null && product.id!.isNotEmpty;

  bool hasValidAlteration(OrderAlterationProduct alteration) =>
      alteration.alterProductName?.isNotEmpty == true &&
      ((alteration.alterbackImages?.isNotEmpty == true) || (alteration.alterfrontImages?.isNotEmpty == true));

  bool hasValidMeasurement(OrderProductMeasuremnet? measurement) =>
      measurement != null &&
      ((measurement.custom?.isNotEmpty == true) ||
          (measurement.voiceNote?.isNotEmpty == true) ||
          (measurement.readymade?.isNotEmpty == true));

  bool hasValidInstructions(List<OrdereProductSpeacialInstruction>? instructions) =>
      instructions?.any((instruction) =>
          (instruction.notes?.isNotEmpty == true) ||
          (instruction.pictures?.isNotEmpty == true) ||
          (instruction.voiceNotes?.isNotEmpty == true) ||
          (instruction.drawings?.isNotEmpty == true)) ==
      true;

  switch (index) {
    case 0:
      return customer?.id?.isNotEmpty == true;

    case 1:
      return products != null && products.isNotEmpty == true && products.every(hasValidProduct);

    case 2:
      return alterations != null && alterations.isNotEmpty == true && alterations.every(hasValidAlteration);

    case 3:
      final hasProducts = products?.isNotEmpty == true;
      final hasAlterations = alterations?.isNotEmpty == true;

      if (!hasProducts && !hasAlterations) return false;

      final productsValid = !hasProducts ||
          products!.every((product) =>
              hasValidMeasurement(product.orderProductMeasuremnet) ||
              hasValidInstructions(product.ordereProductSpeacialInstruction));

      final alterationsValid = !hasAlterations ||
          alterations!.every((alt) =>
              hasValidMeasurement(alt.alterProductMeasuremnet) ||
              hasValidInstructions(alt.alterProductSpeacialInstruction));

      return productsValid && alterationsValid;

    case 4:
      return readyMade?.isNotEmpty == true || accessories?.isNotEmpty == true;

    case 5:
      return order.isBill == true;

    default:
      return false;
  }
}

void handlePageNavigation(int index) {
  final context = sl<NavigationService>().navigatorKey.currentContext;
  if (context == null) return;

  final order = QuickOrderFormState().order.value;
  final hasCustomer = order.orderCustomer?.id?.isNotEmpty ?? false;
  final hasProducts = order.orderProduct?.isNotEmpty ?? false;
  final hasAlterations = order.orderAlteration?.isNotEmpty ?? false;
  final hasReadyMade = order.orderReadyMade?.isNotEmpty ?? false;
  final hasAccessories = order.orderAccessories?.isNotEmpty ?? false;

  void showCustomerRequiredError() {
    ReusableSnackbar(
      message: "Please Add Customer Details First",
      isDefault: false,
      isError: true,
    ).showSnackMessage();
  }

  void showProductsRequiredError() {
    ReusableSnackbar(
      message: "Please Add Product First",
      isDefault: false,
      isError: true,
    ).showSnackMessage();
  }

  switch (index) {
    case 0:
      context.push(AppRouteName.quickOrderCustomerRouteName);
      break;

    case 1:
      if (!hasCustomer) {
        showCustomerRequiredError();
        return;
      }
      context.push(AppRouteName.quickProductRouteName);
      break;

    case 2:
      if (!hasCustomer) {
        showCustomerRequiredError();
        return;
      }
      context.push(AppRouteName.addAlterationPage);
      break;

    case 3:
      if (!hasCustomer) {
        showCustomerRequiredError();
        return;
      }
      if (!hasProducts && !hasAlterations) {
        showProductsRequiredError();
        return;
      }
      context.push(AppRouteName.qcmMeasurementInstructions);
      break;

    case 4:
      if (!hasCustomer) {
        showCustomerRequiredError();
        return;
      }
      context.push(AppRouteName.quickOrderReadyMadeProductAccessoriesMainPage);
      break;

    case 5:
      if (!hasCustomer) {
        showCustomerRequiredError();
        return;
      }

      if (hasProducts || hasAlterations) {
        final hasMeasurements = order.orderProduct
                ?.every((e) => e.orderProductMeasuremnet != null || e.ordereProductSpeacialInstruction != null) ??
            false;
        final hasAlterationDetails = order.orderAlteration
                ?.every((e) => e.alterProductMeasuremnet != null || e.alterProductSpeacialInstruction != null) ??
            false;

        if (!hasMeasurements && !hasAlterationDetails) {
          ReusableSnackbar(
            message: "No Measurement or Instructions Added for Products",
            isDefault: false,
            isError: true,
          ).showSnackMessage();
          return;
        }
      } else if (!hasReadyMade && !hasAccessories) {
        ReusableSnackbar(
          message: "No Products Added Yet",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
      context.push(AppRouteName.billInvoicePage);
      break;
  }
}
