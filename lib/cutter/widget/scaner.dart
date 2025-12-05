import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/cutter/widget/scanner_error_widget.dart';
import 'package:lovoj/cutter/widget/scanner_overlay.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRCodePage extends StatefulWidget {
  const QRCodePage({super.key});

  @override
  State<StatefulWidget> createState() => _QRViewExampleState();
}

class _QRViewExampleState extends State<QRCodePage> with WidgetsBindingObserver {
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    detectionTimeoutMs: 600,
    torchEnabled: true,
    autoZoom: true,
    formats: [BarcodeFormat.qrCode],
  );
  StreamSubscription<Object?>? _subscription;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!controller.value.isInitialized) {
      return;
    }

    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed:
        _subscription = controller.barcodes.listen(_handleBarcode);
      case AppLifecycleState.inactive:
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(controller.stop());
    }
  }

  void _handleBarcode(BarcodeCapture barcodes) {
    if (mounted) {
      if (barcodes.barcodes.isNotEmpty) {
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(controller.stop());
        context.pop(barcodes.barcodes.first);
      } else {
        context.pop();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      WidgetsBinding.instance.addObserver(this);
      _subscription = controller.barcodes.listen(_handleBarcode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.2),
      appBar: ReusableAppBar(
        backGroundColor: Colors.transparent,
        leading: ReusablebackButton(
          iconColor: Colors.white,
          backgroundColor: AppColor.black,
          onPress: () {
            unawaited(_subscription?.cancel());
            _subscription = null;
            unawaited(controller.stop());
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRouteName.defaultRoute);
            }
          },
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(flex: 4, child: _buildQrView(context)),
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    var scanArea =
        (MediaQuery.of(context).size.width < 400 || MediaQuery.of(context).size.height < 400) ? 280.0.w : 300.0.w;
    final scanWindow = Rect.fromCenter(
      center: MediaQuery.sizeOf(context).center(Offset.zero),
      width: scanArea,
      height: scanArea,
    );
    return Stack(
      alignment: Alignment.center,
      children: [
        MobileScanner(
          controller: controller,
          scanWindow: scanWindow,
          errorBuilder: (context, error) {
            return ScannerErrorWidget(error: error);
          },
          onDetect: (barcodes) {
            debugPrint("Scaneed QR Code ${barcodes.barcodes.length}");
          },
          onDetectError: (error, stackTrace) {
            debugPrint("error Detecting QR Code ${error.toString()}");
          },
          overlayBuilder: (context, constraints) {
            return Container(
              decoration: ShapeDecoration(
                shape: QrScannerOverlayShape(
                  borderColor: AppColor.pinkButton,
                  borderRadius: 10.r,
                  borderLength: 20.w,
                  borderWidth: 5.w,
                  cutOutSize: scanArea,
                ),
              ),
            );
          },
        ),
        Positioned(
          top: (scanArea * 1.7).h,
          child: Column(
            children: [
              ReusableText(
                text: "OR",
                color: AppColor.white,
                fontSize: 18.sp,
              ),
              SizedBox(
                height: 10.h,
              ),
              ReusableButton(
                width: 180.w,
                isBoxDecoration: true,
                boxShadowColor: AppColor.pinkButton.withValues(alpha: 0.4),
                hight: 37.h,
                text: "Upload from Gallery",
                fontSize: 14.sp,
                onPressed: () {
                  ReusableImagePicker.getImageFromGallery(context, false).then((file) async {
                    if (file != null) {
                      BarcodeCapture? capturedData = await controller.analyzeImage(file);
                      if (capturedData != null) {
                        _handleBarcode(capturedData);
                      } else {
                        ReusableSnackbar(
                                message: "There is Some Problem Reading QR Code", isDefault: false, isError: true)
                            .showSnackMessage();
                      }
                    }
                  }).catchError((e, _) {
                    ReusableSnackbar(message: "Error Picking Image $e", isDefault: false, isError: true)
                        .showSnackMessage();
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
