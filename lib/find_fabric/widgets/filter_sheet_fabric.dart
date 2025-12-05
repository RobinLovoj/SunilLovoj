import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';
import 'package:lovoj/find_fabric/mock_data/color_list.dart';
import 'package:lovoj/find_fabric/model/find_filter_ui_data_helper/find_filter_ui_dart.dart';

class FilterSheetFabric {
  final BuildContext context;
  final List<FilterItem> optionList;
  final Function(Map<String, dynamic> event) onApply;
  final List<GettingFabItem> itemList;
  final VoidCallback onReset;
  final List<int> selected;
  final List<String> selectedCategoris;
  final List<String> selectedBrands;
  final List<String> selectedColors;
  final List<String> selectedSubcat;
  final List<String> selectedMaterial;
  final List<String> selectedPatterns;
  final List<String> selectedTypes;
  final List<String> selectedChars;
  final List<String> selectedSeasons;
  final List<String> selectedGms;
  final List<String> dielverySelected;
  final List<String> priceSelected;
  final List<String> discountSelected;
  final List<String> shopTypeSelected;
  final bool isTablet;
  FilterSheetFabric({
    required this.context,
    required this.optionList,
    required this.onApply,
    required this.itemList,
    required this.onReset,
    this.selected = const [],
    this.selectedCategoris = const [],
    this.selectedBrands = const [],
    this.selectedColors = const [],
    this.selectedSubcat = const [],
    this.selectedMaterial = const [],
    this.selectedPatterns = const [],
    this.selectedTypes = const [],
    this.selectedChars = const [],
    this.selectedSeasons = const [],
    this.selectedGms = const [],
    this.dielverySelected = const [],
    this.priceSelected = const [],
    this.discountSelected = const [],
    this.shopTypeSelected = const [],
    this.isTablet = false,
  });

  List<String>? _returnFilterSubList(
    index,
    List<String> selectedCats,
    List<GettingFabItem> fabItems,
  ) {
    List<GettingFabItem> tempList = [];
    if (selectedCats.length == 0) {
      print("Category is not Selected");
      // tempList.addAll(fabItems);
    } else {
      for (var item in selectedCats) {
        tempList.addAll(fabItems.where((e) => e.fabricCategory == item));
      }
    }

    switch (index) {
      case 0:
        return fabItems.map((e) => e.fabricCategory.toString()).toList();
      case 1:
        List<String> brands = [];
        for (var items in tempList) {
          for (var e in items.fabricBrand!) {
            if (!brands.contains(e) && e.trim().isNotEmpty) {
              brands.add(e);
            }
          }
        }

        return brands;

      case 2:
        List<String> color = [];
        for (var items in tempList) {
          for (var e in items.fabricColor!) {
            if (!color.contains(e) && e.trim().isNotEmpty) {
              color.add(e);
            }
          }
        }

        return color;

      case 3:
        List<String> subcat = [];
        for (var items in tempList) {
          for (var e in items.fabricSubCategory!) {
            if (!subcat.contains(e) && e.toString().trim().isNotEmpty && e is String) {
              subcat.add(e);
            }
          }
        }

        return subcat;
      case 4:
        List<String> material = [];
        for (var items in tempList) {
          for (var e in items.fabricMaterial!) {
            if (!material.contains(e) && e.trim().isNotEmpty) {
              material.add(e);
            }
          }
        }

        return material;

      case 5:
        List<String> pattern = [];
        for (var items in tempList) {
          for (var e in items.fabricPattern!) {
            if (!pattern.contains(e) && e.trim().isNotEmpty) {
              pattern.add(e);
            }
          }
        }

        return pattern;
      case 6:
        List<String> types = [];
        for (var items in tempList) {
          for (var e in items.fabricTypes!) {
            if (!types.contains(e) && e.trim().isNotEmpty) {
              types.add(e);
            }
          }
        }

        return types;
      case 7:
        List<String> cahr = [];
        for (var items in tempList) {
          for (var e in items.fabricCharacteristics!) {
            if (!cahr.contains(e) && e.trim().isNotEmpty) {
              cahr.add(e);
            }
          }
        }

        return cahr;
      case 8:
        List<String> season = [];
        for (var items in tempList) {
          for (var e in items.fabricSeason!) {
            if (!season.contains(e) && e.trim().isNotEmpty) {
              season.add(e);
            }
          }
        }

        return season;

      case 9:
        List<String> gms = [];
        for (var items in tempList) {
          for (var e in items.fabricGsm!) {
            if (!gms.contains(e) && e.trim().isNotEmpty) {
              gms.add(e);
            }
          }
        }

        return gms;

      default:
        return [];
    }
  }

  List<String> dileveryTime = [
    'Same day delivery',
    'Within 24 Hours',
    '2 Days',
    '3 Days',
    '1 Week',
    '2 Week',
    '3 Week',
    '1 Month',
  ];

  List<String> discountsItem = ['10%', '20%', '30%', '40%', '50%', '70%', '>70%'];
  List<String> shopType = ['Manufacturer', 'Wholesaler', 'Retailor'];

  show() {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: false,
        useSafeArea: true,
        useRootNavigator: true,
        isDismissible: true,
        isScrollControlled: true,
        elevation: 5,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.w),
          topRight: Radius.circular(16.w),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        )),
        builder: (_) {
          return HookBuilder(builder: (context) {
            var _selectedCategoris = useState<List<String>>(selectedCategoris);
            var _selectedBrands = useState<List<String>>(selectedBrands);
            var _selectedColors = useState<List<String>>(selectedColors);
            var _selectedSubcat = useState<List<String>>(selectedSubcat);
            var _selectedMaterial = useState<List<String>>(selectedMaterial);
            var _selectedPatterns = useState<List<String>>(selectedPatterns);
            var _selectedTypes = useState<List<String>>(selectedTypes);
            var _selectedChars = useState<List<String>>(selectedChars);
            var _selectedSeasons = useState<List<String>>(selectedSeasons);
            var _selectedGms = useState<List<String>>(selectedGms);
            var _optionsSelected = useState<List<int>>(selected);
            var _dielverySelected = useState<List<String>>(dielverySelected);
            var _priceSelected = useState<List<String>>(priceSelected);
            var _discountSelected = useState<List<String>>(discountSelected);
            var _shopTypeSelected = useState<List<String>>(shopTypeSelected);

            List<String> getSelected(int index) {
              switch (index) {
                case 0:
                  return _selectedCategoris.value;
                case 1:
                  return _selectedBrands.value;
                case 2:
                  return _selectedColors.value;
                case 3:
                  return _selectedSubcat.value;
                case 4:
                  return _selectedMaterial.value;
                case 5:
                  return _selectedPatterns.value;
                case 6:
                  return _selectedTypes.value;
                case 7:
                  return _selectedChars.value;
                case 8:
                  return _selectedSeasons.value;
                case 9:
                  return _selectedGms.value;
                case 11:
                  return _dielverySelected.value;
                case 12:
                  return _priceSelected.value;
                case 13:
                  return _discountSelected.value;
                case 14:
                  return _shopTypeSelected.value;
                default:
                  return [];
              }
            }

            List<String> getItemList(int index) {
              switch (index) {
                case 11:
                  return dileveryTime;
                case 13:
                  return discountsItem;
                case 14:
                  return shopType;
                default:
                  return _returnFilterSubList(index, _selectedCategoris.value, itemList)?.toList() ?? [];
              }
            }

            return Container(
              width: double.maxFinite,
              height: isTablet ? 782.h : 682.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(bottom: 10.h, top: 16.h),
                    child: Center(
                      child: ReusableText(
                        text: "Filters",
                        fontFamily: AppFont.poppins,
                        fontSize: isTablet ? 24.sp : 18.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff272728),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 8,
                    child: ListView.separated(
                      itemCount: optionList.length,
                      shrinkWrap: true,
                      physics: optionList.length > 10 ? BouncingScrollPhysics() : NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            if (_selectedCategoris.value.isNotEmpty || index == 0) {
                              if (index != 10 && index != 12) {
                                FilterSubSheet(
                                  isTablet: isTablet,
                                  context: context,
                                  title: findFabricFilterData[index].title,
                                  selected: getSelected(index),
                                  isColors: index == 2,
                                  isAll: index != 0,
                                  onApply: (res) {
                                    if (res.isNotEmpty && res.length > 0) {
                                      switch (index) {
                                        case 0:
                                          _selectedCategoris.value = res;
                                          _selectedCategoris.notifyListeners();
                                          break;
                                        case 1:
                                          _selectedBrands.value = res;
                                          _selectedBrands.notifyListeners();
                                          break;
                                        case 2:
                                          _selectedColors.value = res;
                                          _selectedColors.notifyListeners();
                                          break;
                                        case 3:
                                          _selectedSubcat.value = res;
                                          _selectedSubcat.notifyListeners();
                                          break;
                                        case 4:
                                          _selectedMaterial.value = res;
                                          _selectedMaterial.notifyListeners();
                                          break;
                                        case 5:
                                          _selectedPatterns.value = res;
                                          _selectedPatterns.notifyListeners();
                                          break;
                                        case 6:
                                          _selectedTypes.value = res;
                                          _selectedTypes.notifyListeners();
                                          break;
                                        case 7:
                                          _selectedChars.value = res;
                                          _selectedChars.notifyListeners();
                                          break;
                                        case 8:
                                          _selectedSeasons.value = res;
                                          _selectedSeasons.notifyListeners();
                                          break;
                                        case 9:
                                          _selectedGms.value = res;
                                          _selectedGms.notifyListeners();
                                          break;
                                        case 11:
                                          _dielverySelected.value = res;
                                          _dielverySelected.notifyListeners();
                                          break;
                                        case 12:
                                          _priceSelected.value = res;
                                          _priceSelected.notifyListeners();
                                        case 13:
                                          _discountSelected.value = res;
                                          _discountSelected.notifyListeners();
                                        case 14:
                                          _shopTypeSelected.value = res;
                                          _shopTypeSelected.notifyListeners();
                                        default:
                                          break;
                                      }
                                      _optionsSelected.value.add(index);
                                      _optionsSelected.notifyListeners();
                                    } else {
                                      if (_optionsSelected.value.contains(index)) {
                                        _optionsSelected.value.remove(index);
                                        _optionsSelected.notifyListeners();
                                      }
                                    }
                                    final map = FormData.fromMap({});
                                    map.fields.addAll(_selectedCategoris.value.map((e) => MapEntry('category', e)));
                                    map.fields.addAll(_selectedGms.value.map((e) => MapEntry('gms', e)));
                                    map.fields.addAll(_selectedBrands.value.map((e) => MapEntry('brand', e)));
                                    map.fields.addAll(_selectedChars.value.map((e) => MapEntry('characteristics', e)));
                                    map.fields.addAll(_selectedTypes.value.map((e) => MapEntry('fabricType', e)));
                                    map.fields.addAll(_selectedMaterial.value.map((e) => MapEntry('material', e)));
                                    map.fields.addAll(_selectedPatterns.value.map((e) => MapEntry('pattern', e)));
                                    map.fields
                                        .addAll(_selectedSubcat.value.map((e) => MapEntry('fabricSubCategory', e)));
                                    map.fields.addAll(_selectedSeasons.value.map((e) => MapEntry('season', e)));
                                    map.fields.addAll(_shopTypeSelected.value.map((e) => MapEntry('shopTypes', e)));
                                    map.fields.addAll(_selectedColors.value.map((e) => MapEntry('color', e)));
                                    map.fields.addAll(_discountSelected.value.map((e) => MapEntry('discount', e)));
                                    map.fields.addAll(_dielverySelected.value.map((e) => MapEntry('delivery', e)));
                                    if (_priceSelected.value.isNotEmpty) {
                                      map.fields.add(MapEntry('minPrice', _priceSelected.value[0]));
                                      map.fields.add(MapEntry('maxPrice', _priceSelected.value[1]));
                                    }

                                    onApply({'form': map, 'options': _optionsSelected.value});
                                    Navigator.pop(context);
                                  },
                                  onRest: () {
                                    onReset();
                                    Navigator.pop(context);
                                  },
                                  items: getItemList(index),
                                ).showSub().then((res) {
                                  if (res.isNotEmpty && res.length > 0) {
                                    switch (index) {
                                      case 0:
                                        _selectedCategoris.value = res;
                                        _selectedCategoris.notifyListeners();
                                        break;
                                      case 1:
                                        _selectedBrands.value = res;
                                        _selectedBrands.notifyListeners();
                                        break;
                                      case 2:
                                        _selectedColors.value = res;
                                        _selectedColors.notifyListeners();
                                        break;
                                      case 3:
                                        _selectedSubcat.value = res;
                                        _selectedSubcat.notifyListeners();
                                        break;
                                      case 4:
                                        _selectedMaterial.value = res;
                                        _selectedMaterial.notifyListeners();
                                        break;
                                      case 5:
                                        _selectedPatterns.value = res;
                                        _selectedPatterns.notifyListeners();
                                        break;
                                      case 6:
                                        _selectedTypes.value = res;
                                        _selectedTypes.notifyListeners();
                                        break;
                                      case 7:
                                        _selectedChars.value = res;
                                        _selectedChars.notifyListeners();
                                        break;
                                      case 8:
                                        _selectedSeasons.value = res;
                                        _selectedSeasons.notifyListeners();
                                        break;
                                      case 9:
                                        _selectedGms.value = res;
                                        _selectedGms.notifyListeners();
                                        break;
                                      case 11:
                                        _dielverySelected.value = res;
                                        _dielverySelected.notifyListeners();
                                        break;
                                      case 12:
                                        _priceSelected.value = res;
                                        _priceSelected.notifyListeners();
                                      case 13:
                                        _discountSelected.value = res;
                                        _discountSelected.notifyListeners();
                                      case 14:
                                        _shopTypeSelected.value = res;
                                        _shopTypeSelected.notifyListeners();
                                      default:
                                        break;
                                    }
                                    _optionsSelected.value.add(index);
                                    _optionsSelected.notifyListeners();
                                  } else {
                                    if (_optionsSelected.value.contains(index)) {
                                      _optionsSelected.value.remove(index);
                                      _optionsSelected.notifyListeners();
                                    }
                                  }
                                });
                              } else if (index == 12) {
                                FilterPriceSheet(
                                  context: context,
                                  title: findFabricFilterData[index].title,
                                  minValue: _priceSelected.value.isNotEmpty ? double.parse(_priceSelected.value[0]) : 0,
                                  maxValue:
                                      _priceSelected.value.isNotEmpty ? double.parse(_priceSelected.value[1]) : 50000,
                                  onApply: (list) {
                                    if (list.isNotEmpty && (list[0] != '0' || list[1] != '50000')) {
                                      _priceSelected.value = list;
                                      _priceSelected.notifyListeners();
                                      _optionsSelected.value.add(index);
                                      _optionsSelected.notifyListeners();
                                    } else {
                                      _priceSelected.value = [];
                                      _priceSelected.notifyListeners();
                                      if (_optionsSelected.value.contains(index)) {
                                        _optionsSelected.value.remove(index);
                                        _optionsSelected.notifyListeners();
                                      }
                                    }
                                    final res = FormData.fromMap({});
                                    res.fields.addAll(_selectedCategoris.value.map((e) => MapEntry('category', e)));
                                    res.fields.addAll(_selectedGms.value.map((e) => MapEntry('gms', e)));
                                    res.fields.addAll(_selectedBrands.value.map((e) => MapEntry('brand', e)));
                                    res.fields.addAll(_selectedChars.value.map((e) => MapEntry('characteristics', e)));
                                    res.fields.addAll(_selectedTypes.value.map((e) => MapEntry('fabricType', e)));
                                    res.fields.addAll(_selectedMaterial.value.map((e) => MapEntry('material', e)));
                                    res.fields.addAll(_selectedPatterns.value.map((e) => MapEntry('pattern', e)));
                                    res.fields
                                        .addAll(_selectedSubcat.value.map((e) => MapEntry('fabricSubCategory', e)));
                                    res.fields.addAll(_selectedSeasons.value.map((e) => MapEntry('season', e)));
                                    res.fields.addAll(_shopTypeSelected.value.map((e) => MapEntry('shopTypes', e)));
                                    res.fields.addAll(_selectedColors.value.map((e) => MapEntry('color', e)));
                                    res.fields.addAll(_discountSelected.value.map((e) => MapEntry('discount', e)));
                                    res.fields.addAll(_dielverySelected.value.map((e) => MapEntry('delivery', e)));
                                    if (_priceSelected.value.isNotEmpty) {
                                      res.fields.add(MapEntry('minPrice', _priceSelected.value[0]));
                                      res.fields.add(MapEntry('maxPrice', _priceSelected.value[1]));
                                    }
                                    onApply({'form': res, 'options': _optionsSelected.value});
                                  },
                                  onRest: () {
                                    onReset();
                                    Navigator.pop(context);
                                  },
                                ).showSheet().then((res) {
                                  if (res.isNotEmpty && (res[0] != '0' || res[1] != '50000')) {
                                    _priceSelected.value = res;
                                    _priceSelected.notifyListeners();
                                    _optionsSelected.value.add(index);
                                    _optionsSelected.notifyListeners();
                                  } else {
                                    _priceSelected.value = [];
                                    _priceSelected.notifyListeners();
                                    if (_optionsSelected.value.contains(index)) {
                                      _optionsSelected.value.remove(index);
                                      _optionsSelected.notifyListeners();
                                    }
                                  }
                                });
                              }
                            }
                          },
                          child: Container(
                            width: double.maxFinite,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Checkbox(
                                    value: _optionsSelected.value.contains(index),
                                    activeColor: AppColor.pinkButton,
                                    side: BorderSide(
                                        width: 0.5.w,
                                        color: index != 0 && _selectedCategoris.value.isEmpty
                                            ? Colors.grey.withValues(alpha: 0.5)
                                            : Colors.black),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(5.w),
                                        side: BorderSide(width: 0.5.w, color: Colors.black)),
                                    onChanged: (value) {
                                      switch (index) {
                                        case 0:
                                          _selectedCategoris.value.clear();
                                          _selectedCategoris.notifyListeners();
                                          break;
                                        case 1:
                                          _selectedBrands.value.clear();
                                          _selectedBrands.notifyListeners();
                                          break;
                                        case 2:
                                          _selectedColors.value.clear();
                                          _selectedColors.notifyListeners();
                                          break;
                                        case 3:
                                          _selectedSubcat.value.clear();
                                          _selectedSubcat.notifyListeners();
                                          break;
                                        case 4:
                                          _selectedMaterial.value.clear();
                                          _selectedMaterial.notifyListeners();
                                          break;
                                        case 5:
                                          _selectedPatterns.value.clear();
                                          _selectedPatterns.notifyListeners();
                                          break;
                                        case 6:
                                          _selectedTypes.value.clear();
                                          _selectedTypes.notifyListeners();
                                          break;
                                        case 7:
                                          _selectedChars.value.clear();
                                          _selectedChars.notifyListeners();
                                          break;
                                        case 8:
                                          _selectedSeasons.value.clear();
                                          _selectedSeasons.notifyListeners();
                                          break;
                                        case 9:
                                          _selectedGms.value.clear();
                                          _selectedGms.notifyListeners();
                                          break;
                                        case 11:
                                          _dielverySelected.value.clear();
                                          _dielverySelected.notifyListeners();
                                          break;
                                        case 12:
                                          _priceSelected.value.clear();
                                          _priceSelected.notifyListeners();
                                          break;
                                        case 13:
                                          _discountSelected.value.clear();
                                          _discountSelected.notifyListeners();
                                          break;
                                        case 14:
                                          _shopTypeSelected.value.clear();
                                          _shopTypeSelected.notifyListeners();
                                          break;
                                        default:
                                          break;
                                      }
                                      if (_optionsSelected.value.contains(index)) {
                                        _optionsSelected.value.remove(index);
                                        _optionsSelected.notifyListeners();
                                      }
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  flex: 8,
                                  child: ReusableText(
                                    text: optionList[index].title,
                                    fontSize: isTablet ? 20.sp : 16.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                    color: index != 0 && _selectedCategoris.value.isEmpty
                                        ? Colors.grey.withValues(alpha: 0.5)
                                        : Color(0xff272728),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: AppColor.pinkButton,
                                    size: isTablet ? 36.sp : 24.sp,
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: 0.h,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            flex: 1,
                            child: ReusableButton(
                              hight: 45.h,
                              isBoxDecoration: false,
                              borderRadius: 12.r,
                              elevation: WidgetStatePropertyAll(0),
                              buttonBackgroundColor: Colors.white,
                              onPressed: () {
                                onReset();
                              },
                              textColor: Color.fromARGB(90, 62, 62, 64),
                              borderSideColor: Color.fromARGB(90, 62, 62, 64),
                              text: "Reset",
                            )),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          flex: 1,
                          child: ReusableButton(
                            hight: 45.h,
                            isBoxDecoration: false,
                            borderRadius: 12.r,
                            elevation: WidgetStatePropertyAll(0),
                            onPressed: () {
                              final res = FormData.fromMap({});
                              res.fields.addAll(_selectedCategoris.value.map((e) => MapEntry('category', e)));
                              res.fields.addAll(_selectedGms.value.map((e) => MapEntry('gms', e)));
                              res.fields.addAll(_selectedBrands.value.map((e) => MapEntry('brand', e)));
                              res.fields.addAll(_selectedChars.value.map((e) => MapEntry('characteristics', e)));
                              res.fields.addAll(_selectedTypes.value.map((e) => MapEntry('fabricType', e)));
                              res.fields.addAll(_selectedMaterial.value.map((e) => MapEntry('material', e)));
                              res.fields.addAll(_selectedPatterns.value.map((e) => MapEntry('pattern', e)));
                              res.fields.addAll(_selectedSubcat.value.map((e) => MapEntry('fabricSubCategory', e)));
                              res.fields.addAll(_selectedSeasons.value.map((e) => MapEntry('season', e)));
                              res.fields.addAll(_shopTypeSelected.value.map((e) => MapEntry('shopTypes', e)));
                              res.fields.addAll(_selectedColors.value.map((e) => MapEntry('color', e)));
                              res.fields.addAll(_discountSelected.value.map((e) => MapEntry('discount', e)));
                              res.fields.addAll(_dielverySelected.value.map((e) => MapEntry('delivery', e)));
                              if (_priceSelected.value.isNotEmpty) {
                                res.fields.add(MapEntry('minPrice', _priceSelected.value[0]));
                                res.fields.add(MapEntry('maxPrice', _priceSelected.value[1]));
                              }
                              onApply({'form': res, 'options': _optionsSelected.value});
                            },
                            text: "Apply Filter",
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          });
        });
  }
}

class FilterSubSheet {
  final BuildContext context;
  final String title;
  final List<String> items;
  final List<String> selected;
  final bool isColors;
  final Function(List<String> list) onApply;
  final VoidCallback onRest;
  final bool isAll;
  final bool isTablet;

  FilterSubSheet({
    required this.context,
    required this.title,
    required this.items,
    required this.selected,
    this.isColors = false,
    required this.onApply,
    required this.onRest,
    required this.isAll,
    this.isTablet = false,
  });

  String getColorHexFromName(String colorName) {
    return "0xff${colorNameToHex[colorName]?.replaceAll("#", "")}";
  }

  Future<List<String>> showSub() async {
    var result = await showModalBottomSheet<List<String>>(
      context: context,
      isDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      backgroundColor: Colors.white,
      enableDrag: false,
      showDragHandle: false,
      elevation: 8,
      useSafeArea: true,
      useRootNavigator: true,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.w),
        topRight: Radius.circular(16.w),
        bottomLeft: Radius.zero,
        bottomRight: Radius.zero,
      )),
      builder: (_) {
        return HookBuilder(builder: (context) {
          var selectedItem = useState<List<String>>(selected);
          return Container(
            width: double.maxFinite,
            height: 712.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.only(bottom: 10.h, top: 16.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                          onPressed: () {
                            Navigator.pop(context, selectedItem.value);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: isTablet ? 36.sp : 24.sp,
                          )),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableText(
                            text: "Filters",
                            fontFamily: AppFont.poppins,
                            fontSize: isTablet ? 24.sp : 18.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff272728),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableText(
                            text: title,
                            fontFamily: AppFont.poppins,
                            fontSize: isTablet ? 20.sp : 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff272728),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 8,
                  child: ListView.separated(
                    itemCount: items.length,
                    shrinkWrap: true,
                    physics: items.length > 10 ? BouncingScrollPhysics() : NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          index == 0 && isAll
                              ? GestureDetector(
                                  onTap: () {
                                    if (selectedItem.value.isNotEmpty) {
                                      selectedItem.value.clear();
                                      selectedItem.notifyListeners();
                                    } else {
                                      selectedItem.value.addAll(items);
                                      selectedItem.notifyListeners();
                                    }
                                  },
                                  child: Container(
                                    width: double.maxFinite,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Checkbox(
                                            value: selectedItem.value.length == items.length,
                                            activeColor: AppColor.pinkButton,
                                            side: BorderSide(width: 0.5.w, color: Colors.black),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5.w),
                                                side: BorderSide(width: 0.5.w, color: Colors.black)),
                                            onChanged: (value) {
                                              if (selectedItem.value.isNotEmpty) {
                                                selectedItem.value.clear();
                                                selectedItem.notifyListeners();
                                              } else {
                                                selectedItem.value.addAll(items);
                                                selectedItem.notifyListeners();
                                              }
                                            },
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Expanded(
                                          flex: 8,
                                          child: ReusableText(
                                            text: "All",
                                            fontSize: isTablet ? 20.sp : 16.sp,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff272728),
                                          ),
                                        ),
                                        Container(
                                          width: isTablet ? 24.w : 18.w,
                                          height: isTablet ? 24.w : 18.w,
                                          decoration: BoxDecoration(
                                              border: isColors
                                                  ? Border.all(width: 0.5.w, color: Colors.grey.withValues(alpha: 0.8))
                                                  : null,
                                              color: isColors
                                                  ? Color(int.parse(getColorHexFromName(items[index])))
                                                  : Colors.transparent,
                                              borderRadius: BorderRadiusDirectional.circular(50.r)),
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              : SizedBox.shrink(),
                          GestureDetector(
                            onTap: () {
                              if (selectedItem.value.contains(items[index])) {
                                selectedItem.value.remove(items[index]);
                                selectedItem.notifyListeners();
                              } else {
                                selectedItem.value.add(items[index]);
                                selectedItem.notifyListeners();
                              }
                            },
                            child: Container(
                              width: double.maxFinite,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Checkbox(
                                      value: selectedItem.value.contains(items[index]),
                                      activeColor: AppColor.pinkButton,
                                      side: BorderSide(width: 0.5.w, color: Colors.black),
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5.r),
                                          side: BorderSide(width: 0.5.w, color: Colors.black)),
                                      onChanged: (value) {
                                        if (selectedItem.value.contains(items[index])) {
                                          selectedItem.value.remove(items[index]);
                                          selectedItem.notifyListeners();
                                        } else {
                                          selectedItem.value.add(items[index]);
                                          selectedItem.notifyListeners();
                                        }
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Expanded(
                                    flex: 8,
                                    child: ReusableText(
                                      text: "${items[index]}",
                                      fontSize: isTablet ? 20.sp : 16.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff272728),
                                    ),
                                  ),
                                  Container(
                                    width: isTablet ? 24.w : 18.w,
                                    height: isTablet ? 24.w : 18.w,
                                    decoration: BoxDecoration(
                                        border: isColors
                                            ? Border.all(width: 0.5.w, color: Colors.grey.withValues(alpha: 0.8))
                                            : null,
                                        color: isColors
                                            ? Color(int.parse(getColorHexFromName(items[index])))
                                            : Colors.transparent,
                                        borderRadius: BorderRadiusDirectional.circular(50)),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      height: 0.h,
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  flex: 1,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          flex: 1,
                          child: ReusableButton(
                            hight: 45.h,
                            isBoxDecoration: false,
                            elevation: WidgetStatePropertyAll(0),
                            buttonBackgroundColor: Colors.white,
                            onPressed: () {
                              onRest();
                            },
                            borderRadius: 12.r,
                            textColor: Color.fromARGB(90, 62, 62, 64),
                            borderSideColor: Color.fromARGB(90, 62, 62, 64),
                            text: "Reset",
                            fontSize: isTablet ? 18.sp : 14.sp,
                          )),
                      SizedBox(
                        width: 10.w,
                      ),
                      Expanded(
                        flex: 1,
                        child: ReusableButton(
                          hight: 45.h,
                          isBoxDecoration: false,
                          elevation: WidgetStatePropertyAll(0),
                          onPressed: () {
                            onApply(selectedItem.value);
                          },
                          text: "Apply Filter",
                          borderRadius: 12.r,
                          fontSize: isTablet ? 18.sp : 14.sp,
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        });
      },
    );

    if (result != null) {
      return result;
    } else {
      return [];
    }
  }
}

class FilterPriceSheet {
  final BuildContext context;
  final String title;
  final double minValue;
  final double maxValue;
  final Function(List<String> list) onApply;
  final VoidCallback onRest;

  FilterPriceSheet({
    required this.context,
    required this.title,
    this.minValue = 0,
    this.maxValue = 50000,
    required this.onApply,
    required this.onRest,
  });

  Future<List<String>> showSheet() async {
    final result = await showModalBottomSheet(
      context: context,
      isDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      backgroundColor: Colors.white,
      enableDrag: false,
      showDragHandle: false,
      elevation: 8,
      useSafeArea: true,
      useRootNavigator: true,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.w),
        topRight: Radius.circular(16.w),
        bottomLeft: Radius.zero,
        bottomRight: Radius.zero,
      )),
      builder: (context) {
        return HookBuilder(
          builder: (context) {
            var minPrice = useState<double>(minValue);
            var maxPrice = useState<double>(maxValue);
            return Container(
              width: double.maxFinite,
              height: 712.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(bottom: 10.h, top: 16.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(
                                  context, [minPrice.value.toStringAsFixed(0), maxPrice.value.toStringAsFixed(0)]);
                            },
                            icon: Icon(
                              Icons.arrow_back,
                              color: Colors.black,
                              size: 24.sp,
                            )),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ReusableText(
                              text: "Filters",
                              fontFamily: AppFont.poppins,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff272728),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ReusableText(
                              text: title,
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff272728),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableText(
                                text: "Rs ${minPrice.value.toStringAsFixed(0)}",
                                fontSize: 20.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w600,
                                color: Colors.black.withValues(alpha: 0.9),
                              ),
                              ReusableText(
                                text: "Rs ${maxPrice.value.toStringAsFixed(0)}",
                                fontSize: 20.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w600,
                                color: Colors.black.withValues(alpha: 0.9),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        RangeSlider(
                          min: 0.0,
                          max: 50000.0,
                          values: RangeValues(minPrice.value, maxPrice.value),
                          activeColor: AppColor.pinkButton,
                          labels: RangeLabels("Rs ${minPrice.value}", "Rs ${maxPrice.value}"),
                          inactiveColor: Color(0xffD9D9D9),
                          onChanged: (range) {
                            minPrice.value = range.start;
                            minPrice.notifyListeners();
                            maxPrice.value = range.end;
                            maxPrice.notifyListeners();
                          },
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  Expanded(
                    flex: 1,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            flex: 1,
                            child: ReusableButton(
                              hight: 45.h,
                              isBoxDecoration: false,
                              elevation: WidgetStatePropertyAll(0),
                              buttonBackgroundColor: Colors.white,
                              onPressed: () {
                                onRest();
                              },
                              textColor: Color.fromARGB(90, 62, 62, 64),
                              borderSideColor: Color.fromARGB(90, 62, 62, 64),
                              text: "Reset",
                            )),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          flex: 1,
                          child: ReusableButton(
                            hight: 45.h,
                            isBoxDecoration: false,
                            elevation: WidgetStatePropertyAll(0),
                            onPressed: () {
                              onApply([minPrice.value.toStringAsFixed(0), maxPrice.value.toStringAsFixed(0)]);
                            },
                            text: "Apply Filter",
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      return result;
    } else {
      return [];
    }
  }
}
