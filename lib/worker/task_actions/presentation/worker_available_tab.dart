import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_event.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkerAvailableTab extends HookWidget {
  final double bottomPadding;
  final String role;
  const WorkerAvailableTab({super.key, required this.bottomPadding, required this.role});

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      if (role == 'cutter' || role == 'helper' || role == 'embroidery' || role == 'trims') {
        context.read<CutterBloc>().add(CutterGetAllTasksEvent(page: 1));
      }
      return null;
    }, [role]);

    if (!(role == 'cutter' || role == 'helper' || role == 'embroidery' || role == 'trims')) {
      return Center(
        child: ReusableText(
          text: 'Coming soon for $role',
          color: AppColor.black,
        ),
      );
    }

    return BlocBuilder<CutterBloc, CutterState>(
      builder: (context, state) {
        if (state is CutterLoadingState) {
          return Center(child: ReusableText(text: 'Loading...'));
        }
        if (state is CutterGetAllTaskState) {
          final groups = state.allTaskData.onineNotAssignedProductData ?? [];
          final items = groups.expand((g) => g).toList();
          if (items.isEmpty) {
            return Center(child: ReusableText(text: 'No available tasks'));
          }
          return ListView.separated(
            padding: EdgeInsets.only(bottom: bottomPadding, left: 12.w, right: 12.w, top: 12.h),
            itemCount: items.length,
            separatorBuilder: (_, __) => SizedBox(height: 8.h),
            itemBuilder: (context, index) {
              final p = items[index];
              return Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xffE7E7F6)),
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColor.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(text: p.productData?.name ?? 'NA', fontWeight: FontWeight.w600),
                          ReusableText(text: p.productData?.productNumber ?? ''),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to existing cutter flow pages if needed
                      },
                      child: const Text('Details'),
                    ),
                  ],
                ),
              );
            },
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}