import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_product_item_card.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_product_style_widget.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/bill_invoice_sheets.dart';

typedef SearchStyleCallback = Function(String dashNUmber);

class StylistProductBox extends HookWidget with ValidationMixin {
  final VoidCallback? onDelete;
  final VoidCallback? onCopy;
  final Function(Map<String, dynamic>)? onSearchStyle;
  final Function(int styleIndex)? onStyleRemove;
  final SearchStyleCallback? onSearchTap;
  final StylistBloc customBloc;
  final OrderProduct currentItem;
  final Function(bool isSelf) toggleSelf;
  final Function(Map<String, dynamic> value) onFabricValueChanges;

  StylistProductBox({
    Key? key,
    this.onDelete,
    this.onCopy,
    this.onSearchStyle,
    this.onStyleRemove,
    this.onSearchTap,
    required this.customBloc,
    required this.currentItem,
    required this.toggleSelf,
    required this.onFabricValueChanges,
  });

  Debounced _debounce = Debounced(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    var _isStyle = useState<bool>(false);
    var _tilecontroller = useExpansionTileController();
    var _selfquanityController = useTextEditingController();
    var _quanityController = useTextEditingController();
    var _productNameController = useTextEditingController();
    var _productMaterialController = useTextEditingController();
    var _type = useState<String?>('Mtr');
    final _dashNumber = useTextEditingController();
    final _productTextController = useTextEditingController();
    var _searchList = useState<List<OrderProductStyle>>([]);
    var _color = useState<Color>(Color(0xffffab07));

    final animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);

    useEffect(() {
      if (currentItem.isSelf == false) {
        if (currentItem.customerfabricName != null &&
            currentItem.customerfabricName!.isNotEmpty &&
            currentItem.customerfabricName != 'NA') {
          _productNameController.text = currentItem.customerfabricName ?? '';
        }
        if (currentItem.customerfabricMaterial != null &&
            currentItem.customerfabricMaterial!.isNotEmpty &&
            currentItem.customerfabricMaterial != 'NA') {
          _productMaterialController.text = currentItem.customerfabricMaterial ?? '';
        }
        if (currentItem.customerfabricQuantiy != null && currentItem.customerfabricQuantiy!.isNotEmpty) {
          _quanityController.text = currentItem.customerfabricQuantiy ?? '';
        }
        if (currentItem.quanityType != null && currentItem.quanityType!.isNotEmpty) {
          _type.value = currentItem.quanityType;
        }
        if (currentItem.customerfabDashNUmber != null &&
            currentItem.customerfabDashNUmber.toString().replaceAll(" ", "").isNotEmpty) {
          _dashNumber.text = currentItem.customerfabDashNUmber ?? "";
        }
      } else {
        if (currentItem.fabricQuantiy != null && currentItem.fabricQuantiy!.isNotEmpty) {
          _selfquanityController.text = currentItem.fabricQuantiy ?? '';
        }
        if (currentItem.fabDashNUmber != null && currentItem.fabDashNUmber.toString().replaceAll(" ", "").isNotEmpty) {
          _dashNumber.text = currentItem.fabDashNUmber ?? "";
        }
      }

      return () {};
    }, [currentItem.isSelf]);

    return BlocConsumer<StylistBloc, StylistState>(
      bloc: customBloc,
      listener: (context, state) {
        if (state is StylistProductFabricSearchedState && state.fabric == null) {
          debugPrint("Fabric Not Found");
          _dashNumber.text = currentItem.fabDashNUmber ?? "";
        } else {
          _dashNumber.text = currentItem.fabDashNUmber ?? "";
        }

        if (state is StylistOrderVoiceNodeUploadState) {
          onFabricValueChanges({"fabricImage": state.imageUrl});
        }
      },
      builder: (context, state) {
        return Container(
          width: double.maxFinite,
          child: Column(
            children: [
              Container(
                width: double.maxFinite,
                height: 52.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffe8e6ea),
                  ),
                  borderRadius: BorderRadius.circular(15.w),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          if (_tilecontroller.isExpanded &&
                              _searchList.value.isEmpty &&
                              currentItem.orderProductStyles != null &&
                              currentItem.orderProductStyles!.isNotEmpty) {
                            _tilecontroller.collapse();
                            _isStyle.value = false;
                          } else if (_searchList.value.isEmpty &&
                              currentItem.orderProductStyles != null &&
                              currentItem.orderProductStyles!.isNotEmpty) {
                            _tilecontroller.expand();
                            _isStyle.value = true;
                          }
                        },
                        onTapDown: (details) {
                          _color.value = AppColor.pinkButton;
                          if (_isStyle.value == false &&
                              _searchList.value.isEmpty &&
                              currentItem.orderProductStyles != null &&
                              currentItem.orderProductStyles!.isNotEmpty) {
                            animationController.forward();
                          } else if (_searchList.value.isEmpty) {
                            animationController.reverse();
                          }
                        },
                        onTapUp: (details) {
                          _color.value = Color(0xffffab07);
                        },
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          height: 55.w,
                          decoration: BoxDecoration(
                            color: _color.value,
                            borderRadius: BorderRadius.circular(15.w),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                          child: Row(
                            // crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableText(
                                text: currentItem.category ?? "??",
                                maxLines: 1,
                                fontSize: 18.sp,
                                color: Colors.white,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              Container(
                                alignment: Alignment.center,
                                child: HookBuilder(builder: (context) {
                                  return AnimatedBuilder(
                                    animation: animationController,
                                    builder: (context, child) => Transform.rotate(
                                      angle: animationController.value * 1.55 - (pi / 2),
                                      child: Lottie.asset(
                                        "assets/json/animated_arrow.json",
                                        frameRate: FrameRate(60),
                                        animate: true,
                                        backgroundLoading: true,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              StylistProductStyleListWidget(
                isProductTextEmpty: _productTextController.text.isEmpty,
                isSearchListEmpty: _searchList.value.isEmpty,
                tileController: _tilecontroller,
                animationController: animationController,
                currentItem: currentItem,
                onStyleTap: (_item) {
                  var catIndex = currentItem.orderProductStyles!.indexWhere(
                    (element) {
                      return element.styleCategory!.toLowerCase() == _item.styleCategory!.toLowerCase();
                    },
                  );
                  onSearchStyle!({'index': catIndex, 'style': _item});
                  _color.value = AppColor.pinkButton;
                  _color.notifyListeners();
                  Future.delayed(Duration(seconds: 2), () {
                    _color.value = Color(0xffffab07);
                    _color.notifyListeners();
                  });
                  if (catIndex != -1) {
                    ReusableSnackbar(
                      message:
                          "${currentItem.orderProductStyles![catIndex].styleCategory} is Changed to ${_item.styleName}",
                      isDefault: false,
                    ).showSnackMessage();
                  } else {
                    ReusableSnackbar(
                      message: "${_item.styleName} is Added",
                      isDefault: false,
                    ).showSnackMessage();
                  }
                  _productTextController.clear();
                  _searchList.value.clear();
                  _searchList.notifyListeners();
                  animationController.reverse();
                  _tilecontroller.collapse();
                  _isStyle.value = false;
                  _isStyle.notifyListeners();
                  context.pop();
                },
                onStyleRemove: (e) {
                  int index = currentItem.orderProductStyles!.indexOf(e);
                  onStyleRemove!(index);
                  if (currentItem.orderProductStyles!.isEmpty) {
                    _tilecontroller.collapse();
                    _isStyle.value = false;
                    _isStyle.notifyListeners();
                  }
                  Navigator.pop(context);
                },
                onExpansionChanged: (isExpanded) {
                  _isStyle.value = !_isStyle.value;
                  if (_isStyle.value) {
                    animationController.forward();
                  } else {
                    animationController.reverse();
                  }
                },
                isStyle: _isStyle.value,
              ),
              _searchList.value.isEmpty &&
                          (state is StylistLoadingState == false) &&
                          (state is StylistProductSearchingState == false) ||
                      _productTextController.text.isEmpty
                  ? SizedBox.shrink()
                  : Container(
                      child: Center(
                        child: ReusableText(
                          text: 'No Result Found',
                          fontSize: 14.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
              StylistProductItemCard(
                currentItem: currentItem,
                toggleSelf: toggleSelf,
                dashNumber: _dashNumber,
                debounce: _debounce,
                customBloc: customBloc,
                state: state,
                onFabricValueChanges: onFabricValueChanges,
                selfquanityController: _selfquanityController,
                productNameController: _productNameController,
                productMaterialController: _productMaterialController,
                quanityController: _quanityController,
                onCopy: onCopy,
                onDelete: onDelete,
                onSearchTap: onSearchTap,
              ),
              SizedBox(height: 10.h),
              // Store Selection Button

            ],
          ),
        );
      },
    );
  }
}
