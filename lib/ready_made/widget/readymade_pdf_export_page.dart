// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ReadymadePDFExportPage extends HookWidget {
  const ReadymadePDFExportPage({super.key});

  @override
  Widget build(BuildContext context) {
    var isLoading = useState<bool>(false);
    var isLoadingMore = useState<bool>(false);
    var savingPdf = useState<bool>(false);
    var currentPage = useState<int>(0);
    var currentUpto = useState<int>(0);
    var totalList = useState<int>(0);
    var _gallaryList = useState<List<ReadymadeProduct>>([]);
    var seelctedProductList = useState<List<ReadymadeProduct>>([]);
    var _scrollcontroller = useScrollController();

    void loadData(String pageNumber) {
      if (currentPage.value > 0) {
        isLoadingMore.value = true;
        isLoadingMore.notifyListeners();
      }
      DioClient dio = sl<DioClient>();
      if (context.read<GlobalDataCubit>().loginModel != null &&
          context.read<GlobalDataCubit>().loginModel!.user != null) {
        dio.get(ApiUrls.quickOrderSetupReadymadeGallery, queryParameters: {
          'storeId': context.read<GlobalDataCubit>().loginModel!.user!.storeId,
          'page': pageNumber,
        }).then((res) {
          ReadyMadeSetupGallary response = ReadyMadeSetupGallary.fromJson(res.data);
          currentUpto.value = response.showingResult?.to ?? 0;
          currentPage.value = response.page ?? 0;
          totalList.value = response.totalCount ?? 0;
          if (response.page == 1) {
            _gallaryList.value = List.from(response.readymadeProducts ?? []);
          } else {
            _gallaryList.value.addAll(List.from(response.readymadeProducts ?? []));
          }
          _gallaryList.notifyListeners();
        }).catchError((e) {
          debugPrint("Error getting all the Readymade List: $e");
        }).whenComplete(() {
          isLoading.value = false;
          isLoading.notifyListeners();
          isLoadingMore.value = false;
          isLoadingMore.notifyListeners();
        });
      }
    }

    Future<String?> getDownloadPath() async {
      Directory? directory;
      try {
        if (Platform.isIOS) {
          directory = await getApplicationDocumentsDirectory();
        } else {
          directory = Directory('/storage/emulated/0/Download');

          if (!await directory.exists()) directory = await getExternalStorageDirectory();
        }
      } catch (err, stack) {
        print("Cannot get download folder path $stack  $err");
      }
      return directory?.path;
    }

    Future<void> saveAsPDF() async {
      savingPdf.value = true;
      savingPdf.notifyListeners();
      final pdf = pw.Document();
      List<pw.ImageProvider> _fabImages = [];
      for (int i = 0; i < _gallaryList.value.length; i++) {
        final imageUrl = _gallaryList.value[i].readymadeProductImage![0];
        if (imageUrl.isNotEmpty) {
          final netImage = await networkImage(imageUrl);
          _fabImages.add(netImage);
        } else {
          debugPrint("Invalid image URL: $imageUrl");
        }
      }
      final font = await PdfGoogleFonts.poppinsRegular();
      final headerfont = await PdfGoogleFonts.poppinsSemiBold();
      final storeNUmber = context.read<GlobalDataCubit>().loginModel!.user!.storeNumber;
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.start,
          header: (context) {
            return pw.Container(
              width: double.maxFinite,
              margin: pw.EdgeInsets.only(bottom: 10.h),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    "${storeNUmber} Readymade",
                    style: pw.TextStyle(
                      font: headerfont,
                      fontSize: 18.sp,
                    ),
                  ),
                  pw.Text(
                    "${DateFormat('dd-MM-yyyy').format(DateTime.now())}",
                    style: pw.TextStyle(
                      font: font,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            );
          },
          footer: (context) {
            return pw.Text(
              '${context.pageNumber}',
              softWrap: true,
              style: pw.TextStyle(
                font: font,
                fontSize: 12.sp,
              ),
            );
          },
          build: (context) {
            List<pw.Widget> pageChildren = [];
            int itemsPerRow = 2; // Change as needed

            for (int i = 0; i < _gallaryList.value.length; i += itemsPerRow) {
              List<pw.Widget> rowChildren = [];
              for (int j = i; j < i + itemsPerRow && j < _gallaryList.value.length; j++) {
                var e = _gallaryList.value[j];
                rowChildren.add(
                  pw.Container(
                    width: 250.w,
                    height: 110.w,
                    margin: pw.EdgeInsets.only(
                      right: 6.w,
                      bottom: 6.w,
                    ),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(
                        width: 0.8.w,
                        color: PdfColors.grey300,
                      ),
                      borderRadius: pw.BorderRadius.circular(12.r),
                    ),
                    alignment: pw.Alignment.topLeft,
                    padding: pw.EdgeInsets.all(8.w),
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      children: [
                        pw.Image(
                          pw.MemoryImage(base64Decode(e.qrCodeURL ?? '')),
                          width: 95.w,
                          height: 95.w,
                          fit: pw.BoxFit.fill,
                        ),
                        pw.SizedBox(width: 5.w),
                        pw.SizedBox(
                          width: 150.w,
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.SizedBox(height: 8.h),
                              pw.Image(
                                _fabImages[j],
                                width: 50.w,
                                height: 50.w,
                                fit: pw.BoxFit.cover,
                              ),
                              pw.SizedBox(height: 2.h),
                              pw.Text(
                                e.productName.toString().toTitleCase(),
                                maxLines: 1,
                                softWrap: true,
                                style: pw.TextStyle(
                                  fontSize: 12.sp,
                                  font: font,
                                ),
                              ),
                              pw.Text(
                                e.productNumber ?? '',
                                maxLines: 1,
                                softWrap: true,
                                style: pw.TextStyle(
                                  fontSize: 12.sp,
                                  font: font,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              pageChildren.add(
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.start,
                  children: rowChildren,
                ),
              );
            }

            return pageChildren;
          },
        ),
      );
      final directory = await getDownloadPath();
      final path = '${directory}/readymade_${DateTime.now().microsecondsSinceEpoch}.pdf';
      final file = File(path);
      try {
        file.writeAsBytes(await pdf.save());
        debugPrint("PDF saved to $path");
        savingPdf.value = false;
        savingPdf.notifyListeners();
        ReusableSnackbar(message: "Readymade Exported as PDF", isDefault: false, isError: false).showSnackMessage();
      } catch (e) {
        savingPdf.value = false;
        savingPdf.notifyListeners();
        ReusableSnackbar(message: "Readymade Exporting as PDF Failed", isDefault: false, isError: true)
            .showSnackMessage();
        debugPrint("Error Saving PDF saved to $path ----- $e");
      }
    }

    useEffect(() {
      Future.microtask(() {
        isLoading.value = true;
        loadData('0');
        _scrollcontroller.addListener(() {
          if (_scrollcontroller.position.pixels >= _scrollcontroller.position.maxScrollExtent - 200) {
            if (currentUpto.value < totalList.value &&
                currentUpto.value != totalList.value &&
                !isLoadingMore.value &&
                !isLoading.value) {
              loadData('${currentPage.value + 1}');
            }
          }
        });
        debugPrint("page rebuilding...");
      });
      return () {};
    }, const []);
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        backgroundColor: AppColor.pinkButton.withValues(alpha: 0.8),
        centerTitle: false,
        title: ReusableText(
          text: "Export PDF",
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColor.white,
        ),
        actions: _gallaryList.value.length > 0
            ? [
                Center(
                  child: ReusableText(
                    text: "(${_gallaryList.value.length > 9 ? '' : '0'}${_gallaryList.value.length})",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColor.white,
                  ),
                ),
                ShrinkButton(
                  child: Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Icon(
                      Feather.check,
                      color: AppColor.white,
                      size: 24.sp,
                    ),
                  ),
                  onPressed: () {
                    saveAsPDF();
                  },
                ),
                SizedBox(
                  width: 13.w,
                ),
              ]
            : null,
      ),
      body: SafeArea(
        child: isLoading.value
            ? Center(
                child: ReusableCircularProgress.dotProgressIndicator(),
              )
            : Stack(
                fit: StackFit.expand,
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: double.maxFinite,
                    child: SingleChildScrollView(
                      controller: _scrollcontroller,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableText(
                                  text: "Available Readymade",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                InkWell(
                                  onTap: () {
                                    if (seelctedProductList.value.length == _gallaryList.value.length) {
                                      seelctedProductList.value = [];
                                    } else {
                                      seelctedProductList.value = List.from(_gallaryList.value);
                                    }
                                    seelctedProductList.notifyListeners();
                                  },
                                  child: SizedBox(
                                    width: 120.w,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 18.w,
                                          height: 18.h,
                                          child: Transform.scale(
                                            scale: 0.8,
                                            child: Checkbox(
                                              value: seelctedProductList.value.length == _gallaryList.value.length,
                                              activeColor: AppColor.pinkButton,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.r),
                                              ),
                                              side: BorderSide(
                                                color: AppColor.pinkButton,
                                              ),
                                              onChanged: (value) {
                                                if (seelctedProductList.value.length == _gallaryList.value.length) {
                                                  seelctedProductList.value = [];
                                                } else {
                                                  seelctedProductList.value = List.from(_gallaryList.value);
                                                }
                                                seelctedProductList.notifyListeners();
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 2.w,
                                        ),
                                        ReusableText(
                                          text: "Select All",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            addRepaintBoundaries: false,
                            addAutomaticKeepAlives: false,
                            itemCount: _gallaryList.value.length,
                            padding: EdgeInsets.only(
                              left: 20.w,
                              right: 20.w,
                              top: 20.h,
                              bottom: 24.h,
                            ),
                            itemBuilder: (context, index) {
                              ReadymadeProduct item = _gallaryList.value[index];
                              return Stack(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (seelctedProductList.value.contains(item)) {
                                        seelctedProductList.value.remove(item);
                                      } else {
                                        seelctedProductList.value.add(item);
                                      }
                                      seelctedProductList.notifyListeners();
                                    },
                                    child: Container(
                                      width: double.maxFinite,
                                      padding: EdgeInsets.all(12.w),
                                      decoration: BoxDecoration(
                                          color: AppColor.white, borderRadius: BorderRadius.circular(12.r)),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableImage(
                                            imageUrl: item.readymadeProductImage![0],
                                            width: 100.w,
                                            height: 100.w,
                                            reusableImageType: ReusableImageType.Network,
                                          ),
                                          SizedBox(
                                            width: 10.w,
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 100.w,
                                                child: ReusableText(
                                                  text: item.productName.toString().toTitleCase(),
                                                  maxLines: 3,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 2.h,
                                              ),
                                              SizedBox(
                                                width: 100.w,
                                                child: ReusableText(
                                                  text: item.productNumber,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 2.h,
                                              ),
                                              // item.material != null && item.material!.isNotEmpty
                                              //     ? SizedBox(
                                              //         width: 100.w,
                                              //         child: ReusableText(
                                              //           text: item.material![0].toString().toTitleCase(),
                                              //           fontWeight: FontWeight.w500,
                                              //         ),
                                              //       )
                                              //     : SizedBox.shrink(),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10.w,
                                          ),
                                          item.qrCodeURL != null && item.qrCodeURL!.isNotEmpty
                                              ? ReusableImage(
                                                  memoryImage: base64Decode(item.qrCodeURL ?? ''),
                                                  width: 100.w,
                                                  height: 100.w,
                                                  reusableImageType: ReusableImageType.Memory,
                                                )
                                              : SizedBox.shrink(),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: -15,
                                    left: -15,
                                    child: Transform.scale(
                                      scale: 0.8,
                                      child: Checkbox(
                                        value: seelctedProductList.value.contains(item),
                                        activeColor: AppColor.pinkButton,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.r),
                                        ),
                                        side: BorderSide(
                                          color: AppColor.pinkButton,
                                        ),
                                        onChanged: (value) {
                                          if (seelctedProductList.value.contains(item)) {
                                            seelctedProductList.value.remove(item);
                                          } else {
                                            seelctedProductList.value.add(item);
                                          }
                                          seelctedProductList.notifyListeners();
                                        },
                                      ),
                                    ),
                                  )
                                ],
                              );
                            },
                            separatorBuilder: (context, index) => SizedBox(
                              height: 20.h,
                            ),
                          ),
                          isLoadingMore.value
                              ? Center(
                                  child: ReusableCircularProgress.loadMoreIndicator(),
                                )
                              : SizedBox.shrink(),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                  savingPdf.value
                      ? Container(
                          width: double.maxFinite,
                          height: double.maxFinite,
                          color: Colors.black.withValues(alpha: 0.6),
                          child: Center(
                            child: Container(
                              width: 50.w,
                              height: 50.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.white,
                              ),
                              alignment: Alignment.center,
                              child: ReusableCircularProgress.dotProgressIndicator(),
                            ),
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              ),
      ),
    );
  }
}
