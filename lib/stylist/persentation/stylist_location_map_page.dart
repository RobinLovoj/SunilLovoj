
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/widget/stylist_map/stylist_map_bottom_card.dart';
import 'package:lovoj/stylist/widget/stylist_map/stylist_map_widget.dart';

class StylistLocationMapPage extends HookWidget {
  final Appointment item;
  final String type;
  const StylistLocationMapPage({
    super.key,
    required this.type,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    var isMapFullScreen = useState(false);

    return Scaffold(
      appBar: ReusableAppBar(
        shadowColor: Color(0xff333333).withValues(alpha: 0.3),
        centerTitle: false,
        leading: ReusablebackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReusableText(
              text: '${item.appointment_number}',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xff252836),
            ),
            ReusableText(
              text: 'In-Person',
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.green,
            )
          ],
        ),
        actions: [
          SizedBox(
              width: 24.w,
              height: 24.w,
              child: ReusableSvg(
                imageName: SvgImages.notificationIcon,
              )),
          SizedBox(
            width: 10.w,
          ),
          SizedBox(
            width: 24.w,
            height: 24.w,
            child: ReusableSvg(
              imageName: SvgImages.drawerSettings,
            ),
          ),
          SizedBox(
            width: 15.w,
          )
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          StylistMapWidget(
            item: item,
            isFullScreen: isMapFullScreen.value,
            onFullScreenToggle: () {
              isMapFullScreen.value = !isMapFullScreen.value;
            },
          ),
          if (!isMapFullScreen.value)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: StylistMapBottomCardWidget(
                item: item,
                isCurrent: type == 'Current',
              ),
            )
        ],
      ),
    );
  }
}
