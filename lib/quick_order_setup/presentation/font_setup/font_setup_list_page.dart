// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/font/embroidery_font_request.dart';
import 'package:lovoj/quick_order_setup/model/font/font_list.dart';

class FontSetupListPage extends HookWidget {
  FontSetupListPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _fonts = useState<List<Font>>([]);
    var _ownedList = useState<List<Font>>([]);
    var _selectedAll = useState<bool>(false);

    useEffect(() {
      BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupFontListEvent());
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Fonts Setup',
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
          if (state is QuickOrderSetupFontListState) {
            if (state.list.data != null &&
                state.list.data!.isNotEmpty &&
                state.list.data![0].fonts != null &&
                state.list.data![0].fonts!.isNotEmpty) {
              _fonts.value = state.list.data![0].fonts ?? [];
              _fonts.notifyListeners();
              BlocProvider.of<QuickOrderSetupBloc>(context).add(
                  QuickOrderSetupGetOwnFontsEvent(storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!));
            }
          }
          if (state is QuickOrderSetupGetOwnFontsState && state.fonts.data != null) {
            for (var element in state.fonts.data!.fonts!) {
              _ownedList.value.add(Font.fromJson(element.toJson()));
              _ownedList.notifyListeners();
            }

            for (var items in _ownedList.value) {
              var _index = _fonts.value.indexWhere((element) =>
                  element.name.toString().trim().toLowerCase() == items.name.toString().trim().toLowerCase());
              if (_index == -1) {
                _fonts.value.add(Font(
                  name: items.name,
                  fontCode: items.fontCode,
                  id: 'new',
                ));
                _fonts.notifyListeners();
              }
            }
            if (_ownedList.value.length == _fonts.value.length) {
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
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                                        _ownedList.value.addAll(_fonts.value);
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
                        Align(
                          alignment: Alignment.topLeft,
                          child: ReusableText(
                            text: 'Embroidery Font',
                            fontSize: ScreenUtil().setSp(20),
                            fontWeight: FontWeight.w500,
                            color: Color(0xff000000),
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Column(
                          children: [
                            _fonts.value.isNotEmpty
                                ? ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 20.h,
                                    ),
                                    itemCount: _fonts.value.length,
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
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            ReusableText(
                                              text: "Abc",
                                              fontSize: 42.sp,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: _fonts.value[index].fontCode,
                                              color: Colors.black,
                                            ),
                                            Checkbox(
                                              value: _ownedList.value.indexWhere((el) =>
                                                      el.name!.toLowerCase() ==
                                                      _fonts.value[index].name!.toLowerCase()) !=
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
                                                    el.name!.toLowerCase() == _fonts.value[index].name!.toLowerCase());
                                                if (_index != -1) {
                                                  _ownedList.value.removeAt(_index);
                                                } else {
                                                  _ownedList.value.add(_fonts.value[index]);
                                                }
                                                _ownedList.notifyListeners();
                                                if (_ownedList.value.length == _fonts.value.length) {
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
                                      );
                                    },
                                  )
                                : Container(
                                    height: 100.h,
                                    child: Center(
                                      child: ReusableText(
                                        text: "No Font Style Found for Embroidery",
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
                        _fonts.value.isNotEmpty
                            ? Center(
                                child: ReusableButton(
                                  onPressed: () {
                                    if (_ownedList.value.isNotEmpty) {
                                      BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                        EmbroideryFontEvent(
                                          request: EmbroideryFontRequest(
                                            name: "Embroidery Font",
                                            fonts:
                                                _ownedList.value.map((e) => FontRequest.fromJson(e.toJson())).toList(),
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
                                ),
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: 40.h,
                        ),
                      ],
                    ),
                  ),
          );
        },
      )),
    );
  }
}
