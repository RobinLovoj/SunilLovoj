// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';
import 'package:lovoj/quality_control/widget/qc_product_style_widget.dart';

class QCStylePreview extends HookWidget {
  QCStylePreview(
    this.item,
    this.model,
  );

  final ProductData item;
  final ValueNotifier<QcPassFailModel> model;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        item.categories != null && item.categories!.isNotEmpty
            ? ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
                itemCount: item.categories != null && item.categories!.isNotEmpty ? (item.categories?.length ?? 0) : 0,
                itemBuilder: (context, index) {
                  var _stylePreview = item.categories![index];
                  return HookBuilder(builder: (context) {
                    var _status = useState<String>('');
                    useEffect(() {
                      Future.microtask(() {
                        bool? status = model.value.qcLog?.styles
                            ?.where((e) => e.styleName == _stylePreview.styles![0].styleName!)
                            .firstOrNull
                            ?.qcCheck;

                        _status.value = status == true
                            ? 'Pass'
                            : status == false
                                ? 'Fail'
                                : '';
                        _status.notifyListeners();
                      });
                      return null;
                    }, const []);
                    return QCProductStyleWidget(
                      status: _status.value,
                      title: _stylePreview.name ?? '',
                      type: _stylePreview.styles![0].styleType ?? '',
                      image: _stylePreview.styles![0].styleImage ?? '',
                      onToggle: (isPass) {
                        if (model.value.qcLog != null) {
                          if (model.value.qcLog!.styles!.isEmpty) {
                            model.value.qcLog!.styles!.add(QCStyle().copyWith(
                              qcCheck: isPass,
                              styleName: _stylePreview.styles![0].styleName,
                            ));
                          } else {
                            model.value.qcLog!.styles = [
                              ...(model.value.qcLog!.styles ?? []),
                              QCStyle().copyWith(
                                qcCheck: isPass,
                                styleName: _stylePreview.styles![0].styleName,
                              )
                            ];
                          }
                        } else {
                          model.value.qcLog = QcLog().copyWith(
                            styles: [
                              QCStyle().copyWith(
                                qcCheck: isPass,
                                styleName: _stylePreview.styles![0].styleName,
                              )
                            ],
                          );
                        }
                        model.notifyListeners();
                      },
                    );
                  });
                },
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
