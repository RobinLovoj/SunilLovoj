import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/coupons_and_tax/widget/animated_switch.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_roll_step.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_fabric_combo.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_clear_stock_widget.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_roll_stock_card.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart' as fb;
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';

class StylistBillInvoiceSheets {
  final BuildContext context;
  StylistBillInvoiceSheets({required this.context});

  void showStoreModel({String? category, required Function(StoreId store) onStoreChange}) {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      barrierColor: AppColor.black.withValues(alpha: 0.6),
      isDismissible: true,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return HookBuilder(builder: (context) {
          // Determine effective category for initial store listing
          final userMakingList = fb.BlocProvider.of<GlobalDataCubit>(context).loginModel?.user?.makingProductList ?? [];
          // Treat placeholder or custom categories as invalid
          final isInvalidCategory = () {
            if (category == null) return true;
            final c = category.trim().toLowerCase();
            if (c.isEmpty) return true;
            if (c == 'custom' || c == 'custom product' || c == 'others' || c == 'other') return true;
            return false;
          }();
          final effectiveCategory = (!isInvalidCategory)
              ? category
              : (userMakingList.isNotEmpty ? userMakingList.join(',') : null);
          final searchController = useSearchController();
          final scrollController = useScrollController();
          var storeList = useState<List<StoreId>>([]);
          var searching = useState<bool>(false);
          var isByStoreNumber = useState<bool>(false);
          var page = useState<int>(1);
          var isLoadingMore = useState<bool>(false);
          var isFetching = useState<bool>(false);
          // Ensure we attempt a generic seed search once if category yields no stores
          var triedFallbackSeed = useState<bool>(false);

          void loadStore({
            bool isRefresh = false,
            bool isSearching = false,
            String? name,
            String? storeNumber,
          }) {
            if (isFetching.value) return;
            if (isRefresh) {
              page.value = 1;
              isFetching.value = true;
              searching.value = true;
              isLoadingMore.value = false;
              BlocProvider.of<StylistBloc>(context).add(StylistGetProductStoresEvent(
                category: effectiveCategory,
                page: page.value,
                isSearching: isSearching,
                name: name,
                storeNumber: storeNumber,
              ));
            } else {
              page.value++;
              isFetching.value = true;
              searching.value = false;
              isLoadingMore.value = true;
              BlocProvider.of<StylistBloc>(context).add(StylistGetProductStoresEvent(
                category: effectiveCategory,
                page: page.value,
                isSearching: isSearching,
                name: name,
                storeNumber: storeNumber,
              ));
            }
          }

          useEffect(() {
            Future.microtask(() {
              searching.value = true;
              // Always load by effectiveCategory if available; else fallback to seeded name search
              if (effectiveCategory != null && effectiveCategory.trim().isNotEmpty) {
                loadStore(isRefresh: true, isSearching: false);
              } else {
                // Run a silent seeded search without changing the visible query
                loadStore(isRefresh: true, isSearching: true, name: 'a');
              }
            });
            return null;
          }, []);
          return BlocConsumer<StylistBloc, StylistState>(
            listener: (context, state) {
              if (state is StylistProductStoreSearchedState) {
                page.value = state.result.page ?? 1;
                if (isLoadingMore.value && searchController.text.trim().isEmpty) {
                  storeList.value.addAll(state.result.stores ?? []);
                } else {
                  storeList.value = state.result.stores ?? [];
                }
                storeList.notifyListeners();
                searching.value = false;
                isFetching.value = false;
                isLoadingMore.value = false;
                
                // Fallback: if no stores found, run a generic seeded name search once
                if (storeList.value.isEmpty) {
                  // If category is missing OR category returned empty, try a generic name seed
                  if (!triedFallbackSeed.value) {
                    triedFallbackSeed.value = true;
                    // Start with 'a' silently; don't modify the search field text
                    var nextQ = 'a';
                    searching.value = true;
                    loadStore(isRefresh: true, isSearching: true, name: nextQ);
                    return;
                  }
                }

                scrollController.addListener(() {
                  if ((state.result.totalCount ?? 0) != (state.result.showingResults?.to ?? 0)) {
                    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200 &&
                        !isFetching.value) {
                      loadStore();
                    }
                  }
                });
              }
            },
            builder: (context, state) {
              return Container(
                width: double.maxFinite,
                height: 560.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReusableText(
                      text: "Choose Store",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: "Search store by Name",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        AnimatedSwitch(
                          value: isByStoreNumber.value,
                          negativeText: 'On',
                          positiveText: 'Off',
                          negativeColor: AppColor.pinkButton,
                          positiveColor: Colors.black,
                          onToggle: (isOn) {
                            isByStoreNumber.value = isOn;
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    ReusableSearchBox(
                      searchHint: 'Search Store by Name or Store Number',
                      textController: searchController,
                      onSearchQuery: (value) {
                        if (value.isNotEmpty) {
                          if (!isByStoreNumber.value) {
                            loadStore(isRefresh: true, isSearching: true, name: value);
                          } else {
                            loadStore(
                              isRefresh: true,
                              isSearching: true,
                              storeNumber: value,
                            );
                          }
                        } else {
                          if (effectiveCategory != null && effectiveCategory.trim().isNotEmpty) {
                            loadStore(isRefresh: true, isSearching: false);
                          } else {
                            searchController.text = 'a';
                            loadStore(isRefresh: true, isSearching: true, name: 'a');
                          }
                        }
                      },
                      onSearchTap: (value) {
                        if (value.isNotEmpty) {
                          if (!isByStoreNumber.value) {
                            loadStore(isRefresh: true, isSearching: true, name: value);
                          } else {
                            loadStore(
                              isRefresh: true,
                              isSearching: true,
                              storeNumber: value,
                            );
                          }
                        } else {
                          if (effectiveCategory != null && effectiveCategory.trim().isNotEmpty) {
                            loadStore(isRefresh: true, isSearching: false);
                          } else {
                            searchController.text = 'a';
                            loadStore(isRefresh: true, isSearching: true, name: 'a');
                          }
                        }
                      },
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    SizedBox(
                      height: 350.h,
                      child: searching.value
                          ? ListView.separated(
                              shrinkWrap: true,
                              itemCount: 8,
                              itemBuilder: (context, storeindex) {
                                return Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    width: double.maxFinite,
                                    height: 50.h,
                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300]!,
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(
                                        color: AppColor.greyText.withValues(alpha: 0.3),
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) => SizedBox(
                                height: 15.h,
                              ),
                            )
                          : storeList.value.length > 0
                              ? SingleChildScrollView(
                                  controller: scrollController,
                                  physics: RangeMaintainingScrollPhysics(),
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: storeList.value.length,
                                    itemBuilder: (context, storeindex) {
                                      final item = storeList.value[storeindex];
                                      return GestureDetector(
                                        onTap: () {
                                          onStoreChange(item);

                                          context.pop();
                                        },
                                        child: Container(
                                          width: double.maxFinite,
                                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12.r),
                                            border: Border.all(
                                              color: AppColor.greyText.withValues(alpha: 0.3),
                                            ),
                                          ),
                                          child: Row(
                                            spacing: 10.w,
                                            children: [
                                              ReusableImage(
                                                borderRadius: BorderRadius.circular(100.r),
                                                width: 45.w,
                                                height: 45.w,
                                                imageUrl: item.storeImage,
                                                reusableImageType: ReusableImageType.Network,
                                              ),
                                              Column(
                                                spacing: 2.h,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: item.name?.toTitleCase(),
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                            color: AppColor.black,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' "${item.storeNumber}"',
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 250.w,
                                                    child: ReusableText(
                                                      text: item.specialist?.join(", "),
                                                      fontSize: 12.sp,
                                                      maxLines: 2,
                                                      fontWeight: FontWeight.w400,
                                                      color: AppColor.greyText,
                                                    ),
                                                  ),
                                                  // ReusableText(
                                                  //   text: item.name,
                                                  //   fontSize: 16.sp,
                                                  //   fontWeight: FontWeight.w600,
                                                  // ),
                                                  // ReusableText(
                                                  //   text: item.storeNumber,
                                                  //   fontSize: 14.sp,
                                                  //   fontWeight: FontWeight.w400,
                                                  //   color: AppColor.pinkButton,
                                                  // )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 15.h,
                                    ),
                                  ),
                                )
                              : Center(
                                  child: ReusableText(
                                    text: 'No Store found for "${searchController.text}"',
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                    ),
                  ],
                ),
              );
            },
          );
        });
      },
    );
  }

  void showFabricCombo(
      {required String requiredUnit,
      required String fabImage,
      required String fabricId,
      required int selectedIndex,
      Function(List<StylistFabricRoll> rolls, int index)? callback}) {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      barrierColor: AppColor.black.withValues(alpha: 0.6),
      isDismissible: true,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return HookBuilder(
          builder: (context) {
            var stockLocation = useState<String>('In shop');
            var fabricCombo = useState<StylistFabricComboData?>(StylistFabricComboData());
            var selected = useState<int>(-1);
            final showAllInitially = useState<bool>(true);

            useEffect(() {
              Future.microtask(() {
                // Request without requiredMeters on initial open so all rolls appear
                BlocProvider.of<StylistBloc>(context).add(StylistGetFabricRollComboEvent(
                  requiredFabric: '0',
                  fabricId: fabricId,
                  stockLocation: stockLocation.value,
                ));
                selected.value = selectedIndex;
              });
              return null;
            }, []);
            return BlocConsumer<StylistBloc, StylistState>(
              listener: (context, state) {
                if (state is StylistGetFabricRollComboState) {
                  fabricCombo.value = state.data.data;
                  fabricCombo.notifyListeners();
                }
              },
              builder: (context, state) {
                return Container(
                  width: double.maxFinite,
                  height: 560.h,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: 'Choose Fabric Role',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      PopOverDropDown(
                        height: 50.h,
                        itemHeight: 55.h,
                        itemMenuWidth: 410.w,
                        hintText: 'Warehouse Location',
                        hintTextStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff747474),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        borderDecoration: BoxDecoration(
                          border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                          borderRadius: BorderRadiusDirectional.circular(8.w),
                        ),
                        items: wareHouseLocations.map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        value: stockLocation.value,
                        onChange: (value) {
                          stockLocation.value = value;
                          stockLocation.notifyListeners();
                          BlocProvider.of<StylistBloc>(context).add(StylistGetFabricRollComboEvent(
                            requiredFabric: showAllInitially.value ? '0' : (requiredUnit.isEmpty ? '0' : requiredUnit),
                            fabricId: fabricId,
                            stockLocation: stockLocation.value,
                          ));
                        },
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      state is StylistFabricCombogettingState
                          ? SizedBox(
                              width: double.maxFinite,
                              child: Center(child: ReusableCircularProgress.circularProgressIndicator()))
                          : fabricCombo.value != null && (fabricCombo.value?.combinedRollList?.length ?? 0) > 0
                              ? SizedBox(
                                  width: double.maxFinite,
                                  child: ListView.builder(
                                    physics: ClampingScrollPhysics(),
                                    itemCount: (fabricCombo.value?.combinedRollList?.length ?? 0),
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      return Column(
                                        children: [
                                          StylistClearStockRollCard(
                                            onTap: () {
                                              selected.value = index;
                                              selected.notifyListeners();
                                              if (callback != null &&
                                                  fabricCombo.value!.combinedRollList![index].selectedRolls != null) {
                                                List<StylistFabricRoll> tempList = [];
                                                fabricCombo.value!.combinedRollList![index].selectedRolls!.forEach((e) {
                                                  if (e.roll != null) {
                                                    tempList.add(e.roll!);
                                                  }
                                                });
                                                callback(tempList, index);
                                              }
                                            },
                                            combinations: fabricCombo.value!.combinedRollList![index],
                                            isSelected: selected.value == index,
                                            fabImage: fabImage,
                                            requiredUnit: requiredUnit,
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                )
                              : SizedBox.shrink(),
                      SizedBox(
                        height: fabricCombo.value != null && (fabricCombo.value?.combinedRollList?.length ?? 0) > 0
                            ? 10.h
                            : 0,
                      ),
                      (fabricCombo.value != null && (fabricCombo.value!.singleRoll != null))
                          ? StylistRollStockCard(
                              roll: fabricCombo.value!.singleRoll!,
                              requiredUnit: requiredUnit,
                              fabImage: fabImage,
                              isSelected: selected.value == -11,
                              onTap: () {
                                selected.value = -11;
                                selected.notifyListeners();
                                if (callback != null) {
                                  callback([fabricCombo.value!.singleRoll!], -11);
                                }
                              },
                            )
                          : SizedBox.shrink(),
                      if (((fabricCombo.value?.combinedRollList?.length ?? 0) == 0) &&
                          ((fabricCombo.value?.singleRoll == null)))
                        Center(
                          child: ReusableText(text: "No Rolls found"),
                        )
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
