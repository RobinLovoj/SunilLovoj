import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/my_order_screens/widget/my_order_list_widget/my_order_date_range_selector.dart';

List<MyOrderStatus> statusColors = [
  MyOrderStatus(name: 'In-Complete', color: Color(0xffDADADA)),
  MyOrderStatus(name: 'F-Progress', color: Color(0xffFFAB07)),
  MyOrderStatus(name: 'G-Progress', color: Color(0xff0274F8)),
  MyOrderStatus(name: 'Trail', color: Color(0xff72BB46)),
  MyOrderStatus(name: 'QC-Done', color: Color(0xffF503D1)),
  MyOrderStatus(name: 'Delivered', color: Color(0xff008013)),
  MyOrderStatus(name: 'Disputed', color: Color(0xff313131)),
];

class MyOrderFilterSheet extends HookWidget {
  final Map<String, dynamic>? filterValue;
  final VoidCallback onResetFilter;
  final Function(Map<String, dynamic> filterValue) onApplyFilter;
  const MyOrderFilterSheet({
    super.key,
    required this.filterValue,
    required this.onResetFilter,
    required this.onApplyFilter,
  });
  @override
  Widget build(BuildContext context) {
    var fromDate = useState<String>('');
    var toDate = useState<String>('');
    var orderStatus = useState<MyOrderStatus?>(null);

    var filterCount = useCallback(() {
      int count = 0;
      if (fromDate.value.isNotEmpty || toDate.value.isNotEmpty) {
        count++;
      }
      if (orderStatus.value != null) {
        count++;
      }
      return count;
    }, [fromDate.value, toDate.value, orderStatus.value]);

    useEffect(() {
      Future.microtask(() {
        if (filterValue == null) return;
        debugPrint("Filter String found");
        if (filterValue!['from'] != null) {
          fromDate.value = filterValue!['from'];
          fromDate.notifyListeners();
        }
        if (filterValue!['to'] != null) {
          toDate.value = filterValue!['to'];
          toDate.notifyListeners();
        }
        if (filterValue!['status'] != null) {
          orderStatus.value = statusColors.firstWhere((e) => e.name == filterValue!['status']);
          orderStatus.notifyListeners();
        }
      });
      return null;
    }, []);

    return Container(
      width: double.maxFinite,
      color: AppColor.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        spacing: 16.h,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: ReusableText(
              text: "Filter by:",
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
            ),
          ),
          MyOrderDateSelectorWidget(
            from: fromDate.value,
            to: toDate.value,
            onFromSelected: (date) => fromDate.value = date,
            onToSelected: (date) => toDate.value = date,
          ),
          Divider(
            thickness: 1.w,
            color: Color(0xffECEDF0),
          ),
          MyOrderStatusSelector(
            onStatusChange: (value) {
              orderStatus.value = value;
              orderStatus.notifyListeners();
            },
            orderStatus: orderStatus.value,
          ),
          Divider(
            thickness: 1.w,
            color: Color(0xffECEDF0),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 16.w,
            children: [
              Flexible(
                child: Material(
                  color: Color(0xffF3F0FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8.r),
                  ),
                  child: InkWell(
                    onTap: () {
                      fromDate.value = '';
                      toDate.value = '';
                      orderStatus.value = null;
                      onResetFilter();
                      context.pop();
                    },
                    borderRadius: BorderRadius.circular(8.r),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        child: ReusableText(
                          text: "Reset All",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.pinkButton,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Flexible(
                child: Material(
                  color: AppColor.pinkButton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8.r),
                  ),
                  child: InkWell(
                    onTap: () {
                      Map<String, dynamic> data = {};
                      if (fromDate.value.isNotEmpty) {
                        data['from'] = fromDate.value;
                      }
                      if (toDate.value.isNotEmpty) {
                        data['to'] = toDate.value;
                      }
                      if (orderStatus.value != null) {
                        data['status'] = orderStatus.value?.name;
                      }
                      onApplyFilter(data);
                      context.pop();
                    },
                    borderRadius: BorderRadius.circular(8.r),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        child: ReusableText(
                          text: "Apply Filters(${filterCount()})",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class MyOrderStatusSelector extends HookWidget {
  final MyOrderStatus? orderStatus;
  final Function(MyOrderStatus? value) onStatusChange;
  const MyOrderStatusSelector({super.key, required this.orderStatus, required this.onStatusChange});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: "Order Status",
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  onStatusChange(null);
                },
                splashColor: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 10.h),
                  child: ReusableText(
                    text: "Reset",
                    color: AppColor.pinkButton,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 10.h,
        ),
        PopOverDropDown(
          value: orderStatus?.name ?? '',
          onChange: (value) {
            onStatusChange.call(statusColors.firstWhere((e) => e.name == value));
          },
          itemHeight: 47.h,
          hintText: "Choose Status",
          items: statusColors
              .map((e) => PopOverMenuItem(
                  value: e.name,
                  title: e.name,
                  prefix: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                    ),
                    child: CircleAvatar(
                      radius: 4.r,
                      backgroundColor: e.color,
                    ),
                  )))
              .toList(),
          borderDecoration: BoxDecoration(
            color: Color(0xffFAFAFA),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: Color(0xffECEDF0),
            ),
          ),
          selectedPrefix: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 6.w,
            ),
            child: CircleAvatar(
              radius: 4.r,
              backgroundColor: orderStatus?.color ?? statusColors.first.color,
            ),
          ),
          suffixIcon: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(7.r), color: Color(0xffEFEFEF)),
            width: 37.w,
            height: 37.w,
            alignment: Alignment.center,
            child: Icon(
              MaterialIcons.keyboard_arrow_right,
              color: Color(0xff555E67),
              size: 18.sp,
            ),
          ),
        )
      ],
    );
  }
}

class MyOrderStatus {
  final String name;
  final Color color;

  MyOrderStatus({required this.name, required this.color});
}
