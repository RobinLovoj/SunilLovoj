import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/measurment/add_measurement_request.dart';
import 'package:lovoj/quick_order_setup/model/measurment/measurment_list.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_request.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/quick_order_setup/widget/product_sub_style_item.dart';
import 'package:lovoj/quick_order_setup/widget/style_add_dailoge.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class OnBoardingProductMaking extends HookWidget with ValidationMixin {
  const OnBoardingProductMaking({super.key});

  @override
  Widget build(BuildContext context) {
    final _savedProductsList = useState<List<String>>([]);
    final _bloc = context.read<QuickOrderSetupBloc>();
    final globalDataCubit = context.read<GlobalDataCubit>();
    final profileBloc = context.read<ProfileBloc>();
    final tablet = useListenable(isTablet);
    void getProductList() {
      _bloc.add(QuickOrderSetupGetProductEvent(
        showMessage: false,
        storeId: globalDataCubit.loginModel!.user!.storeId!,
      ));
    }

    void getStoreDetailsEvent() {
      profileBloc.add(StoreDetailsEvent(context: context));
    }

    useEffect(() {
      getProductList();
      return () {};
    }, []);

    void showAddProductSheet(String category) {
      showModalBottomSheet(
        context: context,
        isDismissible: false,
        isScrollControlled: true,
        barrierColor: AppColor.black.withValues(alpha: 0.6),
        enableDrag: false,
        showDragHandle: false,
        useRootNavigator: true,
        useSafeArea: true,
        builder: (context) => _ProductSetupSheet(
          category: category,
          onSuccess: () {
            _savedProductsList.value = [..._savedProductsList.value, category];
            getProductList();
            getStoreDetailsEvent();
          },
        ),
      );
    }

    return BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
      listener: (context, state) {
        if (state is QuickOrderSetupGetProductState &&
            state.products.data != null) {
          _savedProductsList.value = <String>[
            for (final Datum e in state.products.data ?? [])
              e.gender?.categories?.firstOrNull?.name ?? ''
          ].where((name) => name.isNotEmpty).toList();
          getStoreDetailsEvent();
        }
      },
      builder: (context, state) {
        final makingProducts =
            globalDataCubit.loginModel?.user?.makingProductList ?? [];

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
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xffe8e6ea)),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 24.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor:
                                  AppColor.pinkButton.withValues(alpha: 0.2),
                              radius: 40.r,
                              child: Center(
                                child: ReusableImage(
                                  assetsImageName: PngImages.tshirt_paint,
                                  reusableImageType: ReusableImageType.Assets,
                                  width: 40.w,
                                  height: 40.w,
                                ),
                              ),
                            ),
                            SizedBox(width: 20.w),
                            ReusableText(
                              text: "Add Product Styles",
                              fontFamily: AppFont.poppins,
                              fontSize: 20.sp,
                              maxLines: 4,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 40.h),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        separatorBuilder: (_, __) => SizedBox(height: 20.h),
                        itemCount: makingProducts.length,
                        itemBuilder: (context, index) {
                          final item = makingProducts[index];
                          return Stack(
                            alignment: Alignment.topRight,
                            children: [
                              ShrinkButton(
                                onPressed: () => showAddProductSheet(item),
                                child: Container(
                                  padding: EdgeInsets.all(24.w),
                                  decoration: BoxDecoration(
                                    color: AppColor.white,
                                    borderRadius: BorderRadius.circular(15.r),
                                    border: Border.all(
                                      width: 1.w,
                                      color: const Color(0xffb8b8b8)
                                          .withValues(alpha: 0.31),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        offset: const Offset(0, 4),
                                        blurRadius: 60.r,
                                        color: AppColor.black
                                            .withValues(alpha: 0.08),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ReusableText(
                                          text: item,
                                          fontSize:
                                              tablet.value ? 18.sp : 16.sp),
                                      Icon(
                                        AntDesign.arrowright,
                                        color: AppColor.pinkButton,
                                        size: tablet.value ? 24.sp : 22.sp,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (_savedProductsList.value.contains(item))
                                const Icon(AntDesign.checkcircleo,
                                    color: Colors.green),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProductSetupSheet extends HookWidget with ValidationMixin {
  final String category;
  final VoidCallback onSuccess;

  const _ProductSetupSheet({
    required this.category,
    required this.onSuccess,
  });

  @override
  Widget build(BuildContext context) {
    final _image = useState<String>('');
    final _gender = useState<String>('');
    final _productName = useTextEditingController();
    final _ownedStyles = useState<List<ProductSubcategory>>([]);
    final _product = useState<QuickOrderSetupGetProductResponse>(
      QuickOrderSetupGetProductResponse(),
    );
    final _formKey = useFormKey();
    final _measurementList = useState<List<MeasurementList>>([]);
    final _savingProduct = useState<bool>(false);
    final _bloc = context.read<QuickOrderSetupBloc>();
    final tablet = useListenable(isTablet);

    useEffect(() {
      _bloc.add(QuickOrderSetupStylesEvent(gender: '', category: category));
      return () {
        _productName.dispose();
      };
    }, [category]);

    void _handleStylesState(QuickOrderSetupState state) {
      if (state is QuickOrderSetupStylesState && state.styles.data != null) {
        _product.value = state.styles;
        _gender.value = state.styles.data?.firstOrNull?.gender?.name ?? '';
        _productName.text = state.styles.data?.firstOrNull?.gender?.categories
                ?.firstOrNull?.name ??
            '';
        _image.value = state.styles.data?.firstOrNull?.productImage ?? '';

        _bloc.add(QuickOrderSetupMeasurementListEvent(
          category: category,
          gender: _gender.value,
        ));

        if (_ownedStyles.value.isEmpty && _product.value.data != null) {
          final categories =
              _product.value.data?.firstOrNull?.gender?.categories;
          if (categories != null && categories.isNotEmpty) {
            final subcategories = categories.first.subcategories ?? [];
            _ownedStyles.value = subcategories
                .map((e) => ProductSubcategory.fromJson(e.toJson()))
                .toList();

            for (final item in _ownedStyles.value) {
              if (item.styles != null &&
                  item.styles!.isNotEmpty &&
                  item.styles!.every((e) => e.flag == false)) {
                final index =
                    _ownedStyles.value.indexWhere((e) => e.name == item.name);
                if (index != -1) {
                  _ownedStyles.value[index].styles![0].flag = true;
                }
              }
            }
          }
        }
      }
    }

    void _handleMeasurementState(QuickOrderSetupState state) {
      if (state is QuickOrderSetupMeasurementState &&
          state.list.data != null &&
          state.list.data!.isNotEmpty) {
        _measurementList.value = state.list.data![0].measurements ?? [];
      }
    }

    void _confirmDefaultStyle(int index, int styleIndex, int existingIndex) {
      if (existingIndex != -1 &&
          _ownedStyles.value[existingIndex].styles != null) {
        for (final oI in _ownedStyles.value[existingIndex].styles!) {
          oI.flag = false;
        }
      }

      for (final pI in _product.value.data![0].gender!.categories![0]
          .subcategories![index].styles!) {
        pI.flag = false;
      }

      _product.value.data![0].gender!.categories![0].subcategories![index]
          .styles![styleIndex].flag = true;

      if (existingIndex != -1 &&
          _ownedStyles.value[existingIndex].styles != null) {
        final oI = _ownedStyles.value[existingIndex].styles!.indexWhere(
            (element) =>
                _product.value.data![0].gender!.categories![0]
                    .subcategories![index].styles![styleIndex].catStyleName!
                    .toLowerCase() ==
                element.catStyleName!.toLowerCase());
        if (oI != -1) {
          _ownedStyles.value[existingIndex].styles![oI].flag = true;
        }
      }

      _product.notifyListeners();
      _ownedStyles.notifyListeners();
      Navigator.pop(context);
    }

    void _addNewStyle(int index) {
      ReusableStyleAdd(
        context: context,
        styleLength: _product.value.data![0].gender!.categories![0]
            .subcategories![index].styles!.length,
        isSubStyle: true,
        onSave: (form) {
          _product.value.data![0].gender!.categories![0].subcategories![index]
              .styles!
              .add(ProductStyle(
            catStyleName: form.name,
            catStyleNumber: form.subCatNumber,
            styleImage: form.subCatImage,
            flag: false,
            id: 'new',
          ));
          _product.notifyListeners();
        },
        hinttext: 'Sub Style name',
        imageitle: 'Add New Sub Style',
        lable: 'Sub Style Name',
      ).show();
    }

    void _deleteStyle(int index, int styleIndex, int existingIndex) {
      if (existingIndex != -1) {
        final chosenStyle = _ownedStyles.value[existingIndex].styles!
            .indexWhere((element) =>
                element.catStyleName!.toLowerCase() ==
                _product.value.data![0].gender!.categories![0]
                    .subcategories![index].styles![styleIndex].catStyleName!
                    .toLowerCase());
        if (chosenStyle != -1) {
          _ownedStyles.value[existingIndex].styles!.removeAt(chosenStyle);
        }
      }
      _product
          .value.data![0].gender!.categories![0].subcategories![index].styles!
          .removeAt(styleIndex);
      _product.notifyListeners();
      _ownedStyles.notifyListeners();
    }

    QuickOrderSetupProductRequest _createProductRequest() {
      return QuickOrderSetupProductRequest(
        isOwn: false,
        name: _product.value.data![0].name,
        productNumber: _product.value.data![0].productNumber,
        productImage: _product.value.data![0].productImage,
        gender: Gender(
          name: _product.value.data![0].gender!.name,
          categories: [
            Category(
              name: _product.value.data![0].gender!.categories![0].name,
              subcategories: _ownedStyles.value
                  .map((e) => Subcategory(
                        name: e.name,
                        styles: e.styles
                            ?.map((s) => Style(
                                  catStyleName: s.catStyleName,
                                  catStyleNumber: s.catStyleNumber,
                                  flag: s.flag ?? false,
                                  styleImage: s.styleImage,
                                ))
                            .toList(),
                        subCatImage: e.subCatImage,
                        subCatNumber: e.subCatNumber,
                      ))
                  .toList(),
            )
          ],
        ),
      );
    }

    QuickOrderSetupAddMeasurement _createMeasurementRequest() {
      return QuickOrderSetupAddMeasurement(
        ownFlag: false,
        categoriename: category,
        gender: _gender.value,
        measurements: _measurementList.value
            .map((e) => Measurement.fromJson(e.toJson()))
            .toList(),
        name: _product.value.data![0].name,
      );
    }

    void _saveProduct() async {
      if (_ownedStyles.value.isEmpty ||
          _product.value.data == null ||
          _product.value.data!.isEmpty) {
        ReusableSnackbar(
          message: "Please Select Styles and Sub Styles to product",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      final client = sl<DioClient>();
      _savingProduct.value = true;

      try {
        // Save product
        await client.post(
          ApiUrls.quickOrderSetupProductadd,
          bodyData: json.encode(_createProductRequest()),
        );

        // Save measurements
        await client.post(
          ApiUrls.quickOrderSetupAddmeasurment,
          bodyData: json.encode(_createMeasurementRequest()),
        );

        // Update store status
        await client.put(
          "${ApiUrls.storeProfile}${context.read<GlobalDataCubit>().loginModel!.user!.storeId}",
          data: FormData.fromMap(
              {'productStatus': true, 'measurmentStatus': true}),
        );

        onSuccess();
        if (context.mounted) {
          context.pop();
          ReusableSnackbar(
            message: "$category Setup Completed",
            isDefault: false,
            snackBarDuration: const Duration(seconds: 2),
            margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 32.h),
          ).showSnackMessage();
        }
      } catch (e) {
        debugPrint("Error saving product: $e");
      } finally {
        _savingProduct.value = false;
      }
    }

    void _updateOwnedStyles(
        ProductSubcategory item, List<ProductStyle>? style) {
      final choosenIndex = _ownedStyles.value.indexWhere(
        (e) => e.name?.toLowerCase() == item.name?.toLowerCase(),
      );

      if (choosenIndex == -1) {
        _ownedStyles.value.add(ProductSubcategory(
          name: item.name,
          subCatImage: item.subCatImage,
          subCatNumber: item.subCatNumber,
          styles: style,
        ));
      } else {
        _ownedStyles.value[choosenIndex] = ProductSubcategory(
          styles: style,
          name: item.name,
          subCatImage: item.subCatImage,
          subCatNumber: item.subCatNumber,
        );
      }
      _ownedStyles.notifyListeners();
    }

    void _handleStyleTap(int index, int styleIndex, int existingIndex) {
      ReusableDailog(
        context: context,
        alertTitle: const ReusableText(text: "Set Default"),
        alertContent: const ReusableText(
            text: "Are you sure you want set this Style as Default"),
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        alertActions: [
          ReusableButton(
            width: 120.w,
            hight: 45.h,
            onPressed: () =>
                _confirmDefaultStyle(index, styleIndex, existingIndex),
            text: "Yes",
          ),
          ReusableButton(
            width: 120.w,
            hight: 45.h,
            buttonBackgroundColor: Colors.white,
            borderSideColor: AppColor.pinkButton,
            textColor: AppColor.pinkButton,
            onPressed: () => Navigator.pop(context),
            text: "No",
          )
        ],
      ).alert();
    }

    Widget _buildStyleList() {
      return ListView.separated(
        itemCount: _product
                .value.data![0].gender!.categories![0].subcategories?.length ??
            0,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final item = _product
              .value.data![0].gender!.categories![0].subcategories![index];
          final existingIndex = _ownedStyles.value.indexWhere(
            (e) => e.name?.toLowerCase() == item.name?.toLowerCase(),
          );

          return ProductSubStyleItem(
            item: item,
            existingStyle: existingIndex != -1
                ? _ownedStyles.value[existingIndex].styles
                : [],
            onCheck: (style) => _updateOwnedStyles(item, style),
            onStyleTap: (styleIndex) =>
                _handleStyleTap(index, styleIndex, existingIndex),
            onAddNew: () => _addNewStyle(index),
            onDelete: (styleIndex) =>
                _deleteStyle(index, styleIndex, existingIndex),
          );
        },
      );
    }

    Widget _buildSubmitButton() {
      return Container(
        alignment: Alignment.center,
        child: ReusableButton(
          isBoxDecoration: true,
          elevation: const WidgetStatePropertyAll(0),
          isLoading: _savingProduct.value,
          boxShadowColor: const Color.fromARGB(30, 246, 3, 208),
          onPressed: _saveProduct,
          loadingColorRightDot: AppColor.white,
          loadingColorLeftDot: AppColor.white,
          width: 137.w,
          text: 'Submit',
        ),
      );
    }

    return Scaffold(
      body: Container(
        width: double.maxFinite,
        height: tablet.value ? 960.h : 740.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.7,
                    child: ReusableText(
                      text: "Setup $category",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      maxLines: 2,
                    ),
                  ),
                  ReusableCloseIcon(onTap: () => context.pop()),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
                bloc: _bloc,
                listener: (context, state) {
                  _handleStylesState(state);
                  _handleMeasurementState(state);
                },
                builder: (context, state) {
                  if (state is QuickOrderSetupProductLoadingState) {
                    return Center(
                        child: ReusableCircularProgress
                            .circularProgressIndicator());
                  }

                  if (_product.value.data == null ||
                      _product.value.data!.isEmpty) {
                    return Center(
                      child: ReusableText(
                        text: "No Product Available For This Category",
                        fontSize: 14.sp,
                        fontFamily: AppFont.poppins,
                      ),
                    );
                  }

                  return SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 24.w, vertical: 20.h),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableTextField(
                              isLabelExcluded: true,
                              controller: _productName,
                              validator: (p0) => isEmptyText(text: p0),
                              readOnly: true,
                              excludedLabelText: 'Product Name',
                              excludedLabelStyle: TextStyle(
                                fontSize: tablet.value ? 16.sp : 14.sp,
                              ),
                              isRequired: true,
                              boderRadius: 6.w,
                              hintText: 'Enter Product Name',
                              hintColor: const Color(0xff747474),
                              focusedBorderColor: AppColor.pinkButton,
                              color: Colors.black.withValues(alpha: 0.3),
                            ),
                            SizedBox(height: 20.h),
                            ReusableText(
                              text: "Product Image",
                              fontSize: tablet.value ? 16.sp : 14.sp,
                            ),
                            SizedBox(height: 10.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: tablet.value ? 14.h : 12.h,
                              ),
                              width: double.maxFinite,
                              height: tablet.value ? 266.h : 246.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6.w),
                                border: Border.all(
                                  width: 0.8.w,
                                  color: Colors.black.withValues(alpha: 0.3),
                                ),
                              ),
                              child: _image.value.isEmpty
                                  ? Center(
                                      child: ReusableSvg(
                                        imageName: SvgImages.camera,
                                        width: 72.w,
                                        height: 72.h,
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(6.w),
                                      child: ReusableImage(
                                        imageUrl: _image.value,
                                        reusableImageType:
                                            ReusableImageType.Network,
                                        width: 360.w,
                                        boxFit: BoxFit.contain,
                                        height: 246.h,
                                      ),
                                    ),
                            ),
                            SizedBox(height: 20.h),
                            ReusableText(
                              text: "Style Details",
                              fontSize: tablet.value ? 16.sp : 14.sp,
                            ),
                            SizedBox(height: 20.h),
                            _buildStyleList(),
                            SizedBox(height: 30.h),
                            _buildSubmitButton(),
                            SizedBox(height: 30.h),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
