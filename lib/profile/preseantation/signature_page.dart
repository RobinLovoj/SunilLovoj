import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/quick_order/widget/drawing_room/drawing_room_screen.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:path_provider/path_provider.dart';

class Signaturepage extends HookWidget {
  final SignatureData signatureData;
  const Signaturepage({
    required this.signatureData,
  });

  @override
  Widget build(BuildContext context) {
    var _imagePath = useState<String>('No');
    var _isNetwork = useState<bool>(false);
    final tablet = useListenable(isTablet);
    useEffect(() {
      Future.microtask(() {
        if (signatureData.signatureFile1 != null && signatureData.signatureFile1!.isNotEmpty) {
          _imagePath.value = signatureData.signatureFile1!;
          _isNetwork.value = true;
        }
      });
      return () {};
    }, const []);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: false,
        title: ReusableText(
          text: 'Signatures',
          fontWeight: FontWeight.w500,
          fontSize: tablet.value ? 20.sp : 18.sp,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              _imagePath.value != 'No'
                  ? Container(
                      width: tablet.value ? 390.w : 340.w,
                      height: tablet.value ? 180.h : 120.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(16.r),
                        ),
                        border: Border.all(
                          color: Color(0xffE8E6EA),
                        ),
                      ),
                      child: Stack(
                        children: [
                          ReusableImage(
                            imagePath: _imagePath.value,
                            imageUrl: _imagePath.value,
                            reusableImageType: _isNetwork.value ? ReusableImageType.Network : ReusableImageType.File,
                            width: tablet.value ? 390.w : 340.w,
                            height: tablet.value ? 160.h : 120.h,
                            boxFit: BoxFit.contain,
                          ),
                          Positioned(
                            right: 5,
                            top: 5,
                            child: GestureDetector(
                              child: ReusableCloseIcon(
                                iconColor: AppColor.pinkButton,
                                onTap: () {
                                  _imagePath.value = 'No';
                                  _imagePath.notifyListeners();
                                  _isNetwork.value = false;
                                  _isNetwork.notifyListeners();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () async {
                                await ReusableImagePicker.getImageFromCamera(
                                  context,
                                  true,
                                  isFabric: false,
                                  cropWidth: 380.w,
                                  cropHeight: 150.h,
                                ).then((imagePath) {
                                  if (imagePath != null) {
                                    _imagePath.value = imagePath.toString();
                                    _imagePath.notifyListeners();
                                    BlocProvider.of<ProfileBloc>(context).add(SignatureProfileEvent(
                                      signature: _imagePath.value,
                                      isUpdate:
                                          context.read<GlobalDataCubit>().loginModel!.user!.profileSignatureStatus ==
                                                  true &&
                                              signatureData.signatureFile1 != null &&
                                              signatureData.signatureFile1!.isNotEmpty,
                                      context: context,
                                    ));
                                  }
                                });
                              },
                              child: ReusableSvg(
                                imageName: SvgImages.cameraImg,
                                height: tablet.value ? 190.h : 140.w,
                                width: tablet.value ? 193.w : 143.h,
                                fit: BoxFit.contain,
                              ),
                            ),
                            InkWell(
                              onTap: () async {
                                await ReusableImagePicker.getImageFromGallery(
                                  context,
                                  true,
                                  isFabric: false,
                                  cropWidth: 380.w,
                                  cropHeight: 150.h,
                                ).then((imagePath) {
                                  if (imagePath != null) {
                                    _imagePath.value = imagePath.toString();
                                    _imagePath.notifyListeners();
                                    debugPrint(
                                        "is Signature Updateing ${context.read<GlobalDataCubit>().loginModel!.user!.profileSignatureStatus == true && signatureData.signatureFile1 != null && signatureData.signatureFile1!.isNotEmpty}");
                                    BlocProvider.of<ProfileBloc>(context).add(SignatureProfileEvent(
                                      signature: _imagePath.value,
                                      isUpdate:
                                          context.read<GlobalDataCubit>().loginModel!.user!.profileSignatureStatus ==
                                                  true &&
                                              signatureData.signatureFile1 != null &&
                                              signatureData.signatureFile1!.isNotEmpty,
                                      context: context,
                                    ));
                                  }
                                });
                              },
                              child: ReusableSvg(
                                imageName: SvgImages.galleryImg,
                                height: tablet.value ? 190.h : 140.w,
                                width: tablet.value ? 193.w : 143.h,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        ReusableText(
                          text: "OR",
                          fontSize: 20.sp,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        InkWell(
                          onTap: () async {
                            Navigator.push(
                                context,
                                MaterialPageRoute<Uint8List>(
                                  builder: (context) => DrawingRoomScreen(
                                    addBackgroundColor: true,
                                    isSignature: true,
                                  ),
                                )).then((value) async {
                              if (value != null) {
                                Directory dir = await getTemporaryDirectory();
                                File temPath =
                                    File("${dir.absolute.path}/${DateTime.now().microsecondsSinceEpoch}.jpeg");
                                temPath.writeAsBytesSync(value);
                                ReusableImagePicker.cropAndCompress(
                                  context,
                                  temPath.path,
                                  width: 380.w,
                                  height: 150.h,
                                  isCompress: false,
                                ).then((file) {
                                  if (file != null) {
                                    _imagePath.value = file;
                                    _imagePath.notifyListeners();
                                    BlocProvider.of<ProfileBloc>(context).add(SignatureProfileEvent(
                                      signature: file,
                                      isUpdate:
                                          context.read<GlobalDataCubit>().loginModel!.user!.profileSignatureStatus ==
                                                  true &&
                                              signatureData.signatureFile1 != null &&
                                              signatureData.signatureFile1!.isNotEmpty,
                                      context: context,
                                    ));
                                  }
                                });
                              }
                            });
                          },
                          child: Container(
                            // height: tablet.value ? 180.h : 140.w,
                            // width: tablet.value ? 183.w : 143.h,
                            margin: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(16.r),
                              ),
                              border: Border.all(
                                color: Color(0xffE8E6EA),
                              ),
                            ),
                            child: ReusableSvg(
                              imageName: SvgImages.drawpencilIcon,
                              height: 143.w,
                              width: 143.h,
                              fit: BoxFit.none,
                            ),
                          ),
                        ),
                      ],
                    ),
              SizedBox(
                height: tablet.value ? 30.h : 20.h,
              ),
              ReusableText(
                text:
                    'Note: The uploaded Signatures will be used for E-Signing of bills and invoices generated during Quick Orders or Orders through the Lovoj Store.',
                fontSize: tablet.value ? 14.sp : 12.sp,
                maxLines: 6,
                textAlign: TextAlign.center,
                fontWeight: FontWeight.w400,
                color: AppColor.greyText.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
