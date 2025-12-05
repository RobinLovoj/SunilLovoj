import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class SupportItemList {
  final String title;

  final Widget icon;
  final List<CustomerServiceItem>? customerItem;
  SupportItemList({
    required this.title,
    required this.icon,
    this.customerItem,
  });
}

class CustomerServiceItem {
  final String title;

  final Widget icon;

  CustomerServiceItem({
    required this.title,
    required this.icon,
  });
}

List<SupportItemList> supportExpandedList = [
  SupportItemList(
    title: 'WhatsApp',
    icon: ReusableSvg(
      imageName: SvgImages.supportWhatsApp,
      width: 24.sp,
      height: 24.sp,
      fit: BoxFit.contain,
    ),
  ),
  SupportItemList(
      title: 'Customer Service',
      icon: ReusableSvg(
        imageName: SvgImages.supportheadPhone,
        width: 24.sp,
        height: 24.sp,
        fit: BoxFit.contain,
      ),
      customerItem: [
        CustomerServiceItem(
          title: 'contact@lovoj.com',
          icon: Icon(
            Icons.email_outlined,
            color: AppColor.pinkButton,
            size: 24.sp,
          ),
        ),
        CustomerServiceItem(
          title: 'Chat with Us',
          icon: ReusableSvg(
            imageName: SvgImages.supportChat,
            width: 24.sp,
            height: 24.sp,
            fit: BoxFit.contain,
          ),
        ),
      ]),
];

class HelpItemList {
  final String title;

  final String subTitle;

  HelpItemList({
    required this.title,
    required this.subTitle,
  });
}

List<HelpItemList> helpItemList = [
  HelpItemList(
    title: 'What types of fabrics do we offer?',
    subTitle:
        'We offer a wide range of fabrics, including cotton, silk, linen, polyester, denim, and more. Our collection includes plain, printed, textured, and patterned fabrics, shirting, lining, suiting, coats, laces, handwoven, embroidered, chikan, and brocades to suit various preferences and projects.',
  ),
  HelpItemList(
    title: 'How can I place an order?',
    subTitle:
        'Placing an order is simple. Just browse our online catalog, select the fabric you want, and add them to your cart. Then proceed to checkout, where you can provide your shipping address and payment details to complete your order.',
  ),
  HelpItemList(
      title: 'Do you offer samples of your fabrics?',
      subTitle:
          'Yes, we offer a QR sample book so you can see and feel the quality before placing your order. You can order samples directly from the product pages.'),
  HelpItemList(
      title: 'Are bulk orders available at a discounted price?',
      subTitle:
          'Yes, we offer bulk pricing for larger orders. If you’re interested in purchasing a significant quantity of fabric, please contact our customer service team for a customized quote.'),
  HelpItemList(
      title: 'What payment methods do we accept?',
      subTitle:
          'We accept all major credit cards (Visa, MasterCard, RuPay) as well as UPI for online orders. All transactions are secure and encrypted.'),
  HelpItemList(
      title: 'How long does shipping take?',
      subTitle:
          'Shipping times vary based on your location and the shipping method you choose at checkout. We offer standard and expedited shipping options. You can estimate shipping time during the checkout process.'),
  HelpItemList(
      title: 'Can I track my order?',
      subTitle:
          'Yes, once your order is shipped, you will receive tracking details in your account in the application.'),
  HelpItemList(
      title: 'What is our return policy & remake policy?',
      subTitle:
          'If you are dissatisfied with the quality or condition of the purchased fabric, you may request a refund within 7 days of the purchase date. To be eligible for a refund, the fabric must be uncut, unused, and in its original condition.'),
  HelpItemList(
      title: 'How can I get in touch with customer support?',
      subTitle:
          'You can reach our customer support team by emailing contact@lovoj.com or by calling +91 8800325124. We are available during business hours to assist you with any questions or concerns.'),
];
