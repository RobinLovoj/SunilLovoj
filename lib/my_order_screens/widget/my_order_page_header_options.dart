import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/my_order_screens/widget/date_selector_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class MyOrderPageHeaderOptions extends HookWidget {
  const MyOrderPageHeaderOptions({super.key});

  @override
  Widget build(BuildContext context) {
    final _searchController = useSearchController();
    var selectedToDateString = useState<String>("");
    var selectedFromDateString = useState<String>("");
    var _filterType = useState<String>('All Order');
    final tablet = useListenable(isTablet);

    List<String> stepTypes = [
      'In-Complete',
      'In-Progress',
      'Qc-Done',
      'Trial',
      'Delivered',
      'Disputed',
    ];
    List<Color> stepColors = [
      Color(0xffD9D9D9),
      // Color(0xff74BB44),
      Color.fromARGB(255, 0, 115, 255),
      Color(0xffF603D0),
      Color(0xff74BB44),
      Color(0xff017F0E),
      Color(0xff3C1518),
    ];

    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        children: [
          Container(
            child: ReusableSearchBox(
              searchHint: 'Search Orders',
              textController: _searchController,
              onSearchTap: (value) {},
              onSearchQuery: (value) {},
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Wrap(
            runSpacing: 5.w,
            spacing: 15.w,
            alignment: WrapAlignment.center,
            runAlignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: stepTypes.map<Widget>((item) {
              int index = stepTypes.indexOf(item);
              return SizedBox(
                width: (item.length * 8.w) + (tablet.value ? 42.w : 20.w),
                child: Row(
                  spacing: 5.w,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: tablet.value ? 16.w : 12.w,
                      height: tablet.value ? 16.w : 12.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: stepColors[index],
                      ),
                    ),
                    ReusableText(
                      text: item,
                      fontSize: tablet.value ? 16.sp : 12.sp,
                      fontWeight: FontWeight.w400,
                    )
                  ],
                ),
              );
            }).toList(),
          ),
          SizedBox(
            height: 15.h,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: DateSelectorWidget(
                      from: selectedFromDateString.value,
                      to: selectedToDateString.value,
                      onFromSelected: (from) {
                        selectedFromDateString.value = from;
                        selectedFromDateString.notifyListeners();
                      },
                      onToSelected: (to) {
                        selectedToDateString.value = to;
                        selectedToDateString.notifyListeners();
                      },
                      onFromRemove: () {
                        selectedFromDateString.value = "";
                        selectedFromDateString.notifyListeners();
                        selectedToDateString.value = "";
                        selectedToDateString.notifyListeners();
                      },
                      onToRemove: () {
                        selectedToDateString.value = "";
                        selectedToDateString.notifyListeners();
                      },
                    ),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Expanded(
                      flex: 1,
                      child: PopOverDropDown(
                        itemHeight: 55.h,
                        itemMenuWidth: tablet.value ? 189.w : 129.w,
                        items: <String>[
                          'All Order',
                          'In-Progress',
                          'Incomplete',
                          'Disputed',
                          'Ready to Deliver',
                          'Delivered',
                        ]
                            .map((e) => PopOverMenuItem(value: e, title: e))
                            .toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 16.w,
                        textFontSize: tablet.value ? 15.sp : 14.sp,
                        height: 47.h,
                        value: _filterType.value,
                        onChange: (te) {
                          _filterType.value = te;
                          _filterType.notifyListeners();
                        },
                      )),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
