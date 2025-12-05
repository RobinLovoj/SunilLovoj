// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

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
import 'package:lovoj/quick_order_setup/model/button/add_button_thread_request.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/embroidery_color.dart';
import 'package:lovoj/quick_order_setup/widget/add_dailouge.dart';

class ButtonThreadColorPage extends HookWidget {
  ButtonThreadColorPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _threadColorList = useState<List<ButtonThread>>([]);
    var _ownedList = useState<List<ButtonThread>>([]);
    var _selectedAll = useState<bool>(false);

    useEffect(() {
      BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupColorListEvent());
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Button Thread Color Setup',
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
          if (state is QuickOrderSetupColorListState) {
            if (state.list.data != null && state.list.data!.isNotEmpty) {
              _threadColorList.value = state.list.data![0].buttonThreads ?? [];
              _threadColorList.notifyListeners();
            }

            BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupGetOwnButtonThreadsEvent(
              storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
            ));
          }
          if (state is QuickOrderSetupGetOwnButtonThreadsState && state.threads.data != null) {
            for (var element in state.threads.data!.buttonThreads!) {
              _ownedList.value.add(ButtonThread.fromJson(element.toJson()));
              _ownedList.notifyListeners();
            }

            for (var items in _ownedList.value) {
              var _index = _threadColorList.value.indexWhere((element) =>
                  element.buttonThreadcode.toString().trim().toLowerCase() ==
                  items.buttonThreadcode.toString().trim().toLowerCase());
              if (_index == -1) {
                _threadColorList.value.add(ButtonThread(
                  name: items.name,
                  buttonThreadcode: items.buttonThreadcode,
                  id: 'new',
                ));
                _threadColorList.notifyListeners();
              }
            }
            if (_ownedList.value.length == _threadColorList.value.length) {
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
            height: double.maxFinite,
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
                                        _ownedList.value.addAll(_threadColorList.value);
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
                          text: 'Button Thread Color',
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
                            _threadColorList.value.isNotEmpty
                                ? ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 20.h,
                                    ),
                                    itemCount: _threadColorList.value.length,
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
                                            _threadColorList.value[index].id == 'new'
                                                ? Container(
                                                    width: double.maxFinite,
                                                    alignment: Alignment.centerRight,
                                                    child: ReusableSvg(
                                                      onTap: () {
                                                        var _index = _ownedList.value.indexWhere((el) =>
                                                            el.buttonThreadcode!.toLowerCase() ==
                                                            _threadColorList.value[index].buttonThreadcode!
                                                                .toLowerCase());
                                                        if (_index != -1) {
                                                          _ownedList.value.removeAt(_index);
                                                        }
                                                        _threadColorList.value.removeAt(index);
                                                        _threadColorList.notifyListeners();
                                                      },
                                                      imageName: SvgImages.delete,
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                _buildButton(
                                                  Color(
                                                    int.parse(
                                                        "${_threadColorList.value[index].buttonThreadcode?.replaceAll("#", "0xff")}"),
                                                  ),
                                                ),
                                                Container(
                                                  width: 160.w,
                                                  child: ReusableText(
                                                    text: _threadColorList.value[index].name,
                                                    fontSize: 14.sp,
                                                    color: Colors.black,
                                                    maxLines: 2,
                                                    fontFamily: AppFont.poppins,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                Checkbox(
                                                  value: _ownedList.value.indexWhere((el) =>
                                                          el.buttonThreadcode!.toLowerCase() ==
                                                          _threadColorList.value[index].buttonThreadcode!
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
                                                        el.buttonThreadcode!.toLowerCase() ==
                                                        _threadColorList.value[index].buttonThreadcode!.toLowerCase());
                                                    if (_index != -1) {
                                                      _ownedList.value.removeAt(_index);
                                                    } else {
                                                      _ownedList.value.add(_threadColorList.value[index]);
                                                    }
                                                    _ownedList.notifyListeners();
                                                    if (_ownedList.value.length == _threadColorList.value.length) {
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
                                        text: "No Buttons Threads Styles Found",
                                        maxLines: 3,
                                        textAlign: TextAlign.center,
                                        fontSize: 14.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ReusableButton(
                                onPressed: () {
                                  ButtonColorDailouge(
                                    imageitle: 'Button Thread Color'.toString(),
                                    context: context,
                                    onSave: (form) {
                                      _threadColorList.value.add(ButtonThread(
                                        id: 'new',
                                        name: form['name'],
                                        buttonThreadcode: form['color'],
                                      ));
                                      _threadColorList.notifyListeners();
                                    },
                                  ).show();
                                },
                                width: 294.w,
                                text: 'Add New Button Thread',
                              ),
                              SizedBox(
                                height: _threadColorList.value.isNotEmpty ? 30.h : 0,
                              ),
                              _threadColorList.value.isNotEmpty
                                  ? ReusableButton(
                                      onPressed: () {
                                        if (_ownedList.value.isNotEmpty) {
                                          BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                            QuickOrderSetupAddButtonThreadEvent(
                                              request: QuickOrderSetupAddButtonThreadRequest(
                                                name: "Button Thread",
                                                buttonThreads: _ownedList.value
                                                    .map((e) => ButtonThreadRequest.fromJson(e.toJson()))
                                                    .toList(),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      isLoading: state is QuickOrderSetupLoadingState,
                                      width: 137.w,
                                      loadingColorRightDot: AppColor.white,
                                      loadingColorLeftDot: AppColor.white,
                                      text: 'Save',
                                    )
                                  : SizedBox.shrink(),
                            ],
                          ),
                        )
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
          decoration: BoxDecoration(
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
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(3.w),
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
                height: 5.h,
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(3.w),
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
          width: 52.w,
          height: 52.h,
          child: Center(
            child: Transform.rotate(
              angle: 2.4,
              child: Container(
                width: 4.w,
                height: 20.h,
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
          padding: EdgeInsets.all(10.w),
          width: 52.w,
          height: 52.h,
          child: Center(
            child: Transform.rotate(
              angle: 3.9,
              child: Container(
                width: 4.w,
                height: 20.h,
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
