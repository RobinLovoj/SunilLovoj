import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_event.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';

class WorkerCompletedTab extends HookWidget {
  final double bottomPadding;
  final String role;
  const WorkerCompletedTab({super.key, required this.bottomPadding, required this.role});

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      if (role == 'cutter' || role == 'helper' || role == 'embroidery' || role == 'trims') {
        context.read<CutterBloc>().add(CutterStatusEvent(status: true, page: 1));
      }
      return null;
    }, [role]);

    if (!(role == 'cutter' || role == 'helper' || role == 'embroidery' || role == 'trims')) {
      return Center(
        child: ReusableText(text: 'Coming soon for $role', color: AppColor.black),
      );
    }

    return BlocBuilder<CutterBloc, CutterState>(builder: (context, state) {
      if (state is CutterGetInProgroessOrCompledState) {
        final items = state.orders.myOrders
                ?.expand((o) => o.quickOrderStatus ?? [])
                .expand((qs) => qs.cutterStatus ?? [])
                .where((s) => (s.status ?? '') == 'Completed')
                .toList() ??
            [];
        if (items.isEmpty) return Center(child: ReusableText(text: 'No completed tasks'));
        return ListView.separated(
          padding: EdgeInsets.only(bottom: bottomPadding, left: 12.w, right: 12.w, top: 12.h),
          itemCount: items.length,
          separatorBuilder: (_, __) => SizedBox(height: 8.h),
          itemBuilder: (context, index) {
            final p = items[index];
            return ListTile(
              title: ReusableText(text: p.productName ?? 'NA'),
              subtitle: ReusableText(text: p.productNumber ?? ''),
              trailing: const Icon(Icons.check_circle_outline),
            );
          },
        );
      }
      return SizedBox.shrink();
    });
  }
}
