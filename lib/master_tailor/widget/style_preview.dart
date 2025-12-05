import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/master_tailor/model/master_tailor_task_response_model.dart';
import 'package:lovoj/quick_order/widget/product/style_without_fabric_widget.dart';

class StylePreview extends HookWidget {
  final ProductData item;

  StylePreview({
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
                    hideClose: true,
                    onRemove: () {},
                  );
                },
              )
            ],
          )
        : SizedBox.shrink();
  }
}
