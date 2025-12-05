import 'package:flutter/material.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';

class ReusableImageView extends StatelessWidget {
  ReusableImageView({required this.image, this.isCache = false, this.isNetwork = true, super.key});

  final String? image;
  final bool isCache;
  final bool isNetwork;

  final zoomTransformationController = TransformationController();

  // void _resetZoom() {
  //   zoomTransformationController.value = Matrix4.identity();
  //   print('reset zoom');
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: ReusableAppBar(
        backGroundColor: Colors.black.withValues(alpha: 0.5),
        leading: ReusablebackButton(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Center(
          child: Container(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height,
            child: Stack(
              alignment: Alignment.topLeft,
              children: [
                InteractiveViewer(
                  transformationController: zoomTransformationController,
                  maxScale: 3.0,
                  minScale: 0.3,
                  onInteractionEnd: (ScaleEndDetails details) {},
                  child: ReusableImage(
                    filterQuality: FilterQuality.high,
                    imageUrl: image,
                    imagePath: image,
                    height: MediaQuery.sizeOf(context).height,
                    width: MediaQuery.sizeOf(context).width,
                    cacheImage: isCache,
                    reusableImageType: isNetwork ? ReusableImageType.Network : ReusableImageType.File,
                    boxFit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
