import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

typedef LikeButtonCallBack = void Function(bool value);
typedef PdfReturnFunction = void Function(List<int> msg);

class ReusableLikeButton extends HookWidget {
  final bool isFav;
  final int totalLike;
  final bool showLikeCount;
  final String? storeType;
  final double? iconSize;
  final LikeButtonCallBack likeButtonCallBack;
  final String? id;

  ReusableLikeButton({
    required this.isFav,
    this.id,
    this.storeType,
    required this.likeButtonCallBack,
    required this.totalLike,
    this.showLikeCount = true,
    this.iconSize,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _isFav = useState(isFav);
    final _totalLike = useState(totalLike);
    final _controller = useAnimationController(
      duration: const Duration(milliseconds: 200),
      initialValue: 1.0,
    );
    final tablet = useListenable(isTablet);

    return GestureDetector(
      onTap: () {
        _isFav.value = !_isFav.value;
        _totalLike.value = _isFav.value ? _totalLike.value + 1 : _totalLike.value - 1;
        likeButtonCallBack(_isFav.value);
        _controller.reverse().then((value) => _controller.forward());
      },
      child: showLikeCount
          ? Column(
              children: [
                ScaleTransition(
                  scale: Tween(begin: 0.7, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _controller,
                      curve: Curves.easeOut,
                    ),
                  ),
                  child: _isFav.value
                      ? Icon(
                          Icons.favorite,
                          size: iconSize ?? (tablet.value ? 36.sp : 25.sp),
                          color: Colors.red,
                        )
                      : Icon(
                          Icons.favorite_border,
                          color: Colors.red,
                          size: iconSize ?? (tablet.value ? 36.sp : 25.sp),
                        ),
                ),
                ReusableText(
                  text: '${_totalLike.value} Like',
                  fontSize: tablet.value ? 14.sp : 12.sp,
                )
              ],
            )
          : ScaleTransition(
              scale: Tween(begin: 0.7, end: 1.0).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeOut,
                ),
              ),
              child: _isFav.value
                  ? Icon(
                      Icons.favorite,
                      size: iconSize ?? (tablet.value ? 36.sp : 25.sp),
                      color: Colors.red,
                    )
                  : Icon(
                      Icons.favorite_border,
                      size: iconSize ?? (tablet.value ? 36.sp : 25.sp),
                    ),
            ),
    );
  }
}
