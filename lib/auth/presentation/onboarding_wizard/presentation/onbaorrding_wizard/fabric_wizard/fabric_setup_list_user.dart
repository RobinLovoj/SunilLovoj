
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/custom_popup.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/model/user_fabric_get_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/visit_store/store/model/store_fabric_model.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

DioClient client = sl<DioClient>();

class FabricSetupList extends HookWidget {
  const FabricSetupList({super.key});

  @override
  Widget build(BuildContext context) {
    var _selectedAll = useState<bool>(false);
    // var _isSaving = useState<bool>(false);
    var _fabrics = useState<List<Fabric>>([]);
    var _ownedFabrics = useListenable(userFabric);
    var _preaddedFabrics = useState<List<Fabric>>([]);
    var _preOwnedLength = useState<int>(0);
    var _categories = useState<List<String>>([]);

    void loadPreOwnedFabric() async {
      await client
          .get('/auth/stores?storeNumber=${context.read<GlobalDataCubit>().loginModel!.user!.storeNumber}')
          .then((res) {
        if (res.statusCode == 200) {
          StoreModel homeModel = StoreModel.fromJson(res.data['stores'][0] as Map<String, dynamic>);
          _preaddedFabrics.value.clear();

          for (StoreFabImages item in homeModel.fabImages ?? []) {
            Fabric e = Fabric.fromJson(item.toJson());
            _preaddedFabrics.value.add(e);
            if (_fabrics.value
                    .where((ef) =>
                        ef.fabDashNumber ==
                        e.fabDashNumber!
                            .replaceAll("${context.read<GlobalDataCubit>().loginModel!.user!.storeNumber}", ""))
                    .length >
                0) {
              _preOwnedLength.value++;
            }
          }
          _preaddedFabrics.notifyListeners();
          _preOwnedLength.notifyListeners();
          debugPrint("Loading Owned Fabrics ${_preaddedFabrics.value.length}");
        }
      }).catchError((e) {
        debugPrint("Error Getting Admin Fabrics $e");
      });
    }

    void loadSuperAdminFabric() async {
      await client.get(ApiUrls.userFabricGet).then((res) {
        if (res.statusCode == 200) {
          _fabrics.value.clear();
          _categories.value.clear();

          for (var item in res.data['fabrics'] ?? []) {
            Fabric e = Fabric.fromJson(item);
            _fabrics.value.add(e);

            if (!_categories.value.contains(e.fabricCategory?[0] ?? 'NA')) {
              _categories.value.add(e.fabricCategory?[0] ?? 'NA');
            }
          }
          _fabrics.notifyListeners();
          _categories.notifyListeners();
          loadPreOwnedFabric();
        }
      }).catchError((e) {
        debugPrint("Error Getting Super Admin Product $e");
      });
    }

    useEffect(() {
      Future.microtask(() {
        loadSuperAdminFabric();
      });
      return () {};
    }, []);

    return SizedBox(
      width: double.maxFinite,
      height: 670.h,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 30.h,
            ),
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.symmetric(horizontal: 24.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Color(0xffe8e6ea),
                ),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColor.pinkButton.withValues(alpha: 0.2),
                        radius: 40.r,
                        child: Center(
                          child: ReusableImage(
                            assetsImageName: PngImages.fabric_add,
                            reusableImageType: ReusableImageType.Assets,
                            width: 40.w,
                            height: 40.w,
                            boxFit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      SizedBox(
                        width: 133.w,
                        child: ReusableText(
                          text: "Fabric Setup",
                          fontFamily: AppFont.poppins,
                          fontSize: 20.sp,
                          maxLines: 2,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  _fabrics.value.isNotEmpty
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 16.w,
                              height: 16.w,
                              child: Transform.scale(
                                scale: 0.8,
                                child: Checkbox(
                                  value: _selectedAll.value,
                                  side: BorderSide(
                                    width: 1.w,
                                    color: AppColor.pinkButton,
                                  ),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                                  activeColor: AppColor.pinkButton,
                                  onChanged: (isTrue) async {
                                    _selectedAll.value = !_selectedAll.value;
                                    if ((isTrue ?? false) == false) {
                                      _ownedFabrics.value.clear();
                                      _ownedFabrics.notifyListeners();
                                    } else {
                                      _ownedFabrics.value.clear();
                                      for (var element in _fabrics.value) {
                                        if (_preaddedFabrics.value
                                                .where((e) => e.fabDashNumber == element.fabDashNumber)
                                                .length ==
                                            0) {
                                          _ownedFabrics.value.add(element);
                                        }
                                      }
                                      _ownedFabrics.notifyListeners();
                                    }
                                  },
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            ReusableText(
                              text: "Select All",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                              color: AppColor.pinkButton,
                            )
                          ],
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: 20.h,
                  ),
                  _categories.value.isNotEmpty
                      ? ListView.separated(
                          shrinkWrap: true,
                          addRepaintBoundaries: true,
                          padding: EdgeInsets.zero,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: _categories.value.length,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ReusableText(
                                  text: _categories.value[index],
                                  fontSize: 16.sp,
                                  fontFamily: AppFont.poppins,
                                  color: AppColor.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                GridView.builder(
                                  shrinkWrap: true,
                                  addRepaintBoundaries: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  padding: EdgeInsets.zero,
                                  itemCount: _fabrics.value
                                      .where((e) => e.fabricCategory!.contains(_categories.value[index]))
                                      .length,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    mainAxisSpacing: 10.h,
                                    crossAxisSpacing: 10.w,
                                    mainAxisExtent: 73.h,
                                  ),
                                  itemBuilder: (context, gridIndex) {
                                    Fabric item = _fabrics.value
                                        .where((e) => e.fabricCategory!.contains(_categories.value[index]))
                                        .toList()[gridIndex];
                                    int _ownedIndex =
                                        _ownedFabrics.value.indexWhere((e) => e.fabDashNumber == item.fabDashNumber);
                                    int _preownedIndex = _preaddedFabrics.value.indexWhere((e) =>
                                        e.fabDashNumber!.replaceAll(
                                            "${context.read<GlobalDataCubit>().loginModel!.user!.storeNumber}", "") ==
                                        item.fabDashNumber);

                                    return SizedBox(
                                      height: 73.h,
                                      width: 73.w,
                                      child: Stack(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              if (_preownedIndex == -1) {
                                                if (_ownedIndex != -1) {
                                                  _ownedFabrics.value.removeAt(_ownedIndex);
                                                  _ownedFabrics.notifyListeners();
                                                } else {
                                                  _ownedFabrics.value.add(item);
                                                  _ownedFabrics.notifyListeners();
                                                }

                                                if (_ownedFabrics.value.length ==
                                                    (_fabrics.value.length - _preOwnedLength.value)) {
                                                  _selectedAll.value = true;
                                                  _selectedAll.notifyListeners();
                                                } else {
                                                  _selectedAll.value = false;
                                                  _selectedAll.notifyListeners();
                                                }
                                              }
                                            },
                                            child: Container(
                                              height: 73.h,
                                              width: 73.w,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(2.4.r),
                                                  border: Border.all(width: 1.w, color: Color(0xffe7e7e6))),
                                              child: Stack(
                                                alignment: Alignment.topLeft,
                                                children: [
                                                  ReusableImage(
                                                    imageUrl: item.fabImage,
                                                    height: 73.h,
                                                    width: 73.w,
                                                    boxFit: BoxFit.fill,
                                                    borderRadius: BorderRadius.circular(2.4.r),
                                                    reusableImageType: ReusableImageType.Network,
                                                  ),
                                                  _preownedIndex == -1
                                                      ? Positioned(
                                                          top: 2,
                                                          left: 2,
                                                          child: SizedBox(
                                                            width: 16.w,
                                                            height: 16.w,
                                                            child: Transform.scale(
                                                              scale: 0.8,
                                                              child: Checkbox(
                                                                value: _ownedIndex != -1,
                                                                side: BorderSide(
                                                                  width: 2.w,
                                                                  color: Color(0xffd3d3d3),
                                                                ),
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(2.r),
                                                                ),
                                                                activeColor: AppColor.pinkButton,
                                                                onChanged: (value) {
                                                                  if (_ownedIndex != -1) {
                                                                    _ownedFabrics.value.removeAt(_ownedIndex);
                                                                    _ownedFabrics.notifyListeners();
                                                                  } else {
                                                                    _ownedFabrics.value.add(item);
                                                                    _ownedFabrics.notifyListeners();
                                                                  }
                                                                  if (_ownedFabrics.value.length ==
                                                                      (_fabrics.value.length -
                                                                          (_fabrics.value.length -
                                                                              _preOwnedLength.value))) {
                                                                    _selectedAll.value = true;
                                                                    _selectedAll.notifyListeners();
                                                                  } else {
                                                                    _selectedAll.value = false;
                                                                    _selectedAll.notifyListeners();
                                                                  }
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                      : SizedBox.shrink()
                                                ],
                                              ),
                                            ),
                                          ),
                                          _preownedIndex != -1
                                              ? Transform.scale(
                                                  scale: 0.7,
                                                  child: Banner(
                                                    color: Color.fromARGB(255, 152, 12, 2),
                                                    message: "Owned",
                                                    location: BannerLocation.topStart,
                                                    textStyle: TextStyle(
                                                      fontFamily: AppFont.poppins,
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w500,
                                                      color: AppColor.white,
                                                    ),
                                                  ),
                                                )
                                              : SizedBox.shrink()
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => SizedBox(
                            height: 20.h,
                          ),
                        )
                      : SizedBox.shrink()
                ],
              ),
            ),
            _fabrics.value.isNotEmpty
                ? Column(
                    children: [
                      // SizedBox(
                      //   height: 30.h,
                      // ),
                      // ReusableButton(
                      //   isBoxDecoration: true,
                      //   isLoading: _isSaving.value,
                      //   boxShadowColor: AppColor.pinkButton.withValues(alpha: 0.3),
                      //   spreadRadius: 0,
                      //   onPressed: () {
                      //     saveFabricForuser();
                      //   },
                      //   text: 'Add Fabric to Store',
                      //   fontFamily: AppFont.poppins,
                      //   fontSize: 16.sp,
                      // ),
                      // SizedBox(
                      //   height: 20.h,
                      // ),
                      // ReusableText(
                      //   text: "OR",
                      //   fontSize: 16.sp,
                      //   fontWeight: FontWeight.w400,
                      // ),
                      SizedBox(
                        height: 10.h,
                      ),
                      CustomPopup(
                          content: Container(
                            width: double.maxFinite,
                            height: 400.h,
                            color: AppColor.white,
                            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: "Setup your own fabric",
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                SizedBox(
                                  width: 300.w,
                                  child: ReusableText(
                                    text:
                                        "Step 1. Complete the Setup then Navigate to Home Page.\n\nStep 2. Open Side Menu and Select Settings.\n\nStep 3. Scroll Down and Select Fabric Option in Setting Page.\n\nStep 4. Choose Add Your Own Option at the top of the page.\n\nStep 5. Follow the Steps and Setup your own Fabric.",
                                    fontSize: 14.sp,
                                    maxLines: 20,
                                    color: Color(0xff6d6d6d),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          backgroundColor: AppColor.white,
                          barrierColor: AppColor.black.withValues(alpha: 0.5),
                          borderRadius: 15.r,
                          horizontalMargin: 12.w,
                          verticalMargin: 20.h,
                          onTap: () {},
                          child: Container(
                            width: 295.w,
                            height: 53.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.r),
                              color: AppColor.white,
                              border: Border.all(width: 1.w, color: AppColor.pinkButton),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0, 4),
                                  color: AppColor.pinkButton.withValues(alpha: 0.3),
                                  blurRadius: 60.r,
                                  spreadRadius: 0,
                                )
                              ],
                            ),
                            child: Center(
                              child: ReusableText(
                                text: "Add Your Own Fabric",
                                fontSize: 16.sp,
                                fontFamily: AppFont.poppins,
                                color: AppColor.pinkButton,
                              ),
                            ),
                          )),
                    ],
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 50.h,
            ),
          ],
        ),
      ),
    );
  }
}
