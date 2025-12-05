import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/mock_data/quick_order_list.dart';

class StylistHelperClass {
  LatLngBounds getBoundsFromPolyline(List<LatLng> polylineCoordinates) {
    double minLat = polylineCoordinates.map((e) => e.latitude).reduce((a, b) => a < b ? a : b);
    double maxLat = polylineCoordinates.map((e) => e.latitude).reduce((a, b) => a > b ? a : b);
    double minLng = polylineCoordinates.map((e) => e.longitude).reduce((a, b) => a < b ? a : b);
    double maxLng = polylineCoordinates.map((e) => e.longitude).reduce((a, b) => a > b ? a : b);

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  List<QuickOrderList> stylistOrderOptionList = [
    QuickOrderList(
      image: SvgPicture.asset(
        SvgImages.customer,
        width: 24.w,
        height: 24.h,
      ),
      title: 'Customer',
    ),

    QuickOrderList(
      image: SvgPicture.asset(
        SvgImages.products,
        width: 24.w,
        height: 24.h,
      ),
      title: 'Products',
    ),

    QuickOrderList(
      image: SvgPicture.asset(
        SvgImages.alteration,
        width: 24.w,
        height: 24.h,
      ),
      title: 'Alteration',
    ),

    QuickOrderList(
      image: SvgPicture.asset(
        SvgImages.contract,
        width: 24.w,
        height: 24.h,
      ),
      title: 'Contrast',
    ),

    QuickOrderList(
      image: SvgPicture.asset(
        SvgImages.tape,
        width: 24.w,
        height: 24.h,
      ),
      title: 'Measurement & Instruction',
    ),

    // QuickOrderList(
    //   image: SvgPicture.asset(
    //     SvgImages.readyMade,
    //     width: 24.w,
    //     height: 24.h,
    //   ),
    //   title: 'Readymade & Accessories',
    // ),

    QuickOrderList(
      image: SvgPicture.asset(
        SvgImages.billInvoice,
        width: 24.w,
        height: 24.h,
      ),
      title: 'Bill & Invoice',
    ),
  ];
}
