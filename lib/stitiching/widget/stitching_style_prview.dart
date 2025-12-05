import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/quick_order/widget/product/style_without_fabric_widget.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';

class StitchingStylePreview extends HookWidget {
  final ProductData item;

  StitchingStylePreview({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return item.categories != null && item.categories!.isNotEmpty
        ? Column(
            children: [
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
                itemCount: item.categories != null && item.categories!.isNotEmpty ? (item.categories?.length ?? 0) : 0,
                itemBuilder: (context, index) {
                  var _stylePreview = item.categories![index];
                  return ProductStyleWidget(
                    title: _stylePreview.name ?? '',
                    type: _stylePreview.styles![0].styleType ?? '',
                    image: _stylePreview.styles![0].styleImage ?? '',
                    onRemove: () {},
                  );
                },
              )
            ],
          )
        : SizedBox.shrink();
  }
}
