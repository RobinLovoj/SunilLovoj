import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

List<PaymentSetupList> paymentSetupList = [
  PaymentSetupList(
      image: Icon(
        SimpleLineIcons.paypal,
        color: Colors.black.withValues(alpha: 0.8),
        size: 22.sp,
      ),
      title: 'Paypal ID'),
  PaymentSetupList(
      image: Icon(
        MaterialCommunityIcons.bank_outline,
        color: Colors.black.withValues(alpha: 0.8),
        size: 22.sp,
      ),
      title: 'IBAN Number'),
  PaymentSetupList(
      image: Icon(
        MaterialCommunityIcons.clipboard_account_outline,
        color: Colors.black.withValues(alpha: 0.8),
        size: 22.sp,
      ),
      title: 'Account Details'),
  PaymentSetupList(image: ReusableSvg(imageName: SvgImages.upiicon), title: 'UPI ID'),
  PaymentSetupList(
    image: Icon(
      MaterialCommunityIcons.qrcode_scan,
      color: Colors.black.withValues(alpha: 0.8),
      size: 22.sp,
    ),
    title: 'Payment QR Code',
  ),
];

class PaymentSetupList {
  String? title;
  Widget image;
  void Function()? onTa;
  PaymentSetupList({
    this.title,
    required this.image,
  });
}
