import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';

class ReusableImage extends HookWidget {
  static final Map<String, bool> _precachedImages = <String, bool>{};
  static final DefaultCacheManager _cacheManager = DefaultCacheManager();

  final ReusableImageType? reusableImageType;
  final String? imageUrl;
  final String? imagePath;
  final String? placeholder;
  final AlignmentGeometry? alignment;
  final String? assetsImageName;
  final Uint8List? memoryImage;
  final Color? imageColor;
  final BlendMode? blendMode;
  final BoxFit? boxFit;
  final double? height;
  final double? width;
  final bool? gaplessPlayback;
  final bool? cacheImage;
  final bool? cacheImageDimension;
  final FilterQuality? filterQuality;
  final BorderRadiusGeometry? borderRadius;
  final bool fullScreen;
  final bool precacheNetworkImage;
  final Color? svgColor;

  const ReusableImage({
    Key? key,
    this.reusableImageType,
    this.imageUrl,
    this.imagePath,
    this.placeholder,
    this.alignment,
    this.assetsImageName,
    this.memoryImage,
    this.imageColor,
    this.blendMode,
    this.boxFit,
    this.height,
    this.width,
    this.gaplessPlayback,
    this.cacheImage = true,
    this.cacheImageDimension = false,
    this.filterQuality,
    this.borderRadius,
    this.fullScreen = false,
    this.precacheNetworkImage = false,
    this.svgColor,
  }) : super(key: key);

  /// Precache network images for better performance
  static Future<void> precacheNetworkImages(BuildContext context, List<String> imageUrls) async {
    for (final String url in imageUrls) {
      if (url.isNotEmpty && !_precachedImages.containsKey(url)) {
        try {
          if (_isSvgPath(url)) {
            final SvgNetworkLoader loader = SvgNetworkLoader(url);
            await svg.cache.putIfAbsent(
              loader.cacheKey(null),
              () => loader.loadBytes(null),
            );
          } else {
            await precacheImage(CachedNetworkImageProvider(url), context);
          }
          _precachedImages[url] = true;
        } catch (e) {
          debugPrint('Failed to precache image: $url, Error: $e');
          _precachedImages[url] = false;
        }
      }
    }
  }

  /// Check if path is SVG
  static bool _isSvgPath(String? path) {
    return path?.toLowerCase().endsWith('.svg') ?? false;
  }

  /// Get cache dimensions
  Map<String, int?> _getCacheDimensions(double devicePixelRatio) {
    if (!cacheImageDimension!) return {'width': null, 'height': null};

    final int cacheWidth = width != null && width != double.maxFinite
        ? (width! * devicePixelRatio).round()
        : (350 * devicePixelRatio).round();
    final int cacheHeight = height != null && height != double.maxFinite
        ? (height! * devicePixelRatio).round()
        : (350 * devicePixelRatio).round();

    return {'width': cacheWidth, 'height': cacheHeight};
  }

  /// Build error widget
  Widget _buildErrorWidget() {
    return Image.asset(
      PngImages.DEFAULT_IMAGE,
      width: width,
      height: height,
      fit: boxFit ?? BoxFit.cover,
    );
  }

  /// Build SVG widget
  Widget _buildSvgWidget({
    required String path,
    required ReusableImageType imageType,
    VoidCallback? onTap,
  }) {
    Widget svgWidget;

    if (imageType == ReusableImageType.Assets) {
      svgWidget = SvgPicture.asset(
        path,
        width: width,
        height: height,
        fit: boxFit ?? BoxFit.contain,
        colorFilter: (svgColor != null || imageColor != null)
            ? ColorFilter.mode(svgColor ?? imageColor!, BlendMode.srcIn)
            : null,
      );
    } else if (imageType == ReusableImageType.File) {
      svgWidget = SvgPicture.file(
        File(path),
        width: width,
        height: height,
        fit: boxFit ?? BoxFit.contain,
        colorFilter: (svgColor != null || imageColor != null)
            ? ColorFilter.mode(svgColor ?? imageColor!, BlendMode.srcIn)
            : null,
      );
    } else if (imageType == ReusableImageType.Network) {
      svgWidget = SvgPicture.network(
        path.replaceAll('https', 'http'),
        width: width,
        height: height,
        fit: boxFit ?? BoxFit.contain,
        colorFilter: (svgColor != null || imageColor != null)
            ? ColorFilter.mode(svgColor ?? imageColor!, BlendMode.srcIn)
            : null,
        placeholderBuilder: (BuildContext context) => ImageSkeleton(
          width: width,
          height: height,
          borderRadius: borderRadius,
        ),
      );
    } else {
      svgWidget = _buildErrorWidget();
    }

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: svgWidget);
    }
    return svgWidget;
  }

  /// Build assets image
  Widget _buildAssetsImage(BuildContext context) {
    final double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final Map<String, int?> cacheDimensions = _getCacheDimensions(devicePixelRatio);

    if (_isSvgPath(assetsImageName)) {
      return _buildSvgWidget(
        path: assetsImageName!,
        imageType: ReusableImageType.Assets,
        onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.Assets) : null,
      );
    }

    return GestureDetector(
      onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.Assets) : null,
      child: Image.asset(
        assetsImageName ?? '',
        key: ValueKey(assetsImageName),
        fit: boxFit,
        height: height,
        width: width,
        filterQuality: filterQuality ?? FilterQuality.high,
        color: imageColor,
        colorBlendMode: blendMode,
        cacheWidth: cacheDimensions['width'],
        cacheHeight: cacheDimensions['height'],
        errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
          return _buildErrorWidget();
        },
      ),
    );
  }

  /// Build file image
  Widget _buildFileImage(BuildContext context) {
    final double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final Map<String, int?> cacheDimensions = _getCacheDimensions(devicePixelRatio);

    if (_isSvgPath(imagePath)) {
      return _buildSvgWidget(
        path: imagePath!,
        imageType: ReusableImageType.File,
        onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.File) : null,
      );
    }

    return GestureDetector(
      onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.File) : null,
      child: Image.file(
        File(imagePath ?? ''),
        key: ValueKey(imagePath),
        fit: boxFit,
        height: height,
        width: width,
        filterQuality: filterQuality ?? FilterQuality.high,
        gaplessPlayback: gaplessPlayback ?? false,
        color: imageColor,
        colorBlendMode: blendMode,
        cacheWidth: cacheDimensions['width'],
        cacheHeight: cacheDimensions['height'],
        errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
          return _buildErrorWidget();
        },
      ),
    );
  }

  /// Build memory image
  Widget _buildMemoryImage(BuildContext context) {
    final double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final Map<String, int?> cacheDimensions = _getCacheDimensions(devicePixelRatio);

    return GestureDetector(
      onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.Memory) : null,
      child: Image.memory(
        memoryImage ?? Uint8List.fromList([]),
        key: ValueKey(memoryImage),
        height: height,
        width: width,
        fit: boxFit,
        filterQuality: filterQuality ?? FilterQuality.high,
        color: imageColor,
        colorBlendMode: blendMode,
        cacheWidth: cacheDimensions['width'],
        cacheHeight: cacheDimensions['height'],
        errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
          return _buildErrorWidget();
        },
      ),
    );
  }

  /// Build network image
  Widget _buildNetworkImage(BuildContext context) {
    final double devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final Map<String, int?> cacheDimensions = _getCacheDimensions(devicePixelRatio);
    final String url =
        (imageUrl?.trim().isNotEmpty == true) ? imageUrl ?? AppConstData.defaultImageUrl : AppConstData.defaultImageUrl;

    if (_isSvgPath(url)) {
      return _buildSvgWidget(
        path: url,
        imageType: ReusableImageType.Network,
        onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.Network) : null,
      );
    }

    return GestureDetector(
      onTap: fullScreen ? () => _displayFullScreenImage(context, ReusableImageType.Network) : null,
      child: RepaintBoundary(
        child: CachedNetworkImage(
          key: ValueKey(url),
          cacheManager: (cacheImage == true) ? _cacheManager : null,
          imageUrl: url.replaceAll('https', 'http'),
          fadeInCurve: Curves.easeInOut,
          fadeInDuration: const Duration(milliseconds: 300),
          height: height,
          filterQuality: filterQuality ?? FilterQuality.high,
          color: imageColor,
          colorBlendMode: blendMode,
          fit: boxFit ?? BoxFit.cover,
          width: width,
          memCacheWidth: cacheDimensions['width'],
          memCacheHeight: cacheDimensions['height'],
          progressIndicatorBuilder: (BuildContext context, String url, DownloadProgress downloadProgress) {
            return Center(
              child: ImageSkeleton(
                width: width,
                height: height,
                borderRadius: borderRadius,
              ),
            );
          },
          errorWidget: (BuildContext context, String url, dynamic error) {
            return _buildErrorWidget();
          },
        ),
      ),
    );
  }

  /// Display full screen image
  void _displayFullScreenImage(BuildContext context, ReusableImageType imageType) {
    if (imageType == ReusableImageType.Assets) {
      displayLargeImage(
        context,
        path: assetsImageName ?? '',
        imageType: ReusableImageType.Assets,
        type: FullScreenType.IMAGE,
      );
    } else if (imageType == ReusableImageType.File) {
      displayLargeImage(
        context,
        path: imagePath ?? '',
        imageType: ReusableImageType.File,
        type: FullScreenType.IMAGE,
      );
    } else if (imageType == ReusableImageType.Memory) {
      displayLargeImage(
        context,
        path: '',
        memory: memoryImage,
        imageType: ReusableImageType.Memory,
        type: FullScreenType.IMAGE,
      );
    } else if (imageType == ReusableImageType.Network) {
      displayLargeImage(
        context,
        path: imageUrl ?? '',
        imageType: ReusableImageType.Network,
        type: FullScreenType.IMAGE,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Precache network image if enabled
    useEffect(() {
      if (precacheNetworkImage && reusableImageType == ReusableImageType.Network && imageUrl?.isNotEmpty == true) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          precacheNetworkImages(context, [imageUrl!]);
        });
      }
      return null;
    }, [imageUrl, precacheNetworkImage]);

    // Determine image type
    ReusableImageType imageType;
    if (reusableImageType != null) {
      imageType = reusableImageType!;
    } else if (imageUrl?.isNotEmpty == true) {
      imageType = ReusableImageType.Network;
    } else {
      imageType = ReusableImageType.Assets;
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(5.r),
      child: () {
        if (imageType == ReusableImageType.Assets) {
          return _buildAssetsImage(context);
        } else if (imageType == ReusableImageType.File) {
          return _buildFileImage(context);
        } else if (imageType == ReusableImageType.Memory) {
          return _buildMemoryImage(context);
        } else {
          return _buildNetworkImage(context);
        }
      }(),
    );
  }
}

enum ReusableImageType { File, Memory, Assets, Network }

/// Extension to bulk precache images
extension ReusableImagePrecaching on List<String> {
  Future<void> precacheImages(BuildContext context) async {
    await ReusableImage.precacheNetworkImages(context, this);
  }
}
