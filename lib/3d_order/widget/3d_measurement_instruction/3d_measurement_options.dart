part of '../../presentation/3d_order_page.dart';

class ThreeDORderMeasurementOptios extends HookWidget {
  final String index;
  ThreeDORderMeasurementOptios({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
      bool showComplete(int i) {
    // Add safety check for index
    final orderProductList = QuickOrderFormState().order.value.orderProduct;
    if (orderProductList == null || orderProductList.isEmpty) {
      return false;
    }
    
    final parsedIndex = int.tryParse(index) ?? 0;
    if (parsedIndex < 0 || parsedIndex >= orderProductList.length) {
      debugPrint("Error: Index $parsedIndex is out of bounds for orderProduct list with length ${orderProductList.length}");
      return false;
    }
    
    var _p = orderProductList[parsedIndex];
    switch (i) {
      case 0:
        return _p.orderProductMeasuremnet != null &&
            _p.orderProductMeasuremnet!.custom != null &&
            _p.orderProductMeasuremnet!.custom!.isNotEmpty;
      case 1:
        return _p.orderProductMeasuremnet != null &&
            _p.orderProductMeasuremnet!.voiceNote != null &&
            _p.orderProductMeasuremnet!.voiceNote!.isNotEmpty;
      case 4:
        return _p.orderProductMeasuremnet != null &&
            _p.orderProductMeasuremnet!.readymade != null &&
            _p.orderProductMeasuremnet!.readymade!.isNotEmpty;

      default:
        return false;
    }
  }

    return Scaffold(
      appBar: ReusableAppBar(
        centerTitle: false,
        title: ReusableText(
          text: '3D Order/Measurments',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisExtent: tablet.value ? 220.h : 165.h,
              crossAxisCount: 2,
              crossAxisSpacing: tablet.value ? 10.w : 50.w,
              mainAxisSpacing: tablet.value ? 20.h : 10.h,
            ),
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
            itemCount: quickOrderMeasurementList.length,
            itemBuilder: (BuildContext context, int gridIndex) {
              return InkWell(
                onTap: () {
                  switch (gridIndex) {
                    case 0:
                      context.push("${AppRouteName.measurementsRouteName}?index=${index}&is3d=true");
                    case 1:
                      context.push("${AppRouteName.measurementVoiceNotePage}?index=${index}&is3d=true");
                    case 2:
                      ReusableSnackbar(message: "Coming Soon!").showSnackMessage();

                    // context.push(AppRouteName.quickMeasurementAiImagePageRouteName);
                    case 3:
                      ReusableSnackbar(message: "Coming Soon!").showSnackMessage();

                    case 4:
                      // ReusableSnackbar(message: "Coming Soon!").showSnackMessage();

                      context.push("${AppRouteName.quickMeasurementReadyMadePageRouteName}?index=${index}&is3d=true");

                    default:
                      break;
                  }
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: tablet.value ? 180.h : 120.h,
                          width: tablet.value ? 180.w : 120.w,
                          padding: EdgeInsets.all(46.w),
                          decoration: BoxDecoration(
                            color: AppColor.whiteText,
                            border: Border.all(
                              width: 1.w,
                              color: Color(0xffABABAB),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(20.r)),
                          ),
                          child: quickOrderMeasurementList[gridIndex].image,
                        ),
                        showComplete(gridIndex)
                            ? Positioned(
                                top: 0,
                                right: 0,
                                child: ReusableSvg(
                                  imageName: SvgImages.done,
                                  height: tablet.value ? 24.h : 20.h,
                                  width: tablet.value ? 24.w : 20.w,
                                  fit: BoxFit.contain,
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    ReusableText(
                      text: quickOrderMeasurementList[gridIndex].title,
                      textAlign: TextAlign.center,
                      fontSize: tablet.value ? 17.sp : 15.sp,
                      color: AppColor.black,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
