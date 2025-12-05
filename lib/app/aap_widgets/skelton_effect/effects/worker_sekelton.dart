part of '../skelton_effect.dart';

class WorkerSekelton extends HookWidget {
  const WorkerSekelton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          highlightColor: Colors.grey[100]!,
          enabled: true,
          baseColor: Colors.grey[300]!,
          direction: ShimmerDirection.ltr,
          period: Duration(milliseconds: 800),
          child: Container(
            height: 60.h,
            width: double.maxFinite,
            decoration: BoxDecoration(
                color: Colors.grey[300]!,
                borderRadius: BorderRadius.circular(12.r)),
          ),
        );
      },
      separatorBuilder: (context, index) => SizedBox(
        height: 10.h,
      ),
      itemCount: 4,
    );
  }
}
