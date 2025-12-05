import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/custom_cropper/custom_cropper.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_bloc.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_event.dart';
import 'package:lovoj/payment_setup/bloc/payment_setup_state.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

final ValueNotifier<List<String>> _paymentQrImage = ValueNotifier<List<String>>([
  'No',
]);

class PaymentQrCode extends HookWidget {
  PaymentQrCode({
    required this.qr,
  });
  final List<QrCode> qr;

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      if (qr.isNotEmpty) {
        _paymentQrImage.value[0] = qr.last.qrCodeImage ?? "No";
        _paymentQrImage.notifyListeners();
      }
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Payment Setup',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(
          onPress: () {
            GoRouter.of(context).pop(_paymentQrImage.value[0]);
          },
        ),
      ),
      body: SafeArea(
        child: Center(
          child: BlocConsumer<PaymentSetupBloc, PaymentSetupState>(
            listener: (context, state) {
              if (state is UploadQrImageState && state.file.isNotEmpty) {
                _paymentQrImage.value[0] = state.file;
                _paymentQrImage.notifyListeners();
                BlocProvider.of<PaymentSetupBloc>(context).add(PaymentAddEvent(
                  qrCode: state.file,
                ));
              }
            },
            builder: (context, state) {
              return Container(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ReusableText(
                      textAlign: TextAlign.center,
                      text: 'Upload Payment QR Code',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      height: 350.h,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1.0.w, color: Color(0xffE8E6EA)),
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.all(
                          Radius.circular(15),
                        ),
                      ),
                      child: state is PaymentSetupLoadingState
                          ? Center(child: ReusableCircularProgress.circularProgressIndicator())
                          : _buildCameraGalleryOptions(),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  static Future<String?>? _getImage(BuildContext context, int id, bool imageCropping) async {
    log(id.toString());
    final picker = ImagePicker();
    XFile? image;
    File? newImage;
    XFile? result;
    String? croppedFile;

    image = (await picker.pickImage(source: ImageSource.gallery));

    final dir = await path_provider.getTemporaryDirectory();
    final targetPath = '${dir.absolute.path}/$id.jpg';

    if (image?.path != null) {
      if (imageCropping) {
        //Croping Image
        croppedFile = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ManualCropper(
              imagePath: image!.path,
            ),
          ),
        );
      }

      result = await FlutterImageCompress.compressAndGetFile(
        imageCropping ? (croppedFile ?? image!.path) : image!.path,
        targetPath,
        minHeight: 500,
        minWidth: 500,
        quality: 90,
      );
      newImage = File(result!.path);
    }

    return newImage?.path;
  }

  static Future<String?>? _getImageCamera(BuildContext context, int id, bool imageCropping) async {
    log(id.toString());
    final picker = ImagePicker();
    XFile? image;
    File? newImage;
    XFile? result;
    String? croppedFile;

    image = (await picker.pickImage(source: ImageSource.camera));

    final dir = await path_provider.getTemporaryDirectory();
    final targetPath = '${dir.absolute.path}/$id.jpg';

    if (image?.path != null) {
      croppedFile = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ManualCropper(
            imagePath: image!.path,
          ),
        ),
      );
      // converting original image to compress it
      result = await FlutterImageCompress.compressAndGetFile(
        imageCropping ? (croppedFile ?? image!.path) : image!.path,
        targetPath,
        minHeight: 500, //you can play with this to reduce siz
        minWidth: 500,
        quality: 90, // keep this high to get the original quality of image
      );

      newImage = File(result!.path);
    }

    return newImage?.path;
  }

  Widget _buildCameraGalleryOptions() {
    return ValueListenableBuilder(
      valueListenable: _paymentQrImage,
      builder: (context, value, child) {
        return _paymentQrImage.value[0] == 'No'
            ? Padding(
                padding: const EdgeInsets.all(6.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 150.h,
                          child: InkWell(
                            onTap: () async {
                              String? imagePath = await _getImageCamera(context, 2, true);
                              if (imagePath != null) {
                                BlocProvider.of<PaymentSetupBloc>(context).add(UploadQrEvent(file: imagePath));
                              }
                            },
                            child: ReusableSvg(imageName: SvgImages.cameraImg),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 150.w,
                          width: 150.h,
                          child: InkWell(
                            onTap: () async {
                              String? imagePath = await _getImage(context, 1, true);
                              if (imagePath != null) {
                                BlocProvider.of<PaymentSetupBloc>(context).add(UploadQrEvent(file: imagePath));
                              }
                            },
                            child: ReusableSvg(imageName: SvgImages.galleryImg),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            : SizedBox(
                width: 342.w,
                height: 350.h,
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    ReusableImage(
                      reusableImageType: ReusableImageType.Network,
                      imageUrl: _paymentQrImage.value[0],
                      width: 342.w,
                      height: 350.h,
                      borderRadius: BorderRadius.circular(12.r),
                      boxFit: BoxFit.fitHeight,
                    ),
                    InkWell(
                      onTap: () {
                        _paymentQrImage.value[0] = 'No';
                        _paymentQrImage.notifyListeners();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: ReusableCloseIcon(
                          onTap: () {
                            _paymentQrImage.value[0] = 'No';
                            _paymentQrImage.notifyListeners();
                          },
                          iconColor: AppColor.pinkButton,
                          size: 24.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              );
      },
    );
  }
}
