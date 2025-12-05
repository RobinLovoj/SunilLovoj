import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/fabric/widget/fabric_pdf_export_page.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class FabricSettingPage extends HookWidget {
  const FabricSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final _selectedFabric = useState<Map<String, int>>({});
    final _searchController = useTextEditingController();
    final _gallaryList = useState<List<FabricStoreModel>>([]);
    final _searchLFabricList = useState<List<FabImage>>([]);
    final _categories = useState<List<String>>([]);
    final _form = useListenable(addFabricForm);
    final globalDataCubit = context.read<GlobalDataCubit>();
    final storeNumber = globalDataCubit.storeNumber;
    final tablet = useListenable(isTablet);

    // Load initial data
    useEffect(() {
      if (storeNumber != null) {
        context
            .read<AddFabricBloc>()
            .add(FabricGallaryEvent(storeNumber: storeNumber));
      }
      return () {};
    }, [storeNumber]);

    Future<void> refresh() async {
      if (storeNumber != null) {
        context
            .read<AddFabricBloc>()
            .add(FabricGallaryEvent(storeNumber: storeNumber));
      }
    }

    void loadFormData(String dashNumber) {
      if (storeNumber == null) return;

      context.read<AddFabricBloc>().add(GetFabricDetailsEvent(
            fabDashNumber: dashNumber,
            storenumber: storeNumber,
            callBack: (data) {
              if (data.fabrics != null && data.fabrics!.isNotEmpty) {
                _form.value = AddFabricRequestModal(
                  fabDashNumber: "${data.fabrics![0].fabDashNumber}",
                  fabDescription: data.fabrics![0].fabDescription,
                  fabImage: data.fabrics![0].fabImage,
                  fabName: data.fabrics![0].fabName,
                  fabNumber: "${data.fabrics![0].fabDashNumber}",
                  fabricBrand: data.fabrics![0].fabricBrand?.firstOrNull,
                  fabricCategory: data.fabrics![0].fabricCategory?.firstOrNull,
                  fabricCharacteristics:
                      data.fabrics![0].fabricCharacteristics?.firstOrNull,
                  fabricColor: data.fabrics![0].fabricColor?.firstOrNull,
                  fabricDiscount: data.fabrics![0].fabricDiscount?.toString(),
                  fabricMaterial: data.fabrics![0].fabricMaterial?.firstOrNull,
                  fabricPattern: data.fabrics![0].fabricPattern?.firstOrNull,
                  perMeterPrice: data.fabrics![0].perMeterPrice?.toString(),
                  fabricGsm: data.fabrics![0].fabricGsm?.firstOrNull,
                  fabricSeason: data.fabrics![0].fabricSeason?.firstOrNull,
                  fabricSubCategory:
                      data.fabrics![0].fabricSubCategory?.firstOrNull,
                  fabricSupplierContact: data.fabrics![0].fabricSupplierContact,
                  fabricType: data.fabrics![0].fabricType?.firstOrNull,
                  mobileNumber: data.fabrics![0].fabricSupplierContact,
                  rollDiscount: data.fabrics![0].fabricDiscount?.toString(),
                  glossy: data.fabrics![0].glossy,
                  tilex: data.fabrics![0].tilex?.toString(),
                  tiley: data.fabrics![0].tiley?.toString(),
                  rotation: data.fabrics![0].rotation?.toString(),
                  rollInfo: data.fabrics![0].rollInfo
                      ?.map((e) => RollInfo.fromJson(e.toJson()))
                      .toList(),
                  isCopy: true,
                  id: data.fabrics![0].id,
                );

                context.push(
                    "${AppRouteName.addFabricPageRouteName}?id=${data.fabrics![0].id}");
              }
            },
          ));
    }

    void handleSearch(String query) {
      if (query.isEmpty) {
        _searchLFabricList.value = [];
        return;
      }

      if (storeNumber == null) return;

      context.read<AddFabricBloc>().add(
            GetFabricDetailsEvent(
              callBack: (data) {
                _searchLFabricList.value = data.fabrics
                        ?.map((e) => FabImage.fromJson(e.toJson()))
                        .toList() ??
                    [];
              },
              fabDashNumber: query,
              storenumber: storeNumber,
            ),
          );
    }

    Widget _buildCategorySection(
        String category, List<FabImage> items, bool isTablet) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ReusableText(
                text: category,
                fontSize: isTablet ? 22.sp : 20.sp,
                fontFamily: AppFont.poppins,
                color: AppColor.black,
                fontWeight: FontWeight.w500,
              ),
              ReusableText(
                text: '"${items.length}"',
                fontSize: isTablet ? 18.sp : 16.sp,
                fontFamily: AppFont.poppins,
                color: AppColor.pinkButton,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isTablet ? 3 : 2,
              crossAxisSpacing: 2,
              mainAxisSpacing: 0,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return _FabricItem(
                isTable: tablet.value,
                item: item,
                isSelected: _selectedFabric.value[category] == index,
                onTap: () {
                  _selectedFabric.value = {category: index};
                },
                onEdit: () => loadFormData(item.fabDashNumber ?? ''),
                onDetails: () {
                  context
                      .push(
                    "${AppRouteName.showFabricDetailsPageRouteName}?dashNumber=${item.fabDashNumber}&storeNumber=$storeNumber",
                  )
                      .then((_) {
                    if (_searchController.text.isNotEmpty) {
                      _searchLFabricList.value.remove(item);
                    } else {
                      _gallaryList.value[0].fabImages?.remove(item);
                    }
                    _selectedFabric.value = {};
                  });
                },
              );
            },
          ),
        ],
      );
    }

    Widget _buildGalleryContent(bool isTablet) {
      if (_searchController.text.isNotEmpty) {
        if (_searchLFabricList.value.isEmpty) {
          return const SizedBox();
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _categories.value.length,
          separatorBuilder: (_, __) => SizedBox(height: 20.h),
          itemBuilder: (context, index) {
            final categoryItems = _searchLFabricList.value
                .where((e) =>
                    e.fabricCategory?.contains(_categories.value[index]) ??
                    false)
                .toList();

            return categoryItems.isNotEmpty
                ? _buildCategorySection(
                    _categories.value[index], categoryItems, isTablet)
                : const SizedBox();
          },
        );
      } else if (_gallaryList.value.isNotEmpty &&
          (_gallaryList.value[0].fabImages?.isNotEmpty ?? false)) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _categories.value.length,
          separatorBuilder: (_, __) => SizedBox(height: 20.h),
          itemBuilder: (context, index) {
            final categoryItems = _gallaryList.value[0].fabImages!
                .where((e) =>
                    e.fabricCategory?.contains(_categories.value[index]) ??
                    false)
                .toList();

            return categoryItems.isNotEmpty
                ? _buildCategorySection(
                    _categories.value[index], categoryItems, isTablet)
                : const SizedBox();
          },
        );
      } else {
        return const ReusableEmptyBox(
          productname: '',
          productTitle: 'Add Some Fabric',
        );
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Fabric Setting",
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontFamily: AppFont.roboto,
          fontWeight: FontWeight.w400,
          color: const Color(0xff000000),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: BlocConsumer<AddFabricBloc, GetFabricState>(
          listener: (context, state) {
            if (state is FabricGallaryState &&
                state.gallary.stores != null &&
                state.gallary.stores!.isNotEmpty) {
              final stores = state.gallary.stores!;
              stores[0].fabImages?.sort((a, b) =>
                  (b.createdAt ?? DateTime.now())
                      .compareTo(a.createdAt ?? DateTime.now()));

              _gallaryList.value = stores;

              // Update categories
              final newCategories = <String>{};
              for (final item in stores[0].fabImages ?? []) {
                if (item.fabricCategory?.isNotEmpty ?? false) {
                  newCategories.add(item.fabricCategory![0]);
                }
              }
              _categories.value = newCategories.toList();
            }
          },
          builder: (context, state) {
            return LiquidPullToRefresh(
              color: AppColor.pinkButton,
              onRefresh: refresh,
              child: SingleChildScrollView(
                child: Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 30.h),
                      ReusableButton(
                        width: tablet.value ? 310.w : 295.w,
                        hight: tablet.value ? 60.h : 56.h,
                        isBoxDecoration: true,
                        boxShadowColor: AppColor.pinkButton.withAlpha(30),
                        onPressed: () =>
                            context.push(AppRouteName.loadFabricPage),
                        text: "Add Your Own Fabric",
                        style: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontSize: tablet.value ? 18.sp : 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      ReusableSearchBox(
                        textController: _searchController,
                        searchHint: "Search Fabric",
                        onSearchTap: handleSearch,
                        onSearchQuery: handleSearch,
                        searchBoxHeight: 60.h,
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: _searchController.text.isEmpty
                                ? "Fabric Gallery"
                                : "Search Results",
                            fontSize: tablet.value ? 20.sp : 18.sp,
                            fontFamily: AppFont.roboto,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff000000),
                          ),
                          if (_searchController.text.isEmpty &&
                              _gallaryList.value.isNotEmpty)
                            ShrinkButton(
                              child: Container(
                                width: tablet.value ? 142.w : 120.w,
                                height: tablet.value ? 41.h : 37.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColor.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    width: 1.w,
                                    color: AppColor.pinkButton,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ReusableText(
                                      text: "Export PDF",
                                      fontSize: tablet.value ? 14.sp : 12.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(width: 10.w),
                                    Icon(
                                      AntDesign.export,
                                      size: tablet.value ? 20.sp : 18.sp,
                                      color: AppColor.pinkButton,
                                    ),
                                  ],
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const FabricPDFExportPage(),
                                  ),
                                );
                              },
                            )
                          else if (_searchController.text.isNotEmpty)
                            ReusableText(
                              text: '"${_searchLFabricList.value.length}"',
                              fontSize: tablet.value ? 24.sp : 18.sp,
                              fontFamily: AppFont.roboto,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff000000),
                            ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      if (state is GetFabricLoading)
                        Center(
                            child: ReusableCircularProgress
                                .circularProgressIndicator())
                      else
                        _buildGalleryContent(tablet.value),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FabricItem extends StatelessWidget {
  final FabImage item;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDetails;
  final bool isTable;

  const _FabricItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.onEdit,
    required this.onDetails,
    required this.isTable,
  });

  @override
  Widget build(BuildContext context) {
    final isNew =
        (DateTime.now().difference(item.createdAt ?? DateTime.now()).inDays) <=
            2;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        child: Stack(
          children: [
            if (isNew)
              Banner(
                color: const Color.fromARGB(255, 152, 12, 2),
                message: "New",
                location: BannerLocation.topStart,
                textStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.white,
                ),
                child: _FabricImage(item: item),
              )
            else
              _FabricImage(item: item),
            if (isSelected)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.w),
                  color: const Color(0xffF603CF).withValues(alpha: 0.80),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ReusableButton(
                        buttonBackgroundColor: Colors.transparent,
                        borderSideColor: const Color(0xffffffff),
                        borderRadius: 6.w,
                        hight: isTable ? 34.h : 22.37.h,
                        isBoxDecoration: false,
                        fontSize: isTable ? 14.sp : 12.sp,
                        onPressed: onEdit,
                        text: "EDIT FABRIC",
                        style: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      ReusableButton(
                        buttonBackgroundColor: Colors.transparent,
                        borderSideColor: const Color(0xffffffff),
                        borderRadius: 6.w,
                        hight: isTable ? 34.h : 22.37.h,
                        isBoxDecoration: false,
                        fontSize: isTable ? 14.sp : 12.sp,
                        onPressed: onDetails,
                        text: "FABRIC Details",
                        style: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FabricImage extends StatelessWidget {
  final FabImage item;

  const _FabricImage({required this.item});

  @override
  Widget build(BuildContext context) {
    return ReusableImage(
      width: 180.w,
      height: 180.w,
      reusableImageType: ReusableImageType.Network,
      imageUrl: item.fabImage ?? '',
      borderRadius: BorderRadius.circular(12.w),
      boxFit: BoxFit.cover,
    );
  }
}
