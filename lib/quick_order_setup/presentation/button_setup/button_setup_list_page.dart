// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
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
import 'package:lovoj/quick_order_setup/model/button/add_button_request.dart';
import 'package:lovoj/quick_order_setup/model/button/button_list.dart';
import 'package:lovoj/quick_order_setup/widget/add_dailouge.dart';

class ButtonSetupListPage extends HookWidget {
  ButtonSetupListPage({
    required this.category,
  });
  final String category;

  @override
  Widget build(BuildContext context) {
    var _buttonList = useState<List<Button>>([]);
    var _ownedList = useState<List<Button>>([]);
    var _selectedAll = useState<bool>(false);

    useEffect(() {
      BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupButtonListEvent(category: category));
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
          if (state is QuickOrderSetupButtonListState && state.list.data != null && state.list.data!.isNotEmpty) {
            if (state.list.data![0].buttons != null && state.list.data![0].buttons!.isNotEmpty) {
              _buttonList.value = state.list.data![0].buttons ?? [];
              _buttonList.notifyListeners();
            }
            BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupGetOwnButtonsEvent(
              storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
            ));
          }
          if (state is QuickOrderSetupGetOwnButtonsState && state.buttons.data != null) {
            for (var element in state.buttons.data!.buttons!) {
              _ownedList.value.add(Button.fromJson(element.toJson()));
              _ownedList.notifyListeners();
            }

            for (var items in _ownedList.value) {
              var _index = _buttonList.value.indexWhere((element) =>
                  element.name.toString().trim().toLowerCase() == items.name.toString().trim().toLowerCase());
              if (_index == -1) {
                _buttonList.value.add(Button(
                  name: items.name,
                  buttonImage: items.buttonImage,
                  id: 'new',
                ));
                _buttonList.notifyListeners();
              }
            }
            if (_ownedList.value.length == _buttonList.value.length) {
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
                                        _ownedList.value.addAll(_buttonList.value);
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
                          text: 'Buttons',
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
                            _buttonList.value.isNotEmpty
                                ? ListView.separated(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    separatorBuilder: (context, index) => SizedBox(
                                      height: 20.h,
                                    ),
                                    itemCount: _buttonList.value.length,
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
                                            _buttonList.value[index].id == 'new'
                                                ? Container(
                                                    width: double.maxFinite,
                                                    alignment: Alignment.centerRight,
                                                    child: ReusableSvg(
                                                      onTap: () {
                                                        var _index = _ownedList.value.indexWhere((el) =>
                                                            el.name!.toLowerCase() ==
                                                            _buttonList.value[index].name!.toLowerCase());
                                                        if (_index != -1) {
                                                          _ownedList.value.removeAt(_index);
                                                        }
                                                        _buttonList.value.removeAt(index);
                                                        _buttonList.notifyListeners();
                                                      },
                                                      imageName: SvgImages.delete,
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                ReusableImage(
                                                  imageUrl: _buttonList.value[index].buttonImage,
                                                  reusableImageType: ReusableImageType.Network,
                                                  width: 50.h,
                                                  height: 48.h,
                                                  boxFit: BoxFit.contain,
                                                  gaplessPlayback: true,
                                                ),
                                                Container(
                                                  width: 160.w,
                                                  child: ReusableText(
                                                    text: _buttonList.value[index].name,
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
                                                          _buttonList.value[index].name!.toLowerCase()) !=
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
                                                        el.name!.toLowerCase() ==
                                                        _buttonList.value[index].name!.toLowerCase());
                                                    if (_index != -1) {
                                                      _ownedList.value.removeAt(_index);
                                                    } else {
                                                      _ownedList.value.add(_buttonList.value[index]);
                                                    }
                                                    _ownedList.notifyListeners();
                                                    if (_ownedList.value.length == _buttonList.value.length) {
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
                                        text: "No Buttons Style Found",
                                        maxLines: 3,
                                        textAlign: TextAlign.center,
                                        fontSize: 14.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                            SizedBox(
                              height: 53.h,
                            ),
                          ],
                        ),
                        Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ReusableButton(
                                onPressed: () {
                                  ButtonDailouge(
                                    imageitle: 'Button Image'.toString(),
                                    lable: 'Button Name'.toString(),
                                    hinttext: 'Button Name'.toString(),
                                    isButton: true,
                                    isButtonHole: false,
                                    context: context,
                                    onSave: (value) {
                                      _buttonList.value.add(Button(
                                        id: 'new',
                                        buttonImage: value.image,
                                        name: value.title,
                                      ));
                                      _buttonList.notifyListeners();
                                    },
                                  ).show();
                                },
                                width: 294.w,
                                text: 'Add New Button',
                              ),
                              SizedBox(
                                height: 30.h,
                              ),
                              _buttonList.value.isNotEmpty
                                  ? ReusableButton(
                                      onPressed: () {
                                        if (_ownedList.value.isNotEmpty) {
                                          BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                            QuickOrderSetupAddButtonEvent(
                                              request: QuickOrderSetupAddButtonRequest(
                                                name: "Button",
                                                buttons: _ownedList.value
                                                    .map((e) => ButtonRequest.fromJson(e.toJson()))
                                                    .toList(),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      width: 137.w,
                                      isLoading: state is QuickOrderSetupLoadingState,
                                      loadingColorRightDot: AppColor.white,
                                      loadingColorLeftDot: AppColor.white,
                                      text: 'Save',
                                    )
                                  : SizedBox.shrink(),
                              SizedBox(
                                height: 40.h,
                              ),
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
}
