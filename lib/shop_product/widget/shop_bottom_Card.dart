// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

part of '../presentation/shop_product.dart';

class ShopProductBottomCard extends HookWidget {
  final ValueNotifier<ShopProductModel> product;
  final ValueNotifier<num> totalSumOfRolePrice;
  final ValueNotifier<num> finalLength;
  final ValueNotifier<ProductRoleModel> rolCombo;
  final ShopProductState shopProductState;
  final String storeNumber;
  ShopProductBottomCard({
    super.key,
    required this.product,
    required this.shopProductState,
    required this.totalSumOfRolePrice,
    required this.finalLength,
    required this.rolCombo,
    required this.storeNumber,
  });

  @override
  Widget build(BuildContext context) {
    var _isExpanded = useState<bool>(false);
    var currentIndex = useState<int>(-1);
    var _fab = useState<String>('Mtr');
    final _roleController = useTextEditingController();
    final _debouncer = useMemoized<Debounced>(() => Debounced());
    final tablet = useListenable(isTablet);
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReusableText(
                    textAlign: TextAlign.start,
                    text: product.value.fabricName,
                    color: Colors.black,
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  ReusableText(
                    text: "Dash Number- ${product.value.fabDashNumber ?? "??"}",
                    color: Color(0xff666666),
                    fontSize: tablet.value ? 16.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
              // SizedBox(
              //   width: 70.w,
              // ),
              Container(
                width: 124.0.w,
                height: 60.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: ReusableTextField(
                        controller: _roleController,
                        boderRadius: 15.r,
                        onChanged: (p0) {
                          _debouncer.run(() {
                            totalSumOfRolePrice.value = 0;
                            currentIndex.value = -1;
                            if (p0.isNotEmpty) {
                              BlocProvider.of<ShopProductBloc>(context).add(
                                ShopProductGetRollComboEvent(
                                  id: product.value.id ?? '',
                                  target: num.parse(p0),
                                ),
                              );
                            } else {
                              finalLength.value = 0;
                              finalLength.notifyListeners();
                            }
                          });
                        },
                        maxLine: 1,
                        maxLength: 6,
                        validationType: TextFormFieldInputValidationType.Number,
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        suffixIcon: SizedBox(
                            width: 70.w,
                            child: PopOverDropDown(
                              width: 55.w,
                              itemMenuWidth: 60.w,
                              borderDecoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              itemHeight: 47.h,
                              items: <String>['Mtr', 'Yard'].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                              selectedColor: AppColor.pinkButton,
                              selectedTextColor: Colors.white,
                              value: _fab.value,
                              onChange: (value) {
                                _fab.value = value;
                                _fab.notifyListeners();
                              },
                            )),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: 7.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  ReusableRating(
                    starCount: 5,
                    rating: 4,
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  ReusableText(
                    text: "(200 Review)",
                    color: Color(0xff000000),
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                    fontSize: tablet.value ? 12.sp : 11.sp,
                  )
                ],
              ),
              Row(
                children: [
                  SvgPicture.asset(SvgImages.deliverBoxSvg),
                  SizedBox(width: 2.w),
                  ReusableText(
                    text: "1 day delivery across India",
                    color: Color(0xff636363),
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                    fontSize: tablet.value ? 12.sp : 11.sp,
                  ),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              ReusableText(
                textAlign: TextAlign.left,
                text: "Description",
                color: Color(0xff000000),
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w600,
                fontSize: tablet.value ? 18.sp : 16.sp,
              ),
              SizedBox(
                height: 8.h,
              ),
              ReusableText(
                text: product.value.description ?? AppConstData.defaultDescription,
                overflow: TextOverflow.visible,
                maxLines: 5,
                color: Color(0xff8C8C8C),
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
                fontSize: tablet.value ? 16.sp : 14.sp,
              ),
              SizedBox(
                height: 10.h,
              ),
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                    backgroundColor: AppColor.white,
                    tilePadding: EdgeInsets.only(
                      top: 0.h,
                      bottom: 0,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ReusableText(
                          text: _isExpanded.value ? 'Show Less' : 'Show More',
                          color: Color(0xffF603D0),
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w400,
                          fontSize: tablet.value ? 16.sp : 14.sp,
                        ),
                        SizedBox(width: 5),
                        _isExpanded.value
                            ? Icon(Icons.chevron_right, color: Color(0xffF603D0))
                            : Icon(Icons.expand_more_outlined, color: Color(0xffF603D0)),
                      ],
                    ),
                    title: ReusableText(
                      text: 'Product Details',
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                      fontSize: tablet.value ? 18.sp : 16.sp,
                    ),
                    onExpansionChanged: (bool isExpanded) {
                      _isExpanded.value = isExpanded;
                      _isExpanded.notifyListeners();
                    },
                    children: [
                      ListView.separated(
                        shrinkWrap: true,
                        itemCount: productList.length,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => SizedBox(height: 10.h),
                        itemBuilder: (BuildContext context, int index) {
                          return Row(
                            children: [
                              Container(
                                width: 150.w,
                                child: ReusableText(
                                  textAlign: TextAlign.start,
                                  text: productList[index].title,
                                  color: Color(0xff636363),
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w400,
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                ),
                              ),
                              SizedBox(
                                width: 30.w,
                              ),
                              Container(
                                width: 150.w,
                                child: ReusableText(
                                  textAlign: TextAlign.start,
                                  text: index == 0
                                      ? (product.value.fabricCategory?[0] ?? "")
                                      : index == 1
                                          ? (product.value.fabricSubCategory?[0] ?? "")
                                          : index == 2
                                              ? (product.value.fabricMaterial?[0] ?? "")
                                              : index == 3
                                                  ? (product.value.fabricBrand?[0] ?? "")
                                                  : index == 4
                                                      ? (product.value.fabricPattern?[0] ?? "")
                                                      : index == 5
                                                          ? (product.value.fabricType?[0] ?? "")
                                                          : index == 6
                                                              ? ((product.value.fabricCharacteristics?.isNotEmpty ??
                                                                      false)
                                                                  ? (product.value.fabricCharacteristics?[0] ?? "")
                                                                  : "")
                                                              : index == 7
                                                                  ? (product.value.fabricSeason?[0] ?? "")
                                                                  : index == 8
                                                                      ? ''
                                                                      : '',
                                  color: Color(0xff0E0E0E),
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ]),
              ),
              SizedBox(
                height: 20.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: ReusableText(
                  text: "Select from the roll below and get more discount",
                  fontFamily: AppFont.poppins,
                  maxLines: 2,
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  color: Color(0xff0E0E0E),
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              ShopRoleWidget(
                finalLength: finalLength,
                rolCombo: rolCombo,
                shopProductState: shopProductState,
                currentIndex: currentIndex,
                fab: _fab,
                product: product,
                storeNumber: storeNumber,
                totalSumOfRolePrice: totalSumOfRolePrice,
              ),
              SizedBox(
                height: 40.h,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
