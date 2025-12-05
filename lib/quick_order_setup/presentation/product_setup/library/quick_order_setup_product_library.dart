import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ProductLibraryCategoryPage extends HookWidget {
  ProductLibraryCategoryPage({Key? key});

  @override
  Widget build(BuildContext context) {
    var _category = useState<String>('');
    var _product = useState<QuickOrderSetupGetProductResponse>(QuickOrderSetupGetProductResponse());
    var _tempProduct = useState<QuickOrderSetupGetProductResponse>(QuickOrderSetupGetProductResponse());
    final tablet = useListenable(isTablet);
    void _updateProductData(List<Datum> newData) {
      _product.value.data = List.from(newData);
      _product.notifyListeners();
    }

    bool isOwned(String name) {
      if (context.read<GlobalDataCubit>().loginModel != null &&
          context.read<GlobalDataCubit>().loginModel!.user != null)
        return context.read<GlobalDataCubit>().loginModel!.user!.makingProductList.any((e) => e == name);
      return false;
    }

    useEffect(() {
      Future.microtask(() {
        BlocProvider.of<QuickOrderSetupBloc>(context).add(
          QuickOrderSetupAllLibraryProductEvent(),
        );
      });
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Add Product From Library",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 16.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(),
        actions: [
          GestureDetector(
            onTap: () {
              context.pop();
              context.pop();
              context.pop();
              BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
            },
            child: Container(
              width: tablet.value ? 20.w : 18.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 16.w,
          ),
          GestureDetector(
            onTap: () {
              // Back To Setting
              context.pop();
              context.pop();
              context.pop();
            },
            child: Container(
              width: tablet.value ? 20.w : 18.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
        child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
          listener: (context, state) {
            if (state is QuickOrderSetupLibraryProductState && state.library.data != null) {
              _product.value = state.library;
              _product.notifyListeners();
              _tempProduct.value.data = List.from(state.library.data ?? []);
              _tempProduct.notifyListeners();
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Container(
                width: double.maxFinite,
                color: Color(0xffFAFAFA),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableSearchBox(
                      searchHint: "Search Product",
                      onSearchQuery: (value) {
                        if (value.isEmpty) {
                          _updateProductData(_tempProduct.value.data ?? []);
                        } else {
                          List<Datum> filteredData = List.from(_tempProduct.value.data!
                              .where((product) =>
                                  product.gender?.categories?.isNotEmpty == true &&
                                  product.gender!.categories![0].name
                                          ?.toLowerCase()
                                          .trim()
                                          .contains(value.toLowerCase().trim()) ==
                                      true)
                              .toList());
                          _updateProductData(filteredData);
                        }
                      },
                      onSearchTap: (query) {
                        if (query.isEmpty) {
                          _updateProductData(_tempProduct.value.data ?? []);
                        } else {
                          List<Datum> filteredData = List.from(_tempProduct.value.data!
                              .where((product) =>
                                  product.gender?.categories?.isNotEmpty == true &&
                                  product.gender!.categories![0].name
                                          ?.toLowerCase()
                                          .trim()
                                          .contains(query.toLowerCase().trim()) ==
                                      true)
                              .toList());
                          _updateProductData(filteredData);
                        }
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    state is QuickOrderSetupProductLoadingState
                        ? ProductCategorySkelton()
                        : Container(
                            width: double.maxFinite,
                            padding: EdgeInsets.all(24.w),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(22.w),
                              border: Border.all(
                                width: 1.w,
                                color: Color(0xffe0e0e0),
                              ),
                            ),
                            child: _product.value.data != null && _product.value.data!.isNotEmpty
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "Products",
                                        fontSize: tablet.value ? 20.sp : 18.sp,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Wrap(
                                        spacing: 5.w,
                                        runSpacing: 5.h,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: _product.value.data!
                                            .where((item) =>
                                                item.gender?.categories?.isNotEmpty == true &&
                                                (item.gender!.categories![0].name?.isNotEmpty == true))
                                            .map((item) {
                                          final categoryName = item.gender!.categories![0].name ?? '';
                                          final genderName = item.gender?.name ?? '';
                                          final nameLength = categoryName.length;
                                          final baseWidth = nameLength > 12
                                              ? (nameLength * 10.8)
                                              : (nameLength * 10.5);

                                          return InkWell(
                                            onTap: () {
                                              _category.value = categoryName;
                                              _category.notifyListeners();
                                              context.push(
                                                  "${AppRouteName.quickOrderSetupLibraryProductAdd}/${genderName}/${_category.value}");
                                            },
                                            child: Container(
                                              width: (baseWidth + 10).w,
                                              height: tablet.value ? 46.h : 41.h,
                                              margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 0.w),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(15.r),
                                                  color: (_category.value == categoryName || isOwned(categoryName))
                                                      ? AppColor.pinkButton
                                                      : Colors.white,
                                                  border: Border.all(
                                                    width: 1.w,
                                                    color: Colors.black.withAlpha(50),
                                                  )),
                                              child: ReusableText(
                                                text: categoryName,
                                                fontSize: tablet.value ? 16.sp : 14.sp,
                                                color: (_category.value == categoryName || isOwned(categoryName))
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: (_category.value == categoryName || isOwned(categoryName))
                                                    ? FontWeight.w500
                                                    : FontWeight.w400,
                                                fontFamily: AppFont.poppins,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  )
                                : Center(
                                    child: ReusableText(
                                      text: 'No Library Product Found',
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                          )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class styleitem {
  final String name;
  final String image;

  styleitem({required this.name, required this.image});
}

class SelectSubStyle {
  final BuildContext context;
  final String styleName;
  final List<styleitem> subStyleList;
  final Function(String style) onChange;

  SelectSubStyle({
    required this.context,
    required this.styleName,
    required this.subStyleList,
    required this.onChange,
  });

  void show() {
    showModalBottomSheet(
      context: context,
      elevation: 8,
      isDismissible: true,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20.w), topRight: Radius.circular(20.w))),
      builder: (context) {
        return Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableText(
                text: styleName,
                fontSize: 18.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(
                height: 20.h,
              ),
              ListView.separated(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      onChange(subStyleList[index].name);
                    },
                    tileColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        15.w,
                      ),
                    ),
                    leading: ReusableImage(
                      width: 34.w,
                      height: 34.h,
                      reusableImageType: ReusableImageType.Assets,
                      assetsImageName: subStyleList[index].image,
                    ),
                    title: ReusableText(
                      text: subStyleList[index].name,
                      fontSize: 16.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward,
                      color: AppColor.pinkButton,
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
                itemCount: subStyleList.length,
              ),
            ],
          ),
        );
      },
    );
  }
}
