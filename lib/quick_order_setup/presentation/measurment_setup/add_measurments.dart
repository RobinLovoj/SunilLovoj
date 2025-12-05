import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order/mock_data/quick_measurements_list.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/measurment/add_measurement_request.dart';
import 'package:lovoj/quick_order_setup/model/measurment/measurment_list.dart';
import 'package:lovoj/quick_order_setup/widget/add_dailouge.dart';

class AddMeasurements extends HookWidget {
  final String gender;
  final String category;
  AddMeasurements({
    required this.gender,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    var _measurementList = useState<List<MeasurementList>>([]);
    var _ownedList = useState<List<MeasurementList>>([]);
    var _selectedAll = useState<bool>(false);

    void _loadData() {
      BlocProvider.of<QuickOrderSetupBloc>(context)
        ..add(
          QuickOrderSetupMeasurementListEvent(
            category: category,
            gender: gender,
          ),
        )
        ..add(
          QuickOrderSetupGetMeasurementEvent(
            categoryName: category,
            genderName: gender,
            own: false,
            showMessage: false,
            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
          ),
        );
    }

    void _handleStateChange(BuildContext _, QuickOrderSetupState state) {
      if (state is QuickOrderSetupMeasurementState) {
        if (state.list.data != null &&
            state.list.data![0].measurements != null &&
            state.list.data![0].measurements!.isNotEmpty) {
          _measurementList.value = state.list.data![0].measurements ?? [];
          _measurementList.notifyListeners();
        }
        BlocProvider.of<QuickOrderSetupBloc>(context).add(
          QuickOrderSetupGetMeasurementEvent(
            categoryName: category,
            genderName: gender,
            own: false,
            showMessage: false,
            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
          ),
        );
      }
      if (state is QuickOrderSetupGetMeasurementState && state.measurement.data != null) {
        if (state.measurement.data!.isNotEmpty &&
            state.measurement.data![0].measurements != null &&
            state.measurement.data![0].measurements!.isNotEmpty) {
          _ownedList.value =
              state.measurement.data![0].measurements!.map((e) => MeasurementList.fromJson(e.toJson())).toList();
          _ownedList.notifyListeners();
          for (var items in _ownedList.value) {
            var _mIndex = _measurementList.value
                .indexWhere((element) => element.name!.toLowerCase() == items.name!.toLowerCase());
            if (_mIndex == -1) {
              _measurementList.value.add(MeasurementList(
                name: items.name,
                mesurmentImage: items.mesurmentImage,
                id: 'new',
              ));
              _measurementList.notifyListeners();
            }
          }
          if (_ownedList.value.length == _measurementList.value.length) {
            _selectedAll.value = true;
            _selectedAll.notifyListeners();
          }
        }
      }
    }

    void _handleReorder(int oldIndex, int newIndex) {
      if (oldIndex < newIndex) {
        newIndex -= 1;
      }

      // Reorder main list
      final item = _measurementList.value.removeAt(oldIndex);
      _measurementList.value.insert(newIndex, item);

      // If the item exists in owned list, reorder it there as well
      final ownedIndex = _ownedList.value.indexWhere((m) => m.name?.toLowerCase() == item.name?.toLowerCase());

      if (ownedIndex != -1) {
        final ownedItem = _ownedList.value.removeAt(ownedIndex);

        // Find the new position in owned list based on the main list order
        int newOwnedIndex = 0;
        for (int i = 0; i < newIndex; i++) {
          final measurementName = _measurementList.value[i].name?.toLowerCase();
          if (_ownedList.value.any((m) => m.name?.toLowerCase() == measurementName)) {
            newOwnedIndex++;
          }
        }

        _ownedList.value.insert(newOwnedIndex, ownedItem);
      }

      _measurementList.notifyListeners();
      _ownedList.notifyListeners();
    }

    void _toggleMeasurementSelection(MeasurementList measurement) {
      final index = _ownedList.value.indexWhere((el) => el.name!.toLowerCase() == measurement.name!.toLowerCase());

      if (index != -1) {
        _ownedList.value.removeAt(index);
      } else {
        // Insert at the same position as in the main list
        int insertIndex = 0;
        for (int i = 0; i < _measurementList.value.length; i++) {
          if (_measurementList.value[i].name?.toLowerCase() == measurement.name?.toLowerCase()) {
            break;
          }
          if (_ownedList.value.any((m) => m.name?.toLowerCase() == _measurementList.value[i].name?.toLowerCase())) {
            insertIndex++;
          }
        }
        _ownedList.value.insert(insertIndex, measurement);
      }

      _ownedList.notifyListeners();
      _selectedAll.value = _ownedList.value.length == _measurementList.value.length;
      _selectedAll.notifyListeners();
    }

    void _toggleSelectAll() {
      _selectedAll.value = !_selectedAll.value;
      if (_selectedAll.value) {
        _ownedList.value = List.from(_measurementList.value);
      } else {
        _ownedList.value.clear();
      }
      _ownedList.notifyListeners();
    }

    void _deleteMeasurement(int index) {
      final measurement = _measurementList.value[index];

      // Remove from both lists if present
      _ownedList.value.removeWhere((m) => m.name?.toLowerCase() == measurement.name?.toLowerCase());
      _measurementList.value.removeAt(index);

      _measurementList.notifyListeners();
      _ownedList.notifyListeners();
      _selectedAll.value = false;
      _selectedAll.notifyListeners();
    }

    void _addNewMeasurement(QuickMeasurementsList result) {
      final newMeasurement = MeasurementList(
        id: 'new',
        mesurmentImage: result.image,
        name: result.title,
      );

      _measurementList.value.add(newMeasurement);
      _measurementList.notifyListeners();
    }

    void _saveMeasurements() {
      if (_ownedList.value.isNotEmpty) {
        BlocProvider.of<QuickOrderSetupBloc>(context).add(
          QuickOrderSetupAddMeasurementEvent(
            context: context,
            request: QuickOrderSetupAddMeasurement(
              ownFlag: false,
              categoriename: category,
              gender: gender,
              measurements: _ownedList.value.map((e) => Measurement.fromJson(e.toJson())).toList(),
              name: "${gender} ${category} Measurements",
            ),
          ),
        );
      }
    }

    Widget _dragText() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          ReusableText(
            text: ":: ",
            fontSize: 14.sp,
            color: Colors.grey,
            fontWeight: FontWeight.w700,
            fontFamily: AppFont.poppins,
          ),
          ReusableText(
            text: "Drag to Re-order",
            fontSize: 12.sp,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
            fontFamily: AppFont.poppins,
          ),
        ],
      );
    }

    useEffect(() {
      _loadData();
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        centerTitle: false,
        title: ReusableText(
          text: "${category}",
          textStyle: TextStyle(
            fontSize: 18.sp,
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
          )
        ],
      ),
      body: SafeArea(
          child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
        listener: _handleStateChange,
        builder: (context, state) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            width: double.maxFinite,
            color: Colors.white,
            child: state is QuickOrderSetupProductLoadingState
                ? Center(
                    child: ReusableCircularProgress.circularProgressIndicator(),
                  )
                : Column(
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      if (_measurementList.value.length > 0)
                        Align(
                          alignment: Alignment.topRight,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _dragText(),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  SizedBox(
                                    width: 16.w,
                                    height: 16.w,
                                    child: Transform.scale(
                                      scale: 0.8,
                                      child: Checkbox(
                                        value: _selectedAll.value,
                                        side: BorderSide(
                                          width: 1.w,
                                          color: AppColor.pinkButton,
                                        ),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                                        activeColor: AppColor.pinkButton,
                                        onChanged: (isTrue) async {
                                          _toggleSelectAll();
                                        },
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  ReusableText(
                                    text: "Select All",
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppFont.poppins,
                                    color: AppColor.pinkButton,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Expanded(
                        flex: 9,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              _measurementList.value.isNotEmpty
                                  ? ReorderableListView.builder(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      onReorder: _handleReorder,
                                      itemCount: _measurementList.value.length,
                                      proxyDecorator: (child, index, animation) {
                                        return AnimatedBuilder(
                                          animation: animation,
                                          builder: (BuildContext context, Widget? child) {
                                            return Material(
                                              elevation: 2,
                                              borderRadius: BorderRadius.circular(15.r),
                                              shadowColor: Colors.black.withValues(alpha: 0.2),
                                              color: Colors.transparent,
                                              child: child,
                                            );
                                          },
                                          child: child,
                                        );
                                      },
                                      itemBuilder: (context, index) {
                                        final measurement = _measurementList.value[index];
                                        return Padding(
                                          key: ValueKey('${measurement.name}_$index'),
                                          padding: EdgeInsets.only(bottom: 10.h),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              _measurementList.value[index].id == 'new'
                                                  ? ReusableSvg(
                                                      imageName: SvgImages.delete,
                                                      onTap: () {
                                                        _deleteMeasurement(index);
                                                      },
                                                    )
                                                  : SizedBox.shrink(),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  ReusableImage(
                                                    imageUrl: measurement.mesurmentImage,
                                                    reusableImageType: ReusableImageType.Network,
                                                    width: 80.h,
                                                    height: 80.h,
                                                    borderRadius: BorderRadius.circular(15.w),
                                                    boxFit: BoxFit.cover,
                                                    gaplessPlayback: true,
                                                  ),
                                                  Container(
                                                    width: 160.w,
                                                    child: ReusableText(
                                                      text: measurement.name,
                                                      fontSize: 14.sp,
                                                      color: Colors.black,
                                                      maxLines: 2,
                                                      fontFamily: AppFont.poppins,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                  Checkbox(
                                                    value: _ownedList.value.indexWhere((el) =>
                                                            el.name!.toLowerCase() ==
                                                            measurement.name!.toLowerCase()) !=
                                                        -1,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(6.w),
                                                    ),
                                                    activeColor: AppColor.pinkButton,
                                                    side: BorderSide(
                                                      width: 1.w,
                                                      color: AppColor.pinkButton,
                                                    ),
                                                    onChanged: (value) {
                                                      _toggleMeasurementSelection(measurement);
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    )
                                  : Container(
                                      width: 280.w,
                                      child: ReusableEmptyBox(
                                        productTitle: "No Measurement Found for this Category and gender",
                                      ),
                                    ),
                              Column(
                                children: [
                                  SizedBox(
                                    height: 40.h,
                                  ),
                                  ReusableButton(
                                    onPressed: () {
                                      MeasurmentDailouge(
                                        context: context,
                                        hinttext: 'Enter Mesaurement Name',
                                        imageitle: 'Add Measurement',
                                        lable: 'Measurement Name',
                                        onSave: _addNewMeasurement,
                                      ).show();
                                    },
                                    width: 294.w,
                                    isBoxDecoration: true,
                                    boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                    text: 'Add New Measurement',
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  _measurementList.value.isNotEmpty
                                      ? ReusableButton(
                                          onPressed: _saveMeasurements,
                                          width: 137.w,
                                          isLoading: state is QuickOrderSetupLoadingState,
                                          text: 'Save',
                                          isBoxDecoration: true,
                                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                          buttonBackgroundColor: AppColor.white,
                                          textColor: AppColor.pinkText,
                                          borderSideColor: AppColor.pinkButton,
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(
                                    height: 40.h,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
          );
        },
      )),
    );
  }
}
