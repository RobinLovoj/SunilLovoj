import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/app_camera/app_camera.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/data_constant/video_thumb_generator.dart';

typedef VideoPicked = Function(String path);

class ReusableVideoPicker extends HookWidget {
  final VideoPicked? onPick;
  final VoidCallback? onRemove;
  final Widget? removeWidget;
  final Widget? iconWidget;
  final double? borderRadius;
  final Widget? selectWidget;
  final Color? backgroundColor;
  final bool? enablePreview;
  final double? width;
  final double? height;

  ReusableVideoPicker({
    Key? key,
    this.onPick,
    this.onRemove,
    this.removeWidget,
    this.iconWidget,
    this.borderRadius,
    this.selectWidget,
    this.backgroundColor,
    this.enablePreview,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _path = useState<String?>(null);
    var _thumb = useState<String>('');

    Future _initVideoPlayer(String path) async {
      final _thumbnailFile = await AppThumbnailGenerator().generate(
        path,
        isNetwork: false,
        quality: 80,
        position: 1,
      );
      _thumb.value = _thumbnailFile ?? '';
    }

    useEffect(() {
      return () {};
    }, [_path]);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 9.r),
        color: backgroundColor ?? Color(0xffEDEDED),
      ),
      height: height ?? 101.h,
      width: width ?? 101.w,
      child: Stack(
        children: [
          _path.value != null
              ? GestureDetector(
                  onTap: () {
                    if (_thumb.value.isNotEmpty && _path.value != null) {
                      displayLargeImage(
                        context,
                        path: _path.value!,
                        type: FullScreenType.VIDEO,
                        imageType: ReusableImageType.File,
                      );
                    }
                  },
                  child: Container(
                    height: height ?? 101.h,
                    width: width ?? 101.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(borderRadius ?? 9.r),
                      child: _thumb.value.isNotEmpty
                          ? Stack(
                              children: [
                                ReusableImage(
                                  imagePath: _thumb.value,
                                  height: height ?? 101.h,
                                  width: width ?? 101.w,
                                  boxFit: BoxFit.cover,
                                  borderRadius: BorderRadius.circular(borderRadius ?? 9.r),
                                  reusableImageType: ReusableImageType.File,
                                ),
                                Container(
                                  height: height ?? 101.h,
                                  width: width ?? 101.w,
                                  child: Center(
                                    child: Icon(
                                      Feather.play_circle,
                                      size: 48.sp,
                                      color: AppColor.white,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Center(
                              child: ReusableCircularProgress.circularProgressIndicator(),
                            ),
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: () async {
                    await AppCamera().videoPicker(context)?.then((file) {
                      _path.value = file;
                      _path.notifyListeners();
                      _initVideoPlayer(file ?? '');
                      if (onPick != null) {
                        onPick!(_path.value ?? '');
                      }
                    });
                  },
                  child: Center(
                    child: iconWidget ??
                        Container(
                          height: 77.h,
                          width: 77.w,
                          child: ReusableImage(
                            height: 77.h,
                            width: 77.w,
                            boxFit: BoxFit.contain,
                            assetsImageName: PngImages.vedioIcon,
                            reusableImageType: ReusableImageType.Assets,
                          ),
                        ),
                  ),
                ),
          _path.value != null
              ? Positioned(
                  right: 0,
                  top: 0,
                  child: InkWell(
                    onTap: () {
                      _path.value = null;
                      _path.notifyListeners();
                      debugPrint('remove');
                      if (onRemove != null) {
                        onRemove!();
                      }
                    },
                    child: removeWidget ??
                        Icon(
                          Icons.cancel,
                          color: AppColor.pinkButton,
                          size: 16.sp,
                        ),
                  ),
                )
              : SizedBox.shrink()
        ],
      ),
    );
  }
}
