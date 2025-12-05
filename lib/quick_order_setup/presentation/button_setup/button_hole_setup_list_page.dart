// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/button/add_button_hole_request.dart';
import 'package:lovoj/quick_order_setup/model/button/button_hole_list.dart';
import 'package:lovoj/quick_order_setup/widget/add_dailouge.dart';

class ButtonHoleSetupListPage extends HookWidget {
  ButtonHoleSetupListPage({
    required this.category,
  });
  final String category;

  @override
  Widget build(BuildContext context) {
    var _buttonHolepList = useState<List<ButtonHole>>([]);
    var _ownedList = useState<List<ButtonHole>>([]);
    var _selectedAll = useState<bool>(false);

    useEffect(() {
      BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupButtonHoleListEvent(category: category));
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Button Setup',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
        listener: (context, state) {
          if (state is QuickOrderSetupButtonHoleListState) {
            if (state.list.data != null &&
                state.list.data!.isNotEmpty &&
                state.list.data![0].buttonHoles != null &&
                state.list.data![0].buttonHoles!.isNotEmpty) {
              _buttonHolepList.value = state.list.data![0].buttonHoles ?? [];
              _buttonHolepList.notifyListeners();
            }
            BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupGetOwnButtonHolesEvent(
              storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
            ));
          }
          if (state is QuickOrderSetupGetOwnButtonHolesState && state.holes.data != null) {
            for (var element in state.holes.data!.buttonHoles!) {
              _ownedList.value.add(ButtonHole.fromJson(element.toJson()));
              _ownedList.notifyListeners();
            }

            for (var items in _ownedList.value) {
              var _index = _buttonHolepList.value.indexWhere((element) =>
                  element.buttonHolecode.toString().trim().toLowerCase() ==
                  items.buttonHolecode.toString().trim().toLowerCase());
              if (_index == -1) {
                _buttonHolepList.value.add(ButtonHole(
                  name: items.name,
                  buttonHolecode: items.buttonHolecode,
                  id: 'new',
                ));
                _buttonHolepList.notifyListeners();
              }
            }
            if (_ownedList.value.length == _buttonHolepList.value.length) {
              _selectedAll.value = true;
              _selectedAll.notifyListeners();
            } else {
              _selectedAll.value = false;
              _selectedAll.notifyListeners();
            }
          }
        },
        builder: (context, state) {
          return Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24)),
            child: state is QuickOrderSetupProductLoadingState
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColor.pinkButton,
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: Row(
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
                                      _selectedAll.value = !_selectedAll.value;
                                      if ((isTrue ?? false) == false) {
                                        _ownedList.value.clear();
                                        _ownedList.notifyListeners();
                                      } else {
                                        _ownedList.value.clear();
                                        _ownedList.value.addAll(_buttonHolepList.value);
                                        _ownedList.notifyListeners();
                                      }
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
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ReusableText(
                          text: 'Button Holes',
                          fontSize: ScreenUtil().setSp(20),
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Column(
                          children: [
                            _buttonHolepList.value.isNotEmpty
                                ? ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 20.h,
                                    ),
                                    itemCount: _buttonHolepList.value.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        padding: EdgeInsets.all(18),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(
                                            color: Color(0xff979797).withValues(alpha: 0.20),
                                          ),
                                        ),
                                        width: double.maxFinite,
                                        child: Column(
                                          children: [
                                            _buttonHolepList.value[index].id == 'new'
                                                ? Container(
                                                    width: double.maxFinite,
                                                    alignment: Alignment.centerRight,
                                                    child: ReusableSvg(
                                                      onTap: () {
                                                        var _index = _ownedList.value.indexWhere((el) =>
                                                            el.buttonHolecode!.toLowerCase() ==
                                                            _buttonHolepList.value[index].buttonHolecode!
                                                                .toLowerCase());
                                                        if (_index != -1) {
                                                          _ownedList.value.removeAt(_index);
                                                        }
                                                        _buttonHolepList.value.removeAt(index);
                                                        _buttonHolepList.notifyListeners();
                                                      },
                                                      imageName: SvgImages.delete,
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 3,
                                                  child: Container(
                                                    height: 48.h,
                                                    child: Stack(
                                                      children: [
                                                        Container(
                                                          height: 48.h,
                                                          width: double.maxFinite,
                                                          alignment: Alignment.center,
                                                          child: Container(
                                                            height: 14.h,
                                                            width: double.maxFinite,
                                                            decoration: BoxDecoration(
                                                              color: Color(
                                                                int.parse(
                                                                  _buttonHolepList.value[index].buttonHolecode
                                                                      .toString()
                                                                      .replaceAll("#", "0xff"),
                                                                ),
                                                              ),
                                                              borderRadius: BorderRadius.circular(16.w),
                                                            ),
                                                            child: Center(
                                                              child: Container(
                                                                width: 70.w,
                                                                height: 4.h,
                                                                decoration: BoxDecoration(
                                                                  borderRadius: BorderRadius.circular(10.w),
                                                                  color: Colors.black.withValues(alpha: 0.2),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          width: double.maxFinite,
                                                          alignment: Alignment.center,
                                                          child: _buildButton(
                                                            Colors.black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 12.w,
                                                ),
                                                Expanded(
                                                  flex: 6,
                                                  child: Container(
                                                    width: 160.w,
                                                    child: ReusableText(
                                                      text: _buttonHolepList.value[index].name,
                                                      fontSize: 14.sp,
                                                      color: Colors.black,
                                                      maxLines: 2,
                                                      fontFamily: AppFont.poppins,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                ),
                                                Checkbox(
                                                  value: _ownedList.value.indexWhere((el) =>
                                                          el.buttonHolecode!.toLowerCase() ==
                                                          _buttonHolepList.value[index].buttonHolecode!
                                                              .toLowerCase()) !=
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
                                                    var _index = _ownedList.value.indexWhere((el) =>
                                                        el.buttonHolecode!.toLowerCase() ==
                                                        _buttonHolepList.value[index].buttonHolecode!.toLowerCase());
                                                    if (_index != -1) {
                                                      _ownedList.value.removeAt(_index);
                                                    } else {
                                                      _ownedList.value.add(_buttonHolepList.value[index]);
                                                    }
                                                    _ownedList.notifyListeners();
                                                    if (_ownedList.value.length == _buttonHolepList.value.length) {
                                                      _selectedAll.value = true;
                                                      _selectedAll.notifyListeners();
                                                    } else {
                                                      _selectedAll.value = false;
                                                      _selectedAll.notifyListeners();
                                                    }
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
                                    height: 100.h,
                                    child: Center(
                                      child: ReusableText(
                                        text: "No Buttons Holes Style Found",
                                        maxLines: 3,
                                        textAlign: TextAlign.center,
                                        fontSize: 14.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                            SizedBox(
                              height: 40.h,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ReusableButton(
                                  onPressed: () {
                                    ButtonColorDailouge(
                                      imageitle: 'Button Hole Color'.toString(),
                                      context: context,
                                      onSave: (form) {
                                        _buttonHolepList.value.add(ButtonHole(
                                          id: 'new',
                                          name: form['name'],
                                          buttonHolecode: form['color'],
                                        ));
                                        _buttonHolepList.notifyListeners();
                                      },
                                    ).show();
                                  },
                                  width: 294.w,
                                  text: 'Add New Button Hole',
                                ),
                                SizedBox(
                                  height: _buttonHolepList.value.isNotEmpty ? 30.h : 0,
                                ),
                                _buttonHolepList.value.isNotEmpty
                                    ? ReusableButton(
                                        onPressed: () {
                                          if (_ownedList.value.isNotEmpty) {
                                            BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                              QuickOrderSetupAddButtonHoleEvent(
                                                request: QuickOrderSetupAddButtonHoleRequest(
                                                  name: "Button",
                                                  buttonHoles: _ownedList.value
                                                      .map((e) => ButtonHoleRequest.fromJson(e.toJson()))
                                                      .toList(),
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                        isLoading: state is QuickOrderSetupLoadingState,
                                        loadingColorRightDot: AppColor.white,
                                        loadingColorLeftDot: AppColor.white,
                                        width: 137.w,
                                        text: 'Save',
                                      )
                                    : SizedBox.shrink(),
                              ],
                            ),
                            SizedBox(
                              height: 40.h,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
          );
        },
      )),
    );
  }

  Widget _buildButton(Color colr) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              width: 6.w,
              color: Colors.black,
            ),
            borderRadius: BorderRadius.circular(
              100.w,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 2.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.h,
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 2.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 47.w,
          height: 47.h,
          child: Center(
            child: Transform.rotate(
              angle: 2.4,
              child: Container(
                margin: EdgeInsets.only(left: 1.w),
                width: 3.w,
                height: 13.h,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 47.w,
          height: 47.h,
          child: Center(
            child: Transform.rotate(
              angle: 3.9,
              child: Container(
                margin: EdgeInsets.only(bottom: 1.w),
                width: 3.w,
                height: 13.h,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
