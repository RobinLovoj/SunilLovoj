// ignore_for_file: unused_field, must_be_immutable

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/custom_dropdown/reusable_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_like_button/reusable_likebutton.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesInvoicePage extends StatefulWidget {
  const SalesInvoicePage({super.key});

  @override
  State<SalesInvoicePage> createState() => _SalesInvoicePageState();
}

class _SalesInvoicePageState extends State<SalesInvoicePage> {
  final ValueNotifier<String> _role = ValueNotifier<String>('Send');
  // final ValueNotifier<String> _print =
  //     ValueNotifier<String>('assets/images/print.png');
  final ValueNotifier<String> _pdfPrint = ValueNotifier<String>('Pdf/Print');
  // final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  // PdfViewerController? pageController;

  Future<void> _sharePdf({required List<int> data}) async {
    Uint8List byte = Uint8List.fromList(data);
    final tempdir = await getTemporaryDirectory();
    final file = await File('${tempdir.path}/Invoice.pdf').create();
    file.writeAsBytesSync(byte);
    XFile xFile = XFile(file.path);
    await Share.shareXFiles([xFile]);
  }

  List<int> pdfList = [];

  Future<void> _sendPdf({required List<int> data}) async {
    Uint8List byte = Uint8List.fromList(data);
    final tempdir = await getTemporaryDirectory();
    final file = await File('${tempdir.path}/Invoice.pdf').create();
    file.writeAsBytesSync(byte);

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'swati.prajapati@lovoj.com',
      queryParameters: {
        'subject': 'Invoice',
        'body': file.path,
        // 'attachment': file.path,
      },
    );

    try {
      // ignore: deprecated_member_use
      if (await canLaunch(emailUri.toString())) {
        // ignore: deprecated_member_use
        await launch(emailUri.toString());
      } else {
        print('Could not launch $emailUri');
      }
    } catch (e) {
      print('Error encountered: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'INV-0001',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
        actions: [
          ReusableSvg(imageName: SvgImages.invoiceapp),
          SizedBox(
            width: 10.w,
          ),
          ReusableSvg(imageName: SvgImages.massage),
          SizedBox(
            width: 10.w,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 45.h,
                    child: Row(
                      children: [
                        ReusableSvg(imageName: SvgImages.editButton),
                        SizedBox(
                          width: 10.w,
                        ),
                        Container(
                          padding: EdgeInsets.zero,
                          width: 120.w,
                          child: ReusableDropdown(
                            width: 120.w,
                            fontSize: 12.sp,
                            boderRadius: 16.w,
                            border: OutlineInputBorder(
                                borderSide: BorderSide(color: AppColor.pinkButton, style: BorderStyle.solid)),
                            suffixIcon: Icon(
                              Icons.arrow_drop_down,
                              size: 20,
                              color: Color(0xffEE03C9),
                            ),
                            prefixIcon: Icon(
                              Icons.mail,
                              size: 15,
                              color: Color(0xffEE03C9),
                            ),
                            hintText: _role.value.toCapitalized(),
                            hintColor: Color(0xff000000),
                            onChanged: (p0) async {
                              _role.value = p0?.toLowerCase() ?? '';
                              if (p0 == 'Email') {
                                _sendPdf(data: pdfList);
                              }
                            },
                            items: <String>[
                              'Email',
                            ]
                                .map((e) => DropdownMenuItem<String>(
                                      value: e,
                                      child: ReusableText(
                                        text: e,
                                        fontSize: 12.sp,
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        ReusableSvg(
                          imageName: SvgImages.shareButton,
                          onTap: () async {
                            _sharePdf(data: pdfList);
                          },
                        ),
                      ],
                    ),
                  ),
                  Container(child: ReusableSvg(imageName: SvgImages.mainIcon)),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Container(
                width: 150.w,
                child: ReusableDropdown(
                  fontSize: 12.sp,
                  boderRadius: 16,
                  border:
                      OutlineInputBorder(borderSide: BorderSide(color: AppColor.pinkButton, style: BorderStyle.solid)),
                  suffixIcon: Icon(
                    Icons.arrow_drop_down,
                    size: 20,
                    color: Color(0xffEE03C9),
                  ),
                  prefixIcon: ReusableSvg(imageName: SvgImages.pdfPrintIcon),
                  hintText: _pdfPrint.value.toCapitalized(),
                  onChanged: (p0) {
                    _pdfPrint.value = p0?.toLowerCase() ?? '';
                  },
                  items: <String>[
                    'PDF/Print',
                  ]
                      .map((e) => DropdownMenuItem<String>(
                            value: e,
                            child: ReusableText(
                              text: e,
                              fontSize: 12.sp,
                            ),
                          ))
                      .toList(),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              PdfPreviewWidget(
                returnFunction: (msg) async {
                  setState(() {
                    pdfList = msg;
                  });
                },
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableButton(
                width: 100.w,
                hight: 43.h,
                isBoxDecoration: false,
                buttonBackgroundColor: AppColor.pinkButton,
                onPressed: () async {
                  _showPdfPreview(context);
                },
                text: "Preview",
                style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPdfPreview(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: MediaQuery.of(context).size.height * 0.8,
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: PdfPreviewWidget(returnFunction: (data) async {}),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      ReusableButton(
                        width: 167.w,
                        hight: 43.h,
                        isBoxDecoration: false,
                        buttonBackgroundColor: AppColor.pinkButton,
                        onPressed: () async {
                          // await _saveAssetPdfToFile(
                          //     'assets/images/sample.pdf', 'sample.pdf');
                        },
                        text: "Download Now",
                        style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w500),
                      ),
                    ],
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

class PdfPreviewWidget extends StatelessWidget {
  PdfReturnFunction? returnFunction;
  // PdfViewerController? controller;
  PdfPreviewWidget({this.returnFunction});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: MediaQuery.maybeSizeOf(context)!.height * 0.6,
        child: PDF(
          defaultPage: 0,
          enableSwipe: true,
          swipeHorizontal: true,
          autoSpacing: false,
          pageFling: false,
          backgroundColor: AppColor.white,
          onViewCreated: (controller) {},
          onError: (error) {
            debugPrint("Error In Pdf View $error");
          },
          onPageError: (page, error) {
            debugPrint('$page: ${error.toString()}');
          },
          onPageChanged: (int? page, int? total) {
            debugPrint('page change: $page/$total');
          },
        ).fromAsset(
          'assets/images/sample.pdf',
          loadingWidget: () => ReusableCircularProgress.circularProgressIndicator(),
          errorWidget: (error) => ReusableText(text: "Oopse! Something Wrong Happend!!"),
        )
        // SfPdfViewer.asset(
        //   'assets/images/sample.pdf',
        //   controller: controller,
        //   onDocumentLoaded: (details) {
        //     details.document.save().then((value) {
        //       returnFunction!(value);
        //     });
        //   },
        // enableTextSelection: true,
        // ),
        );
  }
}
