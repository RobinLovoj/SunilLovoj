import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/fabric/model/fabric_gallery_detail_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

enum BuildingPDFStatusEnum { loading, sucess, error, idle, incomplete }

class FabricPDFExportPage extends HookWidget {
  const FabricPDFExportPage({super.key});

  @override
  Widget build(BuildContext context) {
    var isLoading = useState<bool>(false);
    var isLoadingMore = useState<bool>(false);
    var fabricList = useState<List<FabricDetails>>([]);
    var seelctedFabricList = useState<List<FabricDetails>>([]);
    final scrollController = useScrollController();
    var currentPage = useState<int>(0);
    var currentUpto = useState<int>(0);
    var totalList = useState<int>(0);
    var buildingPdf = useState<BuildingPDFStatusEnum>(BuildingPDFStatusEnum.idle);
    var errorInPDf = useState<String>('');
    var savedInPDf = useState<String>('');
    final tablet = useListenable(isTablet);
    void loadData(String pageNumber) {
      if (currentPage.value > 0) {
        isLoadingMore.value = true;
        isLoadingMore.notifyListeners();
      }
      DioClient dio = sl<DioClient>();
      if (context.read<GlobalDataCubit>().loginModel != null &&
          context.read<GlobalDataCubit>().loginModel!.user != null) {
        dio.get('/fabric/getfabric', queryParameters: {
          'search': context.read<GlobalDataCubit>().loginModel!.user!.storeNumber,
          'page': pageNumber,
        }).then((res) {
          FabricGalleryDetailResponseModel response = FabricGalleryDetailResponseModel.fromJson(res.data);
          currentUpto.value = response.showingResults?.to ?? 0;
          currentPage.value = response.page ?? 0;
          totalList.value = response.totalCount ?? 0;
          if (response.page == 1) {
            fabricList.value = List.from(response.fabrics ?? []);
            seelctedFabricList.value = List.from(response.fabrics ?? []);
          } else {
            fabricList.value.addAll(List.from(response.fabrics ?? []));
            seelctedFabricList.value.addAll(List.from(response.fabrics ?? []));
          }
          // Run load data until all the fabrics get loaded
          if (currentUpto.value < totalList.value && currentUpto.value != totalList.value) {
            loadData('${currentPage.value + 1}');
          }
          fabricList.notifyListeners();
          seelctedFabricList.notifyListeners();
        }).catchError((e) {
          debugPrint("Error getting all the Fabric List: $e");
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
      buildingPdf.value = BuildingPDFStatusEnum.loading;
      buildingPdf.notifyListeners();
      final pdf = pw.Document();
      List<pw.ImageProvider> _fabImages = [];
      for (int i = 0; i < seelctedFabricList.value.length; i++) {
        final netImage = await networkImage(seelctedFabricList.value[i].fabImage ?? '');
        _fabImages.add(netImage);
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
                    "${storeNUmber} Fabrics",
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
                fontSize: tablet.value ? 14.sp : 12.sp,
              ),
            );
          },
          build: (context) {
            List<pw.Widget> pageChildren = [];
            int itemsPerRow = 2; // Change as needed

            for (int i = 0; i < seelctedFabricList.value.length; i += itemsPerRow) {
              List<pw.Widget> rowChildren = [];
              for (int j = i; j < i + itemsPerRow && j < seelctedFabricList.value.length; j++) {
                var e = seelctedFabricList.value[j];
                rowChildren.add(
                  pw.Container(
                    width: tablet.value ? 260.w : 230.w,
                    height: tablet.value ? 130.w : 110.w,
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
                          width: tablet.value ? 120.w : 95.w,
                          height: tablet.value ? 120.w : 95.w,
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
                                e.fabName.toString().toTitleCase(),
                                maxLines: 1,
                                softWrap: true,
                                style: pw.TextStyle(
                                  fontSize: 12.sp,
                                  font: font,
                                ),
                              ),
                              pw.Text(
                                e.fabDashNumber ?? '',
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
      final path = '${directory}/fabric_${DateTime.now().microsecondsSinceEpoch}.pdf';
      final file = File(path);

      try {
        file.writeAsBytes(await pdf.save());
        debugPrint("PDF saved to $path");

        buildingPdf.value = BuildingPDFStatusEnum.sucess;
        buildingPdf.notifyListeners();
        savedInPDf.value = path;
        savedInPDf.notifyListeners();
      } catch (e) {
        buildingPdf.value = BuildingPDFStatusEnum.error;
        buildingPdf.notifyListeners();
        errorInPDf.value = "Error Saving PDF to $path ----- $e";
        errorInPDf.notifyListeners();
        debugPrint("Error Saving PDF to $path ----- $e");
      }
    }

    useEffect(() {
      Future.microtask(() {
        isLoading.value = true;
        loadData('0');
        scrollController.addListener(() {
          if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200) {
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
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColor.white,
        ),
        actions: seelctedFabricList.value.length > 0
            ? [
                Center(
                  child: ReusableText(
                    text: "(${seelctedFabricList.value.length > 9 ? '' : '0'}${seelctedFabricList.value.length})",
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColor.white,
                  ),
                ),
                ShrinkButton(
                  child: Container(
                    width: tablet.value ? 50.w : 40.w,
                    height: tablet.value ? 50.w : 40.w,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Icon(
                      Feather.check,
                      color: AppColor.white,
                      size: tablet.value ? 28.sp : 24.sp,
                    ),
                  ),
                  onPressed: () {
                    if (buildingPdf.value != BuildingPDFStatusEnum.loading) {
                      saveAsPDF();
                    }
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
                      controller: scrollController,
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
                                  text: "Available Fabric in Store",
                                  fontSize: tablet.value ? 18.sp : 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                InkWell(
                                  onTap: () {
                                    if (seelctedFabricList.value.length == fabricList.value.length) {
                                      seelctedFabricList.value = [];
                                    } else {
                                      seelctedFabricList.value = List.from(fabricList.value);
                                    }
                                    seelctedFabricList.notifyListeners();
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
                                            scale: tablet.value ? 1.2 : 0.8,
                                            child: Checkbox(
                                              value: seelctedFabricList.value.length == fabricList.value.length,
                                              activeColor: AppColor.pinkButton,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(4.r),
                                              ),
                                              side: BorderSide(
                                                color: AppColor.pinkButton,
                                              ),
                                              onChanged: (value) {
                                                if (seelctedFabricList.value.length == fabricList.value.length) {
                                                  seelctedFabricList.value = [];
                                                } else {
                                                  seelctedFabricList.value = List.from(fabricList.value);
                                                }
                                                seelctedFabricList.notifyListeners();
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: tablet.value ? 5.w : 2.w,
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
                            itemCount:
                                fabricList.value.where((e) => e.qrCodeURL != null && e.qrCodeURL!.isNotEmpty).length,
                            padding: EdgeInsets.only(
                              left: 20.w,
                              right: 20.w,
                              top: 20.h,
                              bottom: 24.h,
                            ),
                            itemBuilder: (context, index) {
                              FabricDetails item = fabricList.value[index];
                              return Stack(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (seelctedFabricList.value.contains(item)) {
                                        seelctedFabricList.value.remove(item);
                                      } else {
                                        seelctedFabricList.value.add(item);
                                      }
                                      seelctedFabricList.notifyListeners();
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
                                            imageUrl: item.fabImage ?? '',
                                            width: tablet.value ? 130.w : 100.w,
                                            height: tablet.value ? 130.w : 100.w,
                                            reusableImageType: ReusableImageType.Network,
                                          ),
                                          SizedBox(
                                            width: tablet.value ? 20.w : 10.w,
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 100.w,
                                                child: ReusableText(
                                                  text: item.fabName.toString().toTitleCase(),
                                                  maxLines: 3,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                                ),
                                              ),
                                              SizedBox(
                                                height: tablet.value ? 4.h : 2.h,
                                              ),
                                              SizedBox(
                                                width: 100.w,
                                                child: ReusableText(
                                                  text: item.fabDashNumber,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              SizedBox(
                                                height: tablet.value ? 4.h : 2.h,
                                              ),
                                              item.fabricCategory != null && item.fabricCategory!.isNotEmpty
                                                  ? SizedBox(
                                                      width: tablet.value ? 120.w : 100.w,
                                                      child: ReusableText(
                                                        text: item.fabricCategory![0].toString().toTitleCase(),
                                                        fontWeight: FontWeight.w500,
                                                      ),
                                                    )
                                                  : SizedBox.shrink(),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10.w,
                                          ),
                                          item.qrCodeURL != null && item.qrCodeURL!.isNotEmpty
                                              ? ReusableImage(
                                                  memoryImage: base64Decode(item.qrCodeURL ?? ''),
                                                  width: tablet.value ? 130.w : 100.w,
                                                  height: tablet.value ? 130.w : 100.w,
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
                                      scale: tablet.value ? 1.2 : 0.8,
                                      child: Checkbox(
                                        value: seelctedFabricList.value.contains(item),
                                        activeColor: AppColor.pinkButton,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4.r),
                                        ),
                                        side: BorderSide(
                                          color: AppColor.pinkButton,
                                        ),
                                        onChanged: (value) {
                                          if (seelctedFabricList.value.contains(item)) {
                                            seelctedFabricList.value.remove(item);
                                          } else {
                                            seelctedFabricList.value.add(item);
                                          }
                                          seelctedFabricList.notifyListeners();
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
                  ValueListenableBuilder(
                      valueListenable: buildingPdf,
                      builder: (context, value, child) {
                        return value == BuildingPDFStatusEnum.loading
                            ? Container(
                                width: double.maxFinite,
                                height: double.maxFinite,
                                color: Colors.black.withValues(alpha: 0.9),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    LoadingAnimationWidget.discreteCircle(
                                      color: AppColor.pinkButton,
                                      size: 120.sp,
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    ReusableText(
                                      text: "Please Hold on....",
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppFont.poppins,
                                      color: AppColor.white,
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ReusableText(
                                      text: "We are generating Fabric PDF",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                      color: AppColor.white,
                                    ),
                                  ],
                                ),
                              )
                            : value == BuildingPDFStatusEnum.error
                                ? Container(
                                    width: double.maxFinite,
                                    height: double.maxFinite,
                                    color: Colors.black.withValues(alpha: 0.9),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Lottie.asset(
                                          'assets/json/order_error.json',
                                          width: 450.w,
                                          height: 350.h,
                                          fit: BoxFit.cover,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableText(
                                          text: "Oopsie!!!",
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                          color: AppColor.white,
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        ReusableText(
                                          text: "${errorInPDf.value}",
                                          fontSize: 14.sp,
                                          maxLines: 10,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: AppFont.poppins,
                                          color: AppColor.white,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableButton(
                                          onPressed: () {
                                            buildingPdf.notifyListeners();
                                          },
                                          text: 'Continue',
                                          width: 150.w,
                                          hight: 47.h,
                                        )
                                      ],
                                    ),
                                  )
                                : value == BuildingPDFStatusEnum.incomplete
                                    ? Container(
                                        width: double.maxFinite,
                                        height: double.maxFinite,
                                        color: Colors.black.withValues(alpha: 0.9),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Lottie.asset(
                                              'assets/json/order_success.json',
                                              width: 450.w,
                                              height: 350.h,
                                              repeat: false,
                                              fit: BoxFit.cover,
                                            ),
                                            SizedBox(
                                              height: 20.h,
                                            ),
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              spacing: 10.h,
                                              children: [
                                                ReusableText(
                                                  text: "Fabric PDF Saved in",
                                                  fontSize: 26.sp,
                                                  fontWeight: FontWeight.w700,
                                                  fontFamily: AppFont.poppins,
                                                  color: AppColor.white,
                                                ),
                                                ReusableText(
                                                  text: "${savedInPDf.value}",
                                                  fontSize: 14.sp,
                                                  maxLines: 10,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: AppFont.poppins,
                                                  color: AppColor.pinkButton,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            ReusableText(
                                              text: "Successfully.....",
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: AppFont.poppins,
                                              color: AppColor.white,
                                            ),
                                            SizedBox(
                                              height: 20.h,
                                            ),
                                            ReusableButton(
                                              onPressed: () {
                                                buildingPdf.notifyListeners();
                                                context.pop();
                                              },
                                              text: 'Continue',
                                              width: 150.w,
                                              hight: 47.h,
                                            )
                                          ],
                                        ),
                                      )
                                    : value == BuildingPDFStatusEnum.sucess
                                        ? Container(
                                            width: double.maxFinite,
                                            height: double.maxFinite,
                                            color: Colors.black.withValues(alpha: 0.9),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Lottie.asset(
                                                  'assets/json/order_success.json',
                                                  width: 450.w,
                                                  height: 350.h,
                                                  fit: BoxFit.cover,
                                                ),
                                                SizedBox(
                                                  height: 20.h,
                                                ),
                                                Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  spacing: 10.h,
                                                  children: [
                                                    ReusableText(
                                                      text: "Successfully.....",
                                                      fontSize: 26.sp,
                                                      fontWeight: FontWeight.w700,
                                                      fontFamily: AppFont.poppins,
                                                      color: AppColor.pinkButton,
                                                    ),
                                                    ReusableText(
                                                      text: "Fabric PDF Saved in",
                                                      fontSize: 24.sp,
                                                      fontWeight: FontWeight.w700,
                                                      fontFamily: AppFont.poppins,
                                                      color: AppColor.white,
                                                    ),
                                                    GestureDetector(
                                                      onLongPress: () async {
                                                        await Clipboard.setData(ClipboardData(text: savedInPDf.value))
                                                            .then((_) {
                                                          ReusableSnackbar(
                                                            message: "Saved Path Copied to Clipboard",
                                                            isDefault: false,
                                                          ).showSnackMessage();
                                                        });
                                                      },
                                                      child: ReusableText(
                                                        text: "${savedInPDf.value}",
                                                        fontSize: 14.sp,
                                                        maxLines: 10,
                                                        textAlign: TextAlign.center,
                                                        fontWeight: FontWeight.w400,
                                                        fontFamily: AppFont.poppins,
                                                        color: AppColor.white,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 20.h,
                                                ),
                                                ReusableButton(
                                                  onPressed: () {
                                                    buildingPdf.value = BuildingPDFStatusEnum.idle;
                                                    buildingPdf.notifyListeners();
                                                    context.pop();
                                                  },
                                                  text: 'Continue',
                                                  width: 150.w,
                                                  hight: 47.h,
                                                )
                                              ],
                                            ),
                                          )
                                        : SizedBox();
                      })
                ],
              ),
      ),
    );
  }
}
