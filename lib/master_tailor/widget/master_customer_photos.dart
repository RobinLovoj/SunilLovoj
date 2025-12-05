import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/master_tailor/model/master_tailor_task_response_model.dart';
import 'package:lovoj/reports/report_customer_page.dart';

class MasterCustomerPhotos extends HookWidget {
  final CustomerDatumT customer;
  final Data item;
  MasterCustomerPhotos(this.customer, this.item);

  @override
  Widget build(BuildContext context) {
    List<ImageName> imageNameList = [
      ImageName(imageName: 'Front'),
      ImageName(imageName: 'Back'),
      ImageName(imageName: 'Side'),
    ];

    String? customerImage(type) {
      debugPrint('customerImage: ${customer.toJson()}');
      switch (type) {
        case 'Front':
          return customer.customerFront ?? item.customerFront ?? null;
        case 'Back':
          return customer.customerBack ?? item.customerBack ?? null;
        case 'Side':
          return customer.customerSide ?? item.customerSide ?? null;
        default:
          return null;
      }
    }


    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        3,
        (index) => Column(
          children: [
            GestureDetector(
              onTap: () {
                final imageUrl = customerImage(imageNameList[index].imageName) ?? 'https://lovoj.s3.amazonaws.com/uploads/adminProductPhoto/1701692754522.png';
                displayLargeImage(
                  context,
                  path: imageUrl,
                  imageType: ReusableImageType.Network,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(16.r),
                  ),
                  border: Border.all(
                    color: Color(0xffE8E6EA),
                  ),
                ),
                child: ReusableImage(
                  reusableImageType: ReusableImageType.Network,
                  imageUrl: customerImage(imageNameList[index].imageName) ?? 'https://lovoj.s3.amazonaws.com/uploads/adminProductPhoto/1701692754522.png',
                  boxFit: BoxFit.fitHeight,
                  height: 150.h,
                  width: 85.w,
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
            ),
            ReusableText(
              text: imageNameList[index].imageName,
              textStyle: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
                color: Color(0xff000000),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
