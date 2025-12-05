import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/visit_store/store/bloc/visit_store_bloc.dart';

class VisitStoreNoInternetPage extends HookWidget {
  final String storeId;
  VisitStoreNoInternetPage({
    required this.storeId,
  });

  @override
  Widget build(BuildContext context) {
    Future<void> refresh() async {
      BlocProvider.of<VisitStoreBloc>(context).add(VisitStoreGetStoreEvent(storeId: storeId));
    }

    return Column(
      children: [
        ReusableAppBar(
          title: ReusableText(
            text: 'Visit Store',
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
          leading: ReusablebackButton(),
        ),
        Padding(
            padding: EdgeInsets.only(top: MediaQuery.maybeOf(context)!.size.height * 0.20),
            child: ReusableSvg(
              imageName: SvgImages.lostConnection,
            )),
        SizedBox(
          height: 10.sp,
        ),
        ReusableText(text: 'Please Check Your Internet Connection'),
        SizedBox(
          height: 30.h,
        ),
        ReusableButton(
          onPressed: () {
            refresh();
          },
          isBoxDecoration: true,
          text: 'Try Again',
        )
      ],
    );
  }
}
