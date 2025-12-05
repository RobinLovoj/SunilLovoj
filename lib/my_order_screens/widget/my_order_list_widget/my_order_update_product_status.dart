import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

void showEditStatusBottomSheet(
  BuildContext context, {
  required List<String> steps,
  required List<String> completedSteps,
  required Function(String step) onUpdateStatus,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
    ),
    builder: (context) {
      return EditStatusSheet(
        steps: steps,
        completedSteps: completedSteps,
        onUpdateStatus: onUpdateStatus,
      );
    },
  );
}

class EditStatusSheet extends HookWidget {
  final List<String> steps;
  final List<String> completedSteps;
  final Function(String step) onUpdateStatus;

  const EditStatusSheet({
    super.key,
    required this.steps,
    required this.completedSteps,
    required this.onUpdateStatus,
  });

  @override
  Widget build(BuildContext context) {
    final selectedStep = useState<String?>(null);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 20.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title and Close
            Stack(
              children: [
                Center(
                  child: ReusableText(
                    text: "Edit Status",
                    textStyle: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  child: ReusableCloseIcon(
                    onTap: () => context.pop(),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Choice Chips
            Wrap(
              spacing: 6.w,
              runSpacing: 6.w,
              children: steps.map((status) {
                final display = () {
                  final s = status.toLowerCase();
                  if (s == 'master') return 'Mastertailor';
                  return status;
                }();
                final isCompleted = completedSteps.contains(status);
                final isSelected = selectedStep.value == status;

                return FilterChip(
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isCompleted || isSelected)
                        Padding(
                          padding: EdgeInsets.only(right: 6.w),
                          child: Icon(
                            Icons.check_circle,
                            size: 20.sp,
                            color: AppColor.pinkButton,
                          ),
                        ),
                      ReusableText(
                        text: display,
                        textStyle: TextStyle(
                          color: Colors.black87,
                          fontSize: 14.sp,
                          fontWeight: isCompleted || isSelected ? FontWeight.w500 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  selected: isCompleted || isSelected,
                  onSelected: (selected) {
                    if (isCompleted) return; // don't allow toggling completed
                    selectedStep.value = status;
                  },
                  showCheckmark: false,
                  backgroundColor: Colors.white,
                  selectedColor: Colors.white,
                  shape: StadiumBorder(
                    side: BorderSide(
                      color: isCompleted || isSelected ? AppColor.pinkButton : Colors.grey.shade300,
                      width: 1.4.w,
                    ),
                  ),
                  elevation: 0,
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 32.h),

            // Update Button
            ReusableButton(
              hight: 47.h,
              width: double.infinity,
              fontSize: 16.sp,
              onPressed: () {
                if (selectedStep.value != null) {
                  onUpdateStatus(selectedStep.value ?? '');
                }
                context.pop();
              },
              text: 'Update Status',
            ),
          ],
        ),
      ),
    );
  }
}
