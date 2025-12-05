import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusableRating extends HookWidget {
  final int starCount;
  final double rating;
  final Function(double)? onRatingChanged;
  final Color? color;

  ReusableRating({
    this.starCount = 5,
    this.rating = .0,
    this.onRatingChanged,
    this.color,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _rating = useState(rating);
    final tablet = useListenable(isTablet);

    Widget buildStar(BuildContext context, int index) {
      Icon icon;
      if (index >= _rating.value) {
        icon = Icon(
          Icons.star_border,
          size: tablet.value ? 20.sp : 16.sp,
          color: Colors.grey,
        );
      } else if (index > _rating.value - 1 && index < _rating.value) {
        icon = Icon(
          Icons.star_half,
          size: tablet.value ? 20.sp : 16.sp,
          color: color ?? const Color(0xFFFFAB07),
        );
      } else {
        icon = Icon(
          Icons.star,
          size: tablet.value ? 20.sp : 16.sp,
          color: color ?? const Color(0xFFFFAB07),
        );
      }
      return InkResponse(
        onTap: () {
          _rating.value = index + 1.0;
          onRatingChanged?.call(index + 1.0);
        },
        child: icon,
      );
    }

    return Row(
      children: List.generate(starCount, (index) => buildStar(context, index)),
    );
  }
}
