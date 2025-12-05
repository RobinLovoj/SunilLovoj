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
import 'package:lovoj/quick_order_setup/model/emroidery/embroidery_thread_color_request.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/thread_colors.dart';
import 'package:lovoj/quick_order_setup/widget/add_dailouge.dart';

class EmbroideryThreadColoprListPage extends HookWidget {
  EmbroideryThreadColoprListPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _threadColorList = useState<List<ThreadColor>>([]);
    var _ownedList = useState<List<ThreadColor>>([]);
    var _selectedAll = useState<bool>(false);

    useEffect(() {
      BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupThreadColorListEvent());
      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Embroidery Thread Color Setup',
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
          if (state is QuickOrderSetupThreadColorListState) {
            if (state.list.data != null && state.list.data!.isNotEmpty) {
              _threadColorList.value = state.list.data![0].colors ?? [];
              _threadColorList.notifyListeners();
            }

            BlocProvider.of<QuickOrderSetupBloc>(context).add(QuickOrderSetupGetOwnEmbroideryThreadEvent(
              storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
            ));
          }
          if (state is QuickOrderSetupGetOwnEmbroideryState && state.threads.data != null) {
            for (var element in state.threads.data!.colors!) {
              _ownedList.value.add(ThreadColor.fromJson(element.toJson()));
              _ownedList.notifyListeners();
            }

            for (var items in _ownedList.value) {
              var _index = _threadColorList.value.indexWhere((element) =>
                  element.colorCode.toString().trim().toLowerCase() == items.colorCode.toString().trim().toLowerCase());
              if (_index == -1) {
                _threadColorList.value.add(ThreadColor(
                  name: items.name,
                  colorCode: items.colorCode,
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
                          text: 'Embroidery Thread Color',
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
                                                            el.colorCode!.toLowerCase() ==
                                                            _threadColorList.value[index].colorCode!.toLowerCase());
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
                                                ClipRRect(
                                                  borderRadius: BorderRadius.circular(10.w),
                                                  child: Container(
                                                    width: 50.w,
                                                    height: 50.h,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        image: AssetImage("assets/images/thread_base.png"),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    child: ColoredBox(
                                                      color: Color(
                                                        int.parse(
                                                            "${_threadColorList.value[index].colorCode?.replaceAll("#", "0xff")}"),
                                                      ).withValues(alpha: 0.7),
                                                    ),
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
                                                          el.colorCode!.toLowerCase() ==
                                                          _threadColorList.value[index].colorCode!.toLowerCase()) !=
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
                                                        el.colorCode!.toLowerCase() ==
                                                        _threadColorList.value[index].colorCode!.toLowerCase());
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
                                        text: "No Embroidery Thread Style Found",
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
                                    imageitle: 'Embroidery Thread Color'.toString(),
                                    context: context,
                                    onSave: (form) {
                                      _threadColorList.value.add(ThreadColor(
                                        id: 'new',
                                        name: form['name'],
                                        colorCode: form['color'],
                                      ));
                                      _threadColorList.notifyListeners();
                                    },
                                  ).show();
                                },
                                width: 294.w,
                                text: 'Add New Embroidery Thread',
                              ),
                              SizedBox(
                                height: _threadColorList.value.isNotEmpty ? 30.h : 0,
                              ),
                              _threadColorList.value.isNotEmpty
                                  ? ReusableButton(
                                      onPressed: () {
                                        if (_ownedList.value.isNotEmpty) {
                                          BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                            EmbroideryThreadColorEvent(
                                              request: EmbroideryThreadColorRequest(
                                                name: "Embroidery Color",
                                                colors: _ownedList.value
                                                    .map((e) => ColorRequest.fromJson(e.toJson()))
                                                    .toList(),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      isLoading: state is QuickOrderSetupLoadingState,
                                      width: 137.w,
                                      text: 'Save',
                                      loadingColorRightDot: AppColor.white,
                                      loadingColorLeftDot: AppColor.white,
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
