import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/visit_store/store/model/store_model.dart';

DioClient client = sl<DioClient>();

class FabricSetupList extends HookWidget {
  const FabricSetupList({super.key});

  @override
  Widget build(BuildContext context) {
    // Consolidated state management
    final state = useState<_FabricSetupState>(
      _FabricSetupState(
        selectedAll: false,
        fabrics: [],
        preaddedFabrics: [],
        categories: [],
      ),
    );

    final _ownedFabrics = useListenable(userFabric);
    final isLoading = useState<bool>(false);
    final tablet = useListenable(isTablet);

    Future<void> loadPreOwnedFabric() async {
      try {
        final res = await client.get(
          '/auth/stores?storeNumber=${context.read<GlobalDataCubit>().loginModel!.user!.storeNumber}',
        );

        if (res.statusCode == 200) {
          final storeModel = StoreModel.fromJson(res.data['stores'][0] as Map<String, dynamic>);
          final preadded = storeModel.fabImages?.map((e) => Fabric.fromJson(e.toJson())).toList() ?? [];

          if (context.mounted) {
            state.value = state.value.copyWith(preaddedFabrics: preadded);
          }
        }
      } catch (e) {
        debugPrint("Error Getting Admin Fabrics $e");
      }
    }

    // Load fabrics with proper cleanup
    Future<void> loadFabrics() async {
      if (isLoading.value) return;
      isLoading.value = true;

      try {
        // Load super admin fabrics
        final res = await client.get(ApiUrls.userFabricGet);
        if (res.statusCode == 200) {
          final newState = state.value.copyWith(
            fabrics: (res.data['fabrics'] as List).map((e) => Fabric.fromJson(e)).toList(),
            categories: (res.data['fabrics'] as List)
                .map((e) => Fabric.fromJson(e).fabricCategory?[0] ?? 'NA')
                .toSet()
                .toList(),
          );

          if (context.mounted) {
            state.value = newState;
          }

          // Load pre-owned fabrics after super admin fabrics are loaded
          await loadPreOwnedFabric();
        }
      } catch (e) {
        debugPrint("Error Getting Super Admin Product $e");
      } finally {
        if (context.mounted) {
          isLoading.value = false;
        }
      }
    }

    // Initialize only once
    useEffect(() {
      loadFabrics();
      return () {
        // Cleanup if needed
      };
    }, []);

    // Calculate pre-owned length based on current state
    final preOwnedLength = useMemoized(() {
      return state.value.preaddedFabrics.where((e) {
        final storeNumber = context.read<GlobalDataCubit>().loginModel!.user!.storeNumber;
        final normalizedNumber = e.fabDashNumber?.replaceAll(storeNumber ?? "", "") ?? "";
        return state.value.fabrics.any((f) => f.fabDashNumber == normalizedNumber);
      }).length;
    }, [state.value.preaddedFabrics, state.value.fabrics]);

    // Handle select all functionality
    void handleSelectAll(bool? isTrue) {
      final newSelectedAll = isTrue ?? false;
      final List<Fabric> newOwnedFabrics = newSelectedAll
          ? state.value.fabrics.where((element) {
              return !state.value.preaddedFabrics.any((e) => e.fabDashNumber == element.fabDashNumber);
            }).toList()
          : [];

      if (context.mounted) {
        state.value = state.value.copyWith(selectedAll: newSelectedAll);
        _ownedFabrics.value = newOwnedFabrics;
      }
    }

    // Handle individual fabric selection
    void handleFabricSelection(Fabric item) {
      final ownedIndex = _ownedFabrics.value.indexWhere((e) => e.fabDashNumber == item.fabDashNumber);
      final preownedIndex = state.value.preaddedFabrics.indexWhere((e) =>
          e.fabDashNumber?.replaceAll("${context.read<GlobalDataCubit>().loginModel!.user!.storeNumber}", "") ==
          item.fabDashNumber);

      if (preownedIndex == -1) {
        final newOwnedFabrics = List<Fabric>.from(_ownedFabrics.value);
        if (ownedIndex != -1) {
          newOwnedFabrics.removeAt(ownedIndex);
        } else {
          newOwnedFabrics.add(item);
        }

        _ownedFabrics.value = newOwnedFabrics;

        // Update select all state
        final allSelected = newOwnedFabrics.length == (state.value.fabrics.length - preOwnedLength);
        if (context.mounted) {
          state.value = state.value.copyWith(selectedAll: allSelected);
        }
      }
    }

    return SizedBox(
      width: double.maxFinite,
      height: tablet.value ? 870.h : 670.h,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30.h),
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.symmetric(horizontal: 24.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xffe8e6ea)),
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
                      SizedBox(width: 20.w),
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
                  SizedBox(height: 10.h),
                  if (state.value.fabrics.isNotEmpty)
                    GestureDetector(
                      onTap: () => handleSelectAll(!state.value.selectedAll),
                      child: Container(
                        color: Colors.transparent,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: tablet.value ? 20.w : 16.w,
                              height: tablet.value ? 20.w : 16.w,
                              child: Transform.scale(
                                scale: 1.0,
                                child: Checkbox(
                                  value: state.value.selectedAll,
                                  side: BorderSide(
                                    width: 1.w,
                                    color: AppColor.pinkButton,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                  activeColor: AppColor.pinkButton,
                                  onChanged: handleSelectAll,
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            ReusableText(
                              text: "Select All",
                              fontSize: tablet.value ? 18.sp : 14.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                              color: AppColor.pinkButton,
                            )
                          ],
                        ),
                      ),
                    ),
                  SizedBox(height: 20.h),
                  if (state.value.categories.isNotEmpty)
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.value.categories.length,
                      itemBuilder: (context, index) {
                        final category = state.value.categories[index];
                        final categoryFabrics =
                            state.value.fabrics.where((e) => e.fabricCategory!.contains(category)).toList();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ReusableText(
                              text: category,
                              fontSize: tablet.value ? 18.sp : 16.sp,
                              fontFamily: AppFont.poppins,
                              color: AppColor.black,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: 20.h),
                            Container(
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: categoryFabrics.length,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  mainAxisSpacing: 5.h,
                                  crossAxisSpacing: 10.w,
                                  mainAxisExtent: 173.h,
                                ),
                                itemBuilder: (context, gridIndex) {
                                  final item = categoryFabrics[gridIndex];
                                  final ownedIndex =
                                      _ownedFabrics.value.indexWhere((e) => e.fabDashNumber == item.fabDashNumber);
                                  final preownedIndex = state.value.preaddedFabrics.indexWhere((e) =>
                                      e.fabDashNumber?.replaceAll(
                                          "${context.read<GlobalDataCubit>().loginModel!.user!.storeNumber}", "") ==
                                      item.fabDashNumber);

                                  return _FabricItem(
                                    item: item,
                                    isOwned: ownedIndex != -1,
                                    isPreowned: preownedIndex != -1,
                                    onTap: () => handleFabricSelection(item),
                                    isTablet: tablet.value,
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(height: 20.h),
                    ),
                ],
              ),
            ),
            SizedBox(height: 50.h),
          ],
        ),
      ),
    );
  }
}

class _FabricItem extends StatelessWidget {
  final Fabric item;
  final bool isOwned;
  final bool isPreowned;
  final VoidCallback onTap;
  final bool isTablet;

  const _FabricItem(
      {required this.item,
      required this.isOwned,
      required this.isPreowned,
      required this.onTap,
      required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: isTablet ? 157.h : 73.h,
      width: isTablet ? 137.w : 73.w,
      child: Stack(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              height: isTablet ? 157.h : 73.h,
              width: isTablet ? 137.w : 73.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2.4.r),
                border: Border.all(
                  width: 1.w,
                  color: const Color(0xffe7e7e6),
                ),
              ),
              child: Stack(
                alignment: Alignment.topLeft,
                children: [
                  ReusableImage(
                    imageUrl: item.fabImage,
                    height: isTablet ? 157.h : 73.h,
                    width: isTablet ? 137.w : 73.w,
                    boxFit: BoxFit.fill,
                    borderRadius: BorderRadius.circular(2.4.r),
                    reusableImageType: ReusableImageType.Network,
                  ),
                  if (!isPreowned)
                    Positioned(
                      top: 2,
                      left: 2,
                      child: SizedBox(
                        width: isTablet ? 20.w : 16.w,
                        height: isTablet ? 20.w : 16.w,
                        child: Transform.scale(
                          scale: isTablet ? 1.3 : 0.9,
                          child: Checkbox(
                            value: isOwned,
                            side: BorderSide(
                              width: 2.w,
                              color: const Color(0xffd3d3d3),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(2.r),
                            ),
                            activeColor: AppColor.pinkButton,
                            onChanged: (_) => onTap(),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (isPreowned)
            Transform.scale(
              scale: 0.7,
              child: Banner(
                color: Color.fromARGB(255, 152, 12, 2),
                message: "Owned",
                location: BannerLocation.topStart,
                textStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColor.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FabricSetupState {
  final bool selectedAll;
  final List<Fabric> fabrics;
  final List<Fabric> preaddedFabrics;
  final List<String> categories;

  _FabricSetupState({
    required this.selectedAll,
    required this.fabrics,
    required this.preaddedFabrics,
    required this.categories,
  });

  _FabricSetupState copyWith({
    bool? selectedAll,
    List<Fabric>? fabrics,
    List<Fabric>? preaddedFabrics,
    List<String>? categories,
  }) {
    return _FabricSetupState(
      selectedAll: selectedAll ?? this.selectedAll,
      fabrics: fabrics ?? this.fabrics,
      preaddedFabrics: preaddedFabrics ?? this.preaddedFabrics,
      categories: categories ?? this.categories,
    );
  }
}
