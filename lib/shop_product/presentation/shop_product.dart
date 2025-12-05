// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, must_be_immutable

import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/app_rating.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_like_button/reusable_likebutton.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/find_fabric/mock_data/product_details_list.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/shop_product/bloc/shop_prodduct_bloc.dart';
import 'package:lovoj/shop_product/bloc/shop_prodduct_event.dart';
import 'package:lovoj/shop_product/model/product_role_model.dart';
import 'package:lovoj/shop_product/model/shop_product_model.dart';
import 'package:lovoj/shop_product/widget/clear_stock_card.dart';
import 'package:lovoj/shop_product/widget/stock_card.dart';
import 'package:lovoj/shopping_cart/cubit/product_cubit.dart';
import 'package:lovoj/shopping_cart/model/cart_product_model.dart';

part '../widget/shop_bottom_Card.dart';
part '../widget/shop_role_widget.dart';

class ShopProductsPage extends HookWidget {
  ShopProductsPage({
    required this.dashNumber,
    this.storeNumber,
    required this.fabricId,
  });
  final String dashNumber;
  final String? storeNumber;
  final String fabricId;

  @override
  Widget build(BuildContext context) {
    var _containerHeight = useState<double>(0.0);
    var totalSumOfRolePrice = useState<num>(0);
    // final _searchController = useTextEditingController();
    var _product = useState<ShopProductModel>(ShopProductModel());
    var _rolCombo = useState<ProductRoleModel>(ProductRoleModel());
    var _finalLength = useState<num>(0);
    // final tablet = useListenable(isTablet);
    Future<void> refresh() async {
      BlocProvider.of<ShopProductBloc>(context).add(
        ShopProductDetailsEvent(
          id: fabricId,
        ),
      );
    }

    useEffect(() {
      Future.microtask(() {
        refresh();
      });

      return () {};
    }, []);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AnimatedOpacity(
              opacity: _containerHeight.value < 10 ? 0.0 : 1.0,
              duration: Duration(milliseconds: 600),
              child: AnimatedContainer(
                height: (_containerHeight.value).h,
                duration: Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                child: ReusableAppBar(
                  leading: ReusablebackButton(
                    onPress: () {
                      totalSumOfRolePrice.value = 0;
                      totalSumOfRolePrice.notifyListeners();
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRouteName.defaultRoute);
                      }
                    },
                  ),
                  title: ReusableText(
                    text: 'Shop Product',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.metrics.pixels.ceil() > -1 && notification.metrics.pixels.ceil() < 55) {
                    _containerHeight.value = notification.metrics.pixels.ceil().toDouble();
                  }

                  return true;
                },
                child: LiquidPullToRefresh(
                  onRefresh: () => refresh(),
                  color: AppColor.pinkButton,
                  child: SingleChildScrollView(
                    child: BlocConsumer<ShopProductBloc, ShopProductState>(
                      listener: (context, state) {
                        if (state is ShopProductdetailsState && state.shopProductModel != null) {
                          _product.value = state.shopProductModel ?? ShopProductModel();
                          _product.notifyListeners();
                        }
                        if (state is ShopProductGetRollComboState && state.productRoleModel != null) {
                          _rolCombo.value = state.productRoleModel ?? ProductRoleModel();
                          _rolCombo.notifyListeners();
                          _finalLength.value = state.finalLength;
                          _finalLength.notifyListeners();
                        }
                      },
                      builder: (context, shopProductState) {
                        if (shopProductState is ShopProductDataNoInternetState) {
                          return SizedBox(
                              width: double.infinity,
                              height: MediaQuery.maybeOf(context)?.size.height,
                              child: Column(
                                children: [
                                  ReusableAppBar(
                                    title: ReusableText(
                                      text: 'Shop Product',
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    leading: ReusablebackButton(),
                                  ),
                                  Padding(
                                      padding: EdgeInsets.only(top: MediaQuery.maybeOf(context)!.size.height * 0.20),
                                      child: ReusableSvg(
                                        imageName: SvgImages.lostConnection,
                                      )),
                                  SizedBox(
                                    height: 10.sp,
                                  ),
                                  ReusableText(text: 'Please Check Your Internet Connection'),
                                  SizedBox(
                                    height: 30.h,
                                  ),
                                  ReusableButton(
                                    onPressed: () {
                                      refresh();
                                    },
                                    isBoxDecoration: true,
                                    text: 'Try Again',
                                  )
                                ],
                              ));
                        }
                        return shopProductState is ShopProductLoadingState
                            ? ShopProductLoadingSekeleton()
                            : Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      displayLargeImage(context, path: _product.value.fabImage ?? '');
                                    },
                                    child: Container(
                                      width: double.maxFinite,
                                      height: (MediaQuery.sizeOf(context).height * 0.45).h,
                                      padding: EdgeInsets.all(24),
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: CachedNetworkImageProvider(
                                            "${_product.value.fabImage}",
                                          ),
                                        ),
                                      ),
                                      child: AnimatedOpacity(
                                        opacity: _containerHeight.value < 10 ? 1.0 : 0.0,
                                        duration: Duration(milliseconds: 600),
                                        child: Column(
                                          children: [
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                ReusablebackButton(
                                                  onPress: () {
                                                    totalSumOfRolePrice.value = 0;
                                                    totalSumOfRolePrice.notifyListeners();
                                                    if (context.canPop()) {
                                                      context.pop();
                                                    } else {
                                                      context.go(AppRouteName.defaultRoute);
                                                    }
                                                  },
                                                ),
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {},
                                                      child: Container(
                                                        width: 35.w,
                                                        height: 35.h,
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: Colors.white,
                                                        ),
                                                        child: Align(
                                                            heightFactor: 500,
                                                            child: ReusableLikeButton(
                                                              showLikeCount: false,
                                                              totalLike: 0,
                                                              isFav: false,
                                                              likeButtonCallBack: (p0) {},
                                                            )),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 10,
                                                    ),
                                                    InkWell(
                                                      onTap: () async {
                                                        AppsFlyerLink().createShareLink(
                                                            '?deffer=SPPR${_product.value.id}&dN=${_product.value.fabDashNumber}&sN=${storeNumber}',
                                                            shareMessage:
                                                                "${_product.value.description ?? AppConstData.defaultDescription}",
                                                            shareSubject:
                                                                "Check Out ${_product.value.fabricName.toString().toTitleCase()} Amazing Fabric that I Found on Lovoj");
                                                      },
                                                      child: ReusableSvg(
                                                        imageName: SvgImages.share,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 31.h,
                                  ),
                                  ShopProductBottomCard(
                                    finalLength: _finalLength,
                                    product: _product,
                                    totalSumOfRolePrice: totalSumOfRolePrice,
                                    rolCombo: _rolCombo,
                                    shopProductState: shopProductState,
                                    storeNumber: storeNumber ?? '',
                                  ),
                                ],
                              );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
