// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

part of '../presentation/shop_product.dart';

class ShopRoleWidget extends HookWidget {
  final ShopProductState shopProductState;
  final ValueNotifier<num> finalLength;
  final ValueNotifier<num> totalSumOfRolePrice;
  final ValueNotifier<ProductRoleModel> rolCombo;
  final ValueNotifier<int> currentIndex;
  final ValueNotifier<ShopProductModel> product;
  final ValueNotifier<String> fab;
  final String storeNumber;
  ShopRoleWidget({
    super.key,
    required this.shopProductState,
    required this.finalLength,
    required this.totalSumOfRolePrice,
    required this.rolCombo,
    required this.currentIndex,
    required this.product,
    required this.storeNumber,
    required this.fab,
  });

  @override
  Widget build(BuildContext context) {
    var totalSumOfRoleMtr = useState<num>(0);
    final tablet = useListenable(isTablet);
    return shopProductState is ShopProductRoleLoadingState
        ? Center(
            child: ReusableCircularProgress.loadMoreIndicator(),
          )
        : (finalLength.value == 0)
            ? ReusableText(
                text: "Enter Role Length to get roles",
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  (rolCombo.value.data != null && (rolCombo.value.data!.combinedRollList?.length ?? 0) > 0)
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: "Clear Stock Offer",
                              color: Color(0xff000000),
                              fontFamily: AppFont.poppins,
                              fontSize: tablet.value ? 18.sp : 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            SizedBox(
                              width: double.maxFinite,
                              child: ListView.separated(
                                separatorBuilder: (context, index) => SizedBox(
                                  height: 20.h,
                                ),
                                physics: ClampingScrollPhysics(),
                                itemCount: rolCombo.value.data!.combinedRollList?.length ?? 0,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  return ClearStockRollCard(
                                    onTap: () {
                                      if (currentIndex.value != index) {
                                        totalSumOfRoleMtr.value = double.parse(
                                            rolCombo.value.data!.combinedRollList![index].totalInMeters ?? '0');
                                        totalSumOfRolePrice.value = double.parse(
                                            rolCombo.value.data!.combinedRollList![index].priceAfterDiscount ?? '0');
                                        totalSumOfRolePrice.notifyListeners();
                                        totalSumOfRoleMtr.notifyListeners();

                                        currentIndex.value = index;
                                        currentIndex.notifyListeners();
                                      } else {
                                        totalSumOfRolePrice.value = 0;
                                        totalSumOfRoleMtr.value = 0;
                                        totalSumOfRolePrice.notifyListeners();
                                        totalSumOfRoleMtr.notifyListeners();
                                        currentIndex.value = -1;
                                        currentIndex.notifyListeners();
                                      }
                                    },
                                    isSelected: currentIndex.value == index,
                                    combinations: rolCombo.value.data!.combinedRollList![index],
                                    finalLength: finalLength.value,
                                    fabImage: product.value.fabImage,
                                    showDiscount: rolCombo.value.data != null &&
                                        (rolCombo.value.data!.combinedRollList![index].selectedRolls?.length ?? 0) > 0,
                                    discount: rolCombo.value.data!.fabricDiscountRate ?? '0',
                                    fabValue: fab.value,
                                    permeterPrice: rolCombo.value.data!.perMeterPrice ?? '0',
                                    discountedPrice: (double.parse(rolCombo.value.data!.perMeterPrice ?? '0') -
                                            (double.parse(rolCombo.value.data!.perMeterPrice ?? '0') *
                                                double.parse(rolCombo.value.data!.fabricDiscountRate ?? '0') /
                                                100))
                                        .toStringAsFixed(2),
                                  );
                                },
                              ),
                            ),
                          ],
                        )
                      : SizedBox.shrink(),

                  /// Normal Stock
                  ///
                  SizedBox(
                    height:
                        (rolCombo.value.data != null && (rolCombo.value.data?.combinedRollList?.isNotEmpty ?? false))
                            ? 40.h
                            : 0,
                  ),
                  (rolCombo.value.data != null && (rolCombo.value.data!.singleRoll != null))
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: "Normal Stock",
                              color: Color(0xff000000),
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w700,
                              fontSize: tablet.value ? 18.sp : 16.sp,
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            RollStockCard(
                              onTap: () {
                                if (currentIndex.value != -11) {
                                  totalSumOfRoleMtr.value = finalLength.value;
                                  currentIndex.value = -11;
                                  currentIndex.notifyListeners();
                                  totalSumOfRolePrice.value =
                                      double.parse((rolCombo.value.data!.singleRoll?.perMeterPrice ?? '0')) *
                                          finalLength.value;
                                  totalSumOfRolePrice.notifyListeners();
                                } else {
                                  totalSumOfRolePrice.value = 0;
                                  totalSumOfRoleMtr.value = 0;
                                  totalSumOfRolePrice.notifyListeners();
                                  totalSumOfRoleMtr.notifyListeners();
                                  currentIndex.value = -1;
                                  currentIndex.notifyListeners();
                                }
                              },
                              isSelected: currentIndex.value == -11,
                              image: product.value.fabImage,
                              length: '${finalLength.value} ${fab.value}',
                              price: (double.parse((rolCombo.value.data!.singleRoll!.perMeterPrice ?? '0')) *
                                      finalLength.value)
                                  .toStringAsFixed(2),
                            ),
                          ],
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: 40.h,
                  ),
                  (totalSumOfRolePrice.value == 0)
                      ? ReusableText(text: 'Select Role to Continue')
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: "Total (${totalSumOfRoleMtr.value} ${fab.value})",
                                  color: AppColor.greyText,
                                  fontFamily: AppFont.poppins,
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                Row(
                                  children: [
                                    ReusableText(
                                      text: "\u{20B9} ",
                                      color: AppColor.black,
                                      fontFamily: AppFont.poppins,
                                      fontSize: tablet.value ? 20.sp : 18.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    ReusableText(
                                      text: (totalSumOfRolePrice.value.toStringAsFixed(2)),
                                      color: AppColor.black,
                                      fontFamily: AppFont.poppins,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            ReusableButton(
                              isBoxDecoration: true,
                              onPressed: () {
                                BlocProvider.of<ProductCubit>(context).adddd(
                                  cartProduct: CartProduct(
                                      rolls: '${totalSumOfRoleMtr.value} ${fab.value}',
                                      storeNumber: storeNumber,
                                      productName: product.value.fabricName.toString(),
                                      price: totalSumOfRolePrice.value.toString(),
                                      fabricImage: product.value.fabImage!),
                                );
                                context.push(
                                  AppRouteName.shoppingCartRouteName,
                                );
                              },
                              hight: 52.h,
                              width: 161.w,
                              text: "Buy Now",
                            ),
                          ],
                        )
                ],
              );
  }
}
