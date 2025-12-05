import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';

import 'package:lovoj/native_view/widget/scnekit_messagener.dart';

class TilingManagerWidget extends HookWidget {
  final String defaultSelectedModel;
  final double defaultTileX;
  final double defaultTileY;
  final double defaultRotation;
  const TilingManagerWidget({
    required this.defaultSelectedModel,
    required this.defaultTileX,
    required this.defaultTileY,
    required this.defaultRotation,
  });

  @override
  Widget build(BuildContext context) {
    var selectedModel = useState<String>(defaultSelectedModel);
    var tileX = useState<double>(defaultTileX);
    var tileY = useState<double>(defaultTileY);
    var rotation = useState<double>(defaultRotation);

    useEffect(() {
      Future.microtask(() {
        SceneKitController.listenForLogs();
        selectedModel.value = SceneKitController.getSelectedModel();
      });
      return null;
    }, []);

    useEffect(() {
      Future.microtask(() {
        if (tileX.value != defaultTileX || tileX.value != defaultTileY || rotation.value != defaultRotation) {
          SceneKitController().updateTiling(tileX.value, tileY.value, rotation.value);
        }
      });
      return null;
    }, [tileX.value, tileY.value, rotation.value]);

    return Column(
      spacing: 5.h,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ReusableText(
                text: "Tile X",
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
              ),
              ReusableText(
                text: tileX.value.toStringAsFixed(0),
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
              )
            ],
          ),
        ),
        Slider(
          min: 1,
          max: 40,
          label: "Tile-X ${tileX.value.toStringAsFixed(0)}",
          value: tileX.value.toDouble(),
          allowedInteraction: SliderInteraction.slideOnly,
          activeColor: Color.fromARGB(100, 255, 0, 255),
          onChanged: (value) {
            tileX.value = value;
          },
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ReusableText(
                text: "Tile Y",
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
              ),
              ReusableText(
                text: tileY.value.toStringAsFixed(0),
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
              )
            ],
          ),
        ),
        Slider(
          min: 1,
          max: 40,
          label: "Tile-Y ${tileY.value.toStringAsFixed(0)}",
          value: tileY.value.toDouble(),
          allowedInteraction: SliderInteraction.slideOnly,
          activeColor: Color.fromARGB(100, 255, 0, 255),
          onChanged: (value) {
            tileY.value = value;
          },
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ReusableText(
                text: "Rotation-Axis",
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
              ),
              ReusableText(
                text: rotation.value.toStringAsFixed(0),
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
              )
            ],
          ),
        ),
        Slider(
          min: 0,
          max: 360,
          label: "Rotation ${rotation.value.toStringAsFixed(0)}",
          divisions: 8, // For 45 degree increments
          allowedInteraction: SliderInteraction.slideOnly,
          activeColor: Color.fromARGB(100, 255, 0, 255),
          value: rotation.value.toDouble(),
          onChanged: (value) {
            debugPrint("rotation.value = $value");
            rotation.value = value;
          },
        ),
      ],
    );
  }
}
