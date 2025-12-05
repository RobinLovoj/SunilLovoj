import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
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

class MeasurmentCategoryPage extends HookWidget {
  MeasurmentCategoryPage({Key? key});

  @override
  Widget build(BuildContext context) {
    var _category = useState<String>('');
    var _product = useState<QuickOrderSetupGetProductResponse>(QuickOrderSetupGetProductResponse());
    var _tempProduct = useState<QuickOrderSetupGetProductResponse>(QuickOrderSetupGetProductResponse());

    bool isMaking(String name) {
      if (context.read<GlobalDataCubit>().loginModel != null &&
          context.read<GlobalDataCubit>().loginModel!.user != null)
        return context.read<GlobalDataCubit>().loginModel!.user!.makingProductList.any((e) => e == name);
      return false;
    }

    void _updateProductData(List<Datum> newData) {
      _product.value.data = List.from(newData);
      _product.notifyListeners();
    }

    useEffect(() {
      Future.microtask(() {
        BlocProvider.of<QuickOrderSetupBloc>(context).add(
          QuickOrderSetupAllOwnProductEvent(
            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '',
          ),
        );
      });
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Add Measurments",
          textStyle: TextStyle(
            fontSize: 16.sp,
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

              BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
            },
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              // Back To Setting
              context.pop();
              context.pop();
            },
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.none,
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
            if (state is QuickOrderSetupGetProductState && state.products.data != null) {
              _product.value = state.products;
              _product.notifyListeners();
              _tempProduct.value.data = List.from(state.products.data ?? []);
              _tempProduct.notifyListeners();
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Container(
                width: double.maxFinite,
                color: Color(0xffFAFAFA),
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 12.h,
                ),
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
                          List<Datum> filteredData = _product.value.data!
                              .where((product) =>
                                  product.gender?.categories?.isNotEmpty == true &&
                                  product.gender!.categories![0].name
                                          ?.toLowerCase()
                                          .trim()
                                          .contains(value.toLowerCase().trim()) ==
                                      true)
                              .toList();
                          _updateProductData(filteredData);
                        }
                      },
                      onSearchTap: (query) {
                        if (query.isEmpty) {
                          _updateProductData(_tempProduct.value.data ?? []);
                        } else {
                          List<Datum> filteredData = _product.value.data!
                              .where((product) =>
                                  product.gender?.categories?.isNotEmpty == true &&
                                  product.gender!.categories![0].name?.toLowerCase().contains(query.toLowerCase()) ==
                                      true)
                              .toList();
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
                                        fontSize: 18.sp,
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
                                            .where((e) => isMaking(e.gender!.categories!.first.name!))
                                            .map((e) {
                                          var index = _product.value.data!.indexOf(e);
                                          var item = _product.value.data![index];
                                          return InkWell(
                                            onTap: () {
                                              _category.value = item.gender!.categories![0].name ?? '';
                                              _category.notifyListeners();
                                              context.push(
                                                  "${AppRouteName.quickOrderSetupaddMeasurements}/${item.gender!.name}/${_category.value}");
                                            },
                                            child: Container(
                                              width: ((item.gender!.categories![0].name!.length > 12
                                                          ? (item.gender!.categories![0].name!.length * 10.8)
                                                          : (item.gender!.categories![0].name!.length * 10.5)) +
                                                      10)
                                                  .w,
                                              height: 41.h,
                                              margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 0.w),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(15.r),
                                                  color: _category.value == item.gender!.categories![0].name!
                                                      ? AppColor.pinkButton
                                                      : Colors.white,
                                                  border: Border.all(
                                                    width: 1.w,
                                                    color: Colors.black.withAlpha(50),
                                                  )),
                                              child: ReusableText(
                                                text: item.gender!.categories![0].name!,
                                                fontSize: 14.sp,
                                                color: _category.value == item.gender!.categories![0].name!
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: _category.value == item.gender!.categories![0].name!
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
                                      text: 'No Own Product Found',
                                      fontSize: 14.sp,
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
