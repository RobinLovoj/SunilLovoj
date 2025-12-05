// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: override_on_non_overriding_member

import 'package:flutter/cupertino.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/customer/widgets/contrast_dart.dart';
import 'package:lovoj/customer/widgets/measurement_data.dart';
import 'package:lovoj/customer/widgets/special_instruction.dart';
import 'package:lovoj/customer/widgets/style_data.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_customer/fabric_quick_order_customer_page.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

class CustomerItem {
  final String name;
  final String imageUrl;

  CustomerItem({required this.name, required this.imageUrl});
}

List<CustomerItem> customerList = [
  CustomerItem(
      name: "Jonson Mark",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Mark Jonson",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Michal Den",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Pitter Jonson",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Jonson Mark",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Mark Jonson",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Michal Den",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
  CustomerItem(
      name: "Pitter Jonson",
      imageUrl:
          'https://s3-alpha-sig.figma.com/img/100b/7613/1a7223d12eee7ccea9bb1e4438367273?Expires=1699228800&Signature=dwp9GlgF4GcpK6DE8Zwrcixw1xWmM-B2DGKGM62EFj8Fr0oY1q9lmc89-8aOkL0o~D9mf1VoLEsudrDnnZ7Zl~rTo5rZVZmL1Q2DOmy0CiZSg28Sq1cMjtunUcf~QhM~oKV64Mn~lWJhwl4DDfPIaneLWxYzdhjTQ5KE2UOv4NQ36ZK0ZWdRaJ5Oj6hpdoSG1nRP4mU8FfU1m8FFlKI-3Yx9cX2RLcKJIH1pgi8IR2YeSFCjC1zkO0-FRI6IgdsBATEUmMPBzIGazNwU079lHv9cXvIwP2YJwHyr87fQzWIzhFsrWmjX3Zi8k9l-0U1YP4pcZkaBB7J-LHfyf3fUEA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4')
];

List<QuickOrderCustomerList> quickOrderCustomerList = [
  QuickOrderCustomerList(
      image: ReusableSvg(
        imageName: SvgImages.defaultUploadImage,
        fit: BoxFit.none,
      ),
      title: 'Front'),
  QuickOrderCustomerList(
    image: ReusableSvg(imageName: SvgImages.defaultUploadImage, fit: BoxFit.none),
    title: 'Side',
  ),
  QuickOrderCustomerList(
      image: ReusableSvg(
        imageName: SvgImages.defaultUploadImage,
        fit: BoxFit.none,
      ),
      title: 'Back'),
];

class OrderHistoryOfflineExpandedList {
  String title;
  final Widget Function(OfflineCustomer item, int index) child;

  OrderHistoryOfflineExpandedList({
    required this.title,
    required this.child,
  });
}

List<OrderHistoryOfflineExpandedList> orderDetailsOfflineExpandedList = [
  OrderHistoryOfflineExpandedList(
    title: 'Style Preview',
    child: (item, index) => StyleData(
      item: (item.productData != null &&
              item.productData!.isNotEmpty &&
              item.productData![0].product != null &&
              item.productData![0].product!.isNotEmpty &&
              index != -1 &&
              item.productData![0].product!.length > index)
          ? item.productData![0].product![index]
          : Product(),
    ),
  ),
  OrderHistoryOfflineExpandedList(
    title: 'Measurements',
    child: (item, index) => CustomerMeasurementPage(
      item: (item.measurementData != null &&
              item.measurementData!.isNotEmpty &&
              item.measurementData![0].products != null &&
              item.measurementData![0].products!.isNotEmpty &&
              index != -1 &&
              item.measurementData![0].products!.length > index)
          ? item.measurementData![0].products![index]
          : null,
    ),
  ),
  OrderHistoryOfflineExpandedList(
    title: 'Contrast',
    child: (item, index) => ContrastData(
      item: (item.contrastData != null &&
              item.contrastData!.isNotEmpty &&
              item.contrastData![0].products != null &&
              item.contrastData![0].products!.isNotEmpty &&
              index != -1 &&
              item.contrastData![0].products!.length > index)
          ? item.contrastData![0].products![index]
          : null,
    ),
  ),
  OrderHistoryOfflineExpandedList(
    title: 'Special Instruction',
    child: (item, index) => SpecialInstructionData(
      item: (item.specialInstructionData != null &&
              item.specialInstructionData!.isNotEmpty &&
              item.specialInstructionData![0].products != null &&
              item.specialInstructionData![0].products!.isNotEmpty &&
              index != -1 &&
              item.specialInstructionData![0].products!.length > index)
          ? item.specialInstructionData![0].products![index]
          : null,
    ),
  ),
];
