
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/mock_data.dart';
import 'package:lovoj/quick_order/mock_data/quick_order_customer_fabric_list.dart';
import 'package:lovoj/quick_order/model/contrast/quick_order_contrast_add.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/product/style_with_fabric_widget.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_embroidery_font.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';

List<String> postions = [
  'Left Chest',
  'Right Chest',
  'Left Cuff',
  'Right Cuff',
  'Left Sleeve',
  'Right Sleeve',
  'Front Middle',
  'Back of Neck',
  'Shirt Back'
];

List<String> fonts = [
  AppFont.jost,
  AppFont.kalam,
  AppFont.jollyLodger,
  AppFont.knewave,
];

class ContrastItemDetailsPage extends HookWidget {
  ContrastItemDetailsPage({
    required this.index,
  });
  final String index;

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
    final animationButtonController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
    final animationEmbroderyController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
    var _stylesList = useState<List<QuickOrderFabricList>>([]);
    var _isStyle = useState<bool>(false);
    var _isButton = useState<bool>(false);
    var _isEmbrodery = useState<bool>(false);
    var isDefaultButton = useState<String>('Default');
    var isDefaultContrast = useState<bool>(true);
    var isAllContrast = useState<bool>(false);
    var selectedFOnt = useState<String>(AppFont.jost);
    var selectedPostion = useState<String>('Left Chest');
    var _selectedButton = useState<int>(-1);
    var _selectedButtonHoles = useState<int>(-1);
    var _selectedButtonThreads = useState<int>(-1);
    var _selectedEmboradaryThreads = useState<int>(-1);
    var _colorsList = useState<List<ButtonThread>>([]);
    var _threadColorsList = useState<List<ThreadColor>>([]);
    var _buttonList = useState<List<Button>>([]);
    var _buttonHole = useState<List<ButtonHole>>([]);
    var _fontsList = useState<List<Font>>([]);
    final _embroiderTex = useTextEditingController();

    useEffect(() {
      BlocProvider.of<QuickOrderBloc>(context)
          .add(QuickOrderContrastGetEvent(context.read<GlobalDataCubit>().loginModel!.user!.storeId!));
      var _p = QuickOrderFormState().order.value.orderProduct![int.parse(index)];
      if (_p.orderProductStyles != null && _p.orderProductStyles!.isNotEmpty) {
        _stylesList.value.clear();
        _stylesList.value = _p.orderProductStyles!
            .map((e) => QuickOrderFabricList(
                  title: e.styleCategory,
                  sytleType: e.styleName,
                  imageUrl: e.styleImage,
                  fabricImgUrl: 'No',
                ))
            .toList();
        _stylesList.notifyListeners();
      }

      return () {};
    }, []);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Contrast',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {
          if (state is QuickOrderContrastState) {
            if (state.colors.data != null &&
                state.colors.data!.buttonThreads != null &&
                state.colors.data!.buttonThreads!.isNotEmpty) {
              _colorsList.value = state.colors.data!.buttonThreads ?? [];
              _colorsList.notifyListeners();
            }
            if (state.threadColors.data != null &&
                state.threadColors.data!.colors != null &&
                state.threadColors.data!.colors!.isNotEmpty) {
              _threadColorsList.value = state.threadColors.data!.colors ?? [];
              _threadColorsList.notifyListeners();
            }
            if (state.buttonList.data != null &&
                state.buttonList.data!.buttons != null &&
                state.buttonList.data!.buttons!.isNotEmpty) {
              _buttonList.value = state.buttonList.data!.buttons ?? [];
              _buttonList.notifyListeners();
            }
            if (state.buttonHoleList.data != null &&
                state.buttonHoleList.data!.buttonHoles != null &&
                state.buttonHoleList.data!.buttonHoles!.isNotEmpty) {
              _buttonHole.value = state.buttonHoleList.data!.buttonHoles ?? [];
              _buttonHole.notifyListeners();
            }
            if (state.fontList.data != null &&
                state.fontList.data!.fonts != null &&
                state.fontList.data!.fonts!.isNotEmpty) {
              _fontsList.value = state.fontList.data!.fonts ?? [];
              _fontsList.notifyListeners();
            }

            if (QuickOrderFormState().order.value.orderProduct![int.parse(index)].orderProductContrast != null &&
                QuickOrderFormState().order.value.orderProduct![int.parse(index)].orderProductContrast!.styleContrast !=
                    null &&
                QuickOrderFormState()
                    .order
                    .value
                    .orderProduct![int.parse(index)]
                    .orderProductContrast!
                    .styleContrast!
                    .isNotEmpty) {
              List<StyleContrast> _s = QuickOrderFormState()
                      .order
                      .value
                      .orderProduct![int.parse(index)]
                      .orderProductContrast!
                      .styleContrast ??
                  [];
              for (var items in _s) {
                var _index = _stylesList.value.indexWhere((e) =>
                    e.sytleType.toString().trim().toLowerCase() == items.styleName.toString().trim().toLowerCase());
                if (_index != -1) {
                  _stylesList.value[_index].fabricImgUrl = items.fabricImage;
                  if (items.stylePostion != "Default") {
                    _stylesList.value[_index].stylePostion =
                        items.stylePostion != null ? items.stylePostion : "Default";

                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('collar')) {
                      _stylesList.value[_index].postionImage = items.stylePostion == "Inner"
                          ? collarContrastVarientList[1].image
                          : collarContrastVarientList[0].image;
                    }
                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('cuff')) {
                      _stylesList.value[_index].postionImage = items.stylePostion == "Inner"
                          ? cuffContrastVarientList[1].image
                          : cuffContrastVarientList[0].image;
                    }
                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('lapel')) {
                      _stylesList.value[_index].postionImage = items.stylePostion == "Flap"
                          ? lapelContrastVarientList[0].image
                          : lapelContrastVarientList[1].image;
                    }

                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('yoke')) {
                      _stylesList.value[_index].postionImage =
                          "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635214516.png";
                    }
                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('placket')) {
                      _stylesList.value[_index].postionImage =
                          "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635155339.png";
                    }
                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('pocket')) {
                      _stylesList.value[_index].postionImage =
                          "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635089062.png";
                    }
                    if (_stylesList.value[_index].title.toString().toLowerCase().contains('sleeve')) {
                      _stylesList.value[_index].postionImage =
                          "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635370255.png";
                    }
                    if ((_stylesList.value[_index].title.toString().toLowerCase().contains('elbow patch'))) {
                      _stylesList.value[_index].postionImage =
                          "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702636421839.png";
                    }
                  }

                  _stylesList.notifyListeners();
                }
              }
            }

            if (QuickOrderFormState().order.value.orderProduct![int.parse(index)].buttons != null &&
                _buttonHole.value.isNotEmpty &&
                _buttonList.value.isNotEmpty &&
                _colorsList.value.isNotEmpty) {
              Buttons _b = QuickOrderFormState().order.value.orderProduct![int.parse(index)].buttons!;
              var _i = _buttonList.value.indexWhere(
                  (e) => e.buttonImage.toString().trim().toLowerCase() == _b.button.toString().trim().toLowerCase());
              _selectedButton.value = _i;
              _selectedButton.notifyListeners();
              isDefaultButton.value = _b.buttonsDefault ?? 'Default';
              isDefaultButton.notifyListeners();
              var _t = _buttonHole.value.indexWhere((e) =>
                  e.buttonHolecode.toString().trim().toLowerCase() == _b.buttonHole.toString().trim().toLowerCase());
              _selectedButtonHoles.value = _t;
              _selectedButtonHoles.notifyListeners();
              if (_b.buttonType == "All") {
                isAllContrast.value = true;
                isAllContrast.notifyListeners();
                isDefaultContrast.value = false;
                isDefaultContrast.notifyListeners();
              } else if (_b.buttonType == "Default") {
                isAllContrast.value = false;
                isAllContrast.notifyListeners();
                isDefaultContrast.value = true;
                isDefaultContrast.notifyListeners();
              } else {
                isAllContrast.value = false;
                isAllContrast.notifyListeners();
                isDefaultContrast.value = false;
                isDefaultContrast.notifyListeners();
              }

              var _c = _colorsList.value.indexWhere((e) =>
                  e.buttonThreadcode.toString().trim().toLowerCase() ==
                  _b.buttonthread.toString().trim().toLowerCase());
              _selectedButtonThreads.value = _c;

              _selectedButtonThreads.notifyListeners();
            }
            if (QuickOrderFormState().order.value.orderProduct![int.parse(index)].embroidery != null &&
                _fontsList.value.isNotEmpty &&
                _threadColorsList.value.isNotEmpty) {
              Embroidery _em = QuickOrderFormState().order.value.orderProduct![int.parse(index)].embroidery!;
              _embroiderTex.text = _em.text ?? '';
              _selectedEmboradaryThreads.value = _threadColorsList.value.indexWhere((element) =>
                  element.colorCode.toString().trim().toLowerCase() == _em.threadColor.toString().trim().toLowerCase());
              _selectedEmboradaryThreads.notifyListeners();
              selectedFOnt.value = _em.font ?? AppFont.jost;
              selectedFOnt.notifyListeners();
              selectedPostion.value = _em.postion ?? 'Left Chest';
              selectedPostion.notifyListeners();
            }
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                child: Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(23.r),
                      border: Border.all(
                        color: Color(0xffCBCBCB),
                      ),
                      color: Colors.white),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 11.w),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Container(
                          width: double.maxFinite,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                flex: 1,
                                child: ReusableImage(
                                  imageUrl: QuickOrderFormState().order.value.orderProduct![int.parse(index)].isSelf
                                      ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].fabricImage
                                      : (QuickOrderFormState()
                                              .order
                                              .value
                                              .orderProduct![int.parse(index)]
                                              .customerOwnFabricImage ??
                                          ''),
                                  reusableImageType: ReusableImageType.Network,
                                  gaplessPlayback: true,
                                  borderRadius: BorderRadius.circular(16.r),
                                  boxFit: BoxFit.cover,
                                  width: 109.w,
                                  height: 109.w,
                                ),
                              ),
                              SizedBox(
                                width: 25.w,
                              ),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 92.w,
                                      decoration: BoxDecoration(
                                          color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                                      child: ReusableText(
                                        textAlign: TextAlign.center,
                                        text:
                                            QuickOrderFormState().order.value.orderProduct![int.parse(index)].category,
                                        fontSize: 16.sp,
                                        color: Colors.white,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ReusableText(
                                      text:
                                          'Fabric Name: ${QuickOrderFormState().order.value.orderProduct![int.parse(index)].fabricName}',
                                      fontSize: 14.sp,
                                      maxLines: 2,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 3.h,
                                    ),
                                    ReusableText(
                                      text:
                                          'Fabric Material ${QuickOrderFormState().order.value.orderProduct![int.parse(index)].fabricMaterial}',
                                      fontSize: 14.sp,
                                      maxLines: 2,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 3.h,
                                    ),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: "Fabric Quantity: ",
                                          maxLines: 1,
                                          fontSize: 14.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        ReusableText(
                                          text:
                                              "${QuickOrderFormState().order.value.orderProduct![int.parse(index)].fabricQuantiy}/${QuickOrderFormState().order.value.orderProduct![int.parse(index)].quanityType}",
                                          maxLines: 1,
                                          fontSize: 14.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 19.h,
                        ),
                        Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            onExpansionChanged: (value) {
                              _isStyle.value = !_isStyle.value;
                              if (_isStyle.value) {
                                animationController.forward();
                              } else {
                                animationController.reverse();
                              }
                            },
                            childrenPadding: EdgeInsets.symmetric(horizontal: 5.w),
                            title: ReusableText(
                              text: "Style Preview",
                              fontSize: 20.sp,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff252836),
                            ),
                            trailing: AnimatedBuilder(
                              animation: animationController,
                              builder: (context, child) => Transform.rotate(
                                angle: animationController.value * 1.6,
                                child: Icon(
                                  Icons.keyboard_arrow_right_outlined,
                                  color: AppColor.pinkText,
                                ),
                              ),
                            ),
                            children: _stylesList.value
                                .where((item) =>
                                    item.title.toString().toLowerCase().contains('fit') == false &&
                                    item.title.toString().toLowerCase().contains('hemline') == false &&
                                    item.title.toString().toLowerCase().contains('back') == false)
                                .map((e) => HookBuilder(builder: (context) {
                                      var _selectedContrast = useState<int>(0);
                                      return Container(
                                        margin: EdgeInsets.symmetric(vertical: 10.h),
                                        child: ProductStyleWithFabricWidget(
                                          title: e.title!,
                                          type: e.sytleType!,
                                          image:
                                              e.stylePostion == "Default" ? (e.imageUrl ?? '') : (e.postionImage ?? ''),
                                          fabricImage: e.fabricImgUrl,
                                          hideClose: true,
                                          onChangeFabric: (fabImg) {
                                            if (fabImg != "No") {
                                              if (e.title.toString().toLowerCase().contains('cuff') ||
                                                  e.title.toString().toLowerCase().contains('collar') ||
                                                  e.title!.toLowerCase().contains('lapel')) {
                                                ReusableDailog(
                                                  context: context,
                                                  barrierDismiss: true,
                                                  elevation: 8,
                                                  child: HookBuilder(builder: (context) {
                                                    var _contrast = useState<int>(_selectedContrast.value);
                                                    var _contrastList = useState<List<ContrastVarientItem>>(
                                                        e.title!.toLowerCase().contains('collar')
                                                            ? collarContrastVarientList
                                                            : e.title!.toLowerCase().contains('cuff')
                                                                ? cuffContrastVarientList
                                                                : e.title!.toLowerCase().contains('lapel')
                                                                    ? lapelContrastVarientList
                                                                    : []);
                                                    return Container(
                                                      width: 340.w,
                                                      height: 463.w,
                                                      child: Column(
                                                        children: [
                                                          Container(
                                                            width: double.maxFinite,
                                                            padding: EdgeInsets.only(
                                                              top: 20.h,
                                                              right: 25.w,
                                                              left: 25.w,
                                                              bottom: 30.h,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(borderRadius: BorderRadius.circular(100)),
                                                            child: Row(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                ReusableText(
                                                                  text: e.title!,
                                                                  fontFamily: AppFont.poppins,
                                                                  fontSize: 20.sp,
                                                                  fontWeight: FontWeight.w700,
                                                                ),
                                                                ReusableCloseIcon(
                                                                  onTap: () {
                                                                    Navigator.pop(context);
                                                                  },
                                                                  iconColor: AppColor.pinkButton,
                                                                  size: 15.sp,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          ListView.separated(
                                                            shrinkWrap: true,
                                                            physics: NeverScrollableScrollPhysics(),
                                                            itemBuilder: (context, index) {
                                                              return GestureDetector(
                                                                onTap: () {
                                                                  _contrast.value = index;
                                                                  _contrast.notifyListeners();
                                                                },
                                                                child: Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal: 20.w, vertical: 20.h),
                                                                  margin: EdgeInsets.only(left: 25.w, right: 25.w),
                                                                  decoration: BoxDecoration(
                                                                      borderRadius: BorderRadius.circular(10.r),
                                                                      border: Border.all(
                                                                        width: 1.w,
                                                                        color: _contrast.value == index
                                                                            ? AppColor.pinkButton
                                                                            : Colors.transparent,
                                                                      )),
                                                                  child: Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                                    children: [
                                                                      Expanded(
                                                                        flex: 4,
                                                                        child: ReusableImage(
                                                                          reusableImageType: ReusableImageType.Network,
                                                                          width: 85.w,
                                                                          height: 85.w,
                                                                          imageUrl: _contrastList.value[index].image,
                                                                          borderRadius: BorderRadius.circular(12.w),
                                                                          boxFit: BoxFit.contain,
                                                                          gaplessPlayback: true,
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        width: 20.w,
                                                                      ),
                                                                      Expanded(
                                                                        flex: 6,
                                                                        child: ReusableText(
                                                                          text: _contrastList.value[index].name,
                                                                          fontSize: 22.sp,
                                                                          fontFamily: AppFont.jost,
                                                                          fontWeight: FontWeight.w500,
                                                                          color: Colors.black.withAlpha(50),
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                            separatorBuilder: (context, index) => SizedBox(
                                                              height: 30.h,
                                                            ),
                                                            itemCount: _contrastList.value.length,
                                                          ),
                                                          SizedBox(
                                                            height: 20.h,
                                                          ),
                                                          ReusableButton(
                                                            onPressed: () {
                                                              int index = _stylesList.value.indexOf(e);
                                                              if (_contrast.value != -1) {
                                                                if (_contrast.value == 0) {
                                                                  _stylesList.value[index].stylePostion = "Both";
                                                                  _stylesList.value[index].postionImage =
                                                                      _contrastList.value[_contrast.value].image;
                                                                } else {
                                                                  _stylesList.value[index].stylePostion = "Inner";
                                                                  _stylesList.value[index].postionImage =
                                                                      _contrastList.value[_contrast.value].image;
                                                                }

                                                                _stylesList.value[index].fabricImgUrl = fabImg;
                                                                _stylesList.notifyListeners();
                                                                _selectedContrast.value = _contrast.value;
                                                                _selectedContrast.notifyListeners();
                                                              }
                                                              Navigator.pop(context);
                                                            },
                                                            text: 'Save',
                                                            width: 137.w,
                                                            hight: 52.w,
                                                            fontFamily: AppFont.jost,
                                                            fontSize: 17.sp,
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                          SizedBox(
                                                            height: 20.h,
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }),
                                                ).simple();
                                              } else {
                                                int index = _stylesList.value.indexOf(e);
                                                if (e.title.toString().toLowerCase().contains('yoke')) {
                                                  _stylesList.value[index].postionImage =
                                                      "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635214516.png";
                                                  _stylesList.value[index].stylePostion = "Both";
                                                }
                                                if (e.title.toString().toLowerCase().contains('placket')) {
                                                  _stylesList.value[index].postionImage =
                                                      "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635155339.png";
                                                  _stylesList.value[index].stylePostion = "Both";
                                                }
                                                if (e.title.toString().toLowerCase().contains('pocket')) {
                                                  _stylesList.value[index].postionImage =
                                                      "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635089062.png";
                                                  _stylesList.value[index].stylePostion = "Both";
                                                }
                                                if (e.title.toString().toLowerCase().contains('sleeve')) {
                                                  _stylesList.value[index].postionImage =
                                                      "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702635370255.png";
                                                  _stylesList.value[index].stylePostion = "Both";
                                                }
                                                if ((e.title.toString().toLowerCase().contains('elbow patch'))) {
                                                  _stylesList.value[index].postionImage =
                                                      "https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702636421839.png";
                                                  _stylesList.value[index].stylePostion = "Both";
                                                }
                                                _stylesList.value[index].fabricImgUrl = fabImg;
                                                _stylesList.notifyListeners();
                                              }
                                            }
                                          },
                                          onRemove: () {
                                            int index = _stylesList.value.indexOf(e);
                                            _stylesList.value.removeAt(index);
                                          },
                                        ),
                                      );
                                    }))
                                .toList(),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            onExpansionChanged: (value) {
                              _isButton.value = !_isButton.value;
                              if (_isButton.value) {
                                animationButtonController.forward();
                              } else {
                                animationButtonController.reverse();
                              }
                            },
                            childrenPadding: EdgeInsets.symmetric(horizontal: 16.w),
                            title: ReusableText(
                              text: "Buttons",
                              fontSize: 20.sp,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff252836),
                            ),
                            trailing: AnimatedBuilder(
                              animation: animationButtonController,
                              builder: (context, child) => Transform.rotate(
                                angle: animationButtonController.value * 1.6,
                                child: Icon(
                                  Icons.keyboard_arrow_right_outlined,
                                  color: AppColor.pinkText,
                                ),
                              ),
                            ),
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      isDefaultButton.value = 'Default';
                                    },
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: 120.w,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              ReusableImage(
                                                assetsImageName: PngImages.default_button,
                                                reusableImageType: ReusableImageType.Assets,
                                                boxFit: BoxFit.cover,
                                                width: 60.w,
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              ReusableText(
                                                text: "By Default",
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                color: isDefaultButton.value != 'Default'
                                                    ? Color(0xff8c8c8c)
                                                    : AppColor.pinkButton,
                                                fontWeight: FontWeight.w400,
                                              )
                                            ],
                                          ),
                                        ),
                                        Positioned(
                                          top: 5,
                                          left: 5,
                                          child: isDefaultButton.value == 'Default'
                                              ? ReusableSvg(
                                                  imageName: SvgImages.checked_radio,
                                                )
                                              : SizedBox(
                                                  width: 10.w,
                                                ),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20.w,
                                  ),
                                  _buttonList.value.isNotEmpty
                                      ? GestureDetector(
                                          onTap: () {
                                            isDefaultButton.value = 'Custom';
                                          },
                                          child: Stack(
                                            children: [
                                              Container(
                                                width: 100.w,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    ReusableImage(
                                                      assetsImageName: PngImages.custom_button,
                                                      reusableImageType: ReusableImageType.Assets,
                                                      boxFit: BoxFit.cover,
                                                      width: 60.w,
                                                    ),
                                                    SizedBox(
                                                      height: 10.h,
                                                    ),
                                                    ReusableText(
                                                      text: "Custom (+4₹)",
                                                      fontSize: 14.sp,
                                                      fontFamily: AppFont.poppins,
                                                      color: isDefaultButton.value == 'Default'
                                                          ? Color(0xff8c8c8c)
                                                          : AppColor.pinkButton,
                                                      fontWeight: FontWeight.w400,
                                                    )
                                                  ],
                                                ),
                                              ),
                                              Positioned(
                                                top: 5,
                                                left: 5,
                                                child: isDefaultButton.value != 'Default'
                                                    ? ReusableSvg(
                                                        imageName: SvgImages.checked_radio,
                                                      )
                                                    : SizedBox(
                                                        width: 10.w,
                                                      ),
                                              )
                                            ],
                                          ),
                                        )
                                      : SizedBox(
                                          width: 100.w,
                                        ),
                                ],
                              ),
                              SizedBox(
                                height: isDefaultButton.value != 'Default' ? 20.h : 0,
                              ),
                              isDefaultButton.value != 'Default'
                                  ? Container(
                                      width: double.maxFinite,
                                      child: GridView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: _buttonList.value.length,
                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 4,
                                          crossAxisSpacing: 10.w,
                                          mainAxisSpacing: 10.h,
                                        ),
                                        itemBuilder: (context, index) {
                                          return Stack(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  _selectedButton.value = index;
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.all(6.w),
                                                  child: ReusableImage(
                                                    imageUrl: _buttonList.value[index].buttonImage,
                                                    reusableImageType: ReusableImageType.Network,
                                                    gaplessPlayback: true,
                                                    boxFit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              _selectedButton.value == index
                                                  ? Positioned(
                                                      top: 5.h,
                                                      left: 5.w,
                                                      child: ReusableSvg(
                                                        imageName: SvgImages.checked_radio,
                                                      ))
                                                  : SizedBox.shrink(),
                                            ],
                                          );
                                        },
                                      ),
                                    )
                                  : SizedBox.shrink(),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Button Contrast",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: GestureDetector(
                                        onTap: () {
                                          isDefaultContrast.value = true;
                                          isAllContrast.value = false;
                                        },
                                        child: Stack(
                                          children: [
                                            Container(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  ReusableImage(
                                                    assetsImageName: PngImages.default_contrast,
                                                    reusableImageType: ReusableImageType.Assets,
                                                    boxFit: BoxFit.cover,
                                                    width: 60.w,
                                                  ),
                                                  SizedBox(
                                                    height: 10.h,
                                                  ),
                                                  ReusableText(
                                                    text: "By Default",
                                                    fontSize: 12.sp,
                                                    fontFamily: AppFont.poppins,
                                                    color: !isDefaultContrast.value
                                                        ? Color(0xff8c8c8c)
                                                        : AppColor.pinkButton,
                                                    fontWeight: FontWeight.w400,
                                                  )
                                                ],
                                              ),
                                            ),
                                            Positioned(
                                              top: 5,
                                              left: 5,
                                              child: isDefaultContrast.value
                                                  ? ReusableSvg(
                                                      imageName: SvgImages.checked_radio,
                                                    )
                                                  : SizedBox(
                                                      width: 10.w,
                                                    ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: _buttonHole.value.isNotEmpty
                                          ? GestureDetector(
                                              onTap: () {
                                                isDefaultContrast.value = false;
                                                isAllContrast.value = true;
                                              },
                                              child: Stack(
                                                children: [
                                                  Container(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        ReusableImage(
                                                          assetsImageName: PngImages.all_shirt,
                                                          reusableImageType: ReusableImageType.Assets,
                                                          boxFit: BoxFit.cover,
                                                          width: 60.w,
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        ReusableText(
                                                          text: "All(+4₹)",
                                                          fontSize: 12.sp,
                                                          fontFamily: AppFont.poppins,
                                                          color: (!isDefaultContrast.value && !isAllContrast.value) ||
                                                                  (isDefaultContrast.value && !isAllContrast.value)
                                                              ? Color(0xff8c8c8c)
                                                              : AppColor.pinkButton,
                                                          fontWeight: FontWeight.w400,
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 5,
                                                    left: 5,
                                                    child: !isDefaultContrast.value && isAllContrast.value
                                                        ? ReusableSvg(
                                                            imageName: SvgImages.checked_radio,
                                                          )
                                                        : SizedBox(
                                                            width: 10.w,
                                                          ),
                                                  )
                                                ],
                                              ),
                                            )
                                          : SizedBox.shrink(),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    _buttonHole.value.isNotEmpty
                                        ? GestureDetector(
                                            onTap: () {
                                              isDefaultContrast.value = false;
                                              isAllContrast.value = false;
                                            },
                                            child: Stack(
                                              children: [
                                                Container(
                                                  width: 120.w,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      ReusableImage(
                                                        assetsImageName: PngImages.only_cuffs,
                                                        reusableImageType: ReusableImageType.Assets,
                                                        boxFit: BoxFit.cover,
                                                        width: 60.w,
                                                      ),
                                                      SizedBox(
                                                        height: 10.h,
                                                      ),
                                                      ReusableText(
                                                        text: "Only Cuffs(+4₹)",
                                                        fontSize: 12.sp,
                                                        fontFamily: AppFont.poppins,
                                                        color: (!isDefaultContrast.value && isAllContrast.value) ||
                                                                (isDefaultContrast.value && !isAllContrast.value)
                                                            ? Color(0xff8c8c8c)
                                                            : AppColor.pinkButton,
                                                        fontWeight: FontWeight.w400,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                Positioned(
                                                  top: 5,
                                                  left: 5,
                                                  child: !isDefaultContrast.value && !isAllContrast.value
                                                      ? ReusableSvg(
                                                          imageName: SvgImages.checked_radio,
                                                        )
                                                      : SizedBox.shrink(),
                                                ),
                                              ],
                                            ),
                                          )
                                        : SizedBox.shrink(),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: !isDefaultContrast.value ? 20.h : 0,
                              ),
                              !isDefaultContrast.value && _buttonHole.value.isNotEmpty
                                  ? Column(
                                      children: [
                                        Container(
                                          width: double.maxFinite,
                                          alignment: Alignment.topLeft,
                                          child: ReusableText(
                                            text: "Button Holes",
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: AppFont.poppins,
                                            color: Color(0xff606060),
                                          ),
                                        ),
                                        Container(
                                          width: double.maxFinite,
                                          child: GridView.builder(
                                            shrinkWrap: true,
                                            physics: NeverScrollableScrollPhysics(),
                                            itemCount: _buttonHole.value.length,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 4,
                                              crossAxisSpacing: 10.w,
                                              mainAxisSpacing: 10.w,
                                            ),
                                            itemBuilder: (context, index) {
                                              return Stack(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      _selectedButtonHoles.value = index;
                                                    },
                                                    child: Container(
                                                      height: 55.w,
                                                      child: Stack(
                                                        children: [
                                                          Container(
                                                            height: 55.w,
                                                            width: double.maxFinite,
                                                            alignment: Alignment.center,
                                                            child: Container(
                                                              height: 13.h,
                                                              width: double.maxFinite,
                                                              decoration: BoxDecoration(
                                                                  color: Color(int.parse(_buttonHole
                                                                      .value[index].buttonHolecode
                                                                      .toString()
                                                                      .replaceAll("#", "0xff"))),
                                                                  borderRadius: BorderRadius.circular(16.w)),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: double.maxFinite,
                                                            alignment: Alignment.center,
                                                            child: Container(
                                                              width: 42.w,
                                                              height: 42.w,
                                                              alignment: Alignment.center,
                                                              child: _buildButton(
                                                                Colors.black,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  _selectedButtonHoles.value == index
                                                      ? Positioned(
                                                          top: 3.h,
                                                          left: 5.w,
                                                          child: ReusableSvg(
                                                            imageName: SvgImages.checked_radio,
                                                          ))
                                                      : SizedBox.shrink(),
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Container(
                                          width: double.maxFinite,
                                          alignment: Alignment.topLeft,
                                          child: ReusableText(
                                            text: "Button Threads",
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: AppFont.poppins,
                                            color: Color(0xff606060),
                                          ),
                                        ),
                                        Container(
                                          width: double.maxFinite,
                                          child: GridView.builder(
                                            shrinkWrap: true,
                                            physics: NeverScrollableScrollPhysics(),
                                            itemCount: _colorsList.value.length,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 4,
                                              crossAxisSpacing: 10.w,
                                              mainAxisSpacing: 10.w,
                                            ),
                                            itemBuilder: (context, index) {
                                              return Stack(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      _selectedButtonThreads.value = index;
                                                    },
                                                    child: Container(
                                                      padding: EdgeInsets.all(6.w),
                                                      child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(10.r),
                                                        child: Container(
                                                          width: 50.w,
                                                          height: 50.w,
                                                          decoration: BoxDecoration(
                                                            image: DecorationImage(
                                                              image: AssetImage("assets/images/thread_base.png"),
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                          child: ColoredBox(
                                                            color: Color(int.parse(
                                                                    "${_colorsList.value[index].buttonThreadcode?.replaceAll("#", "0xff")}"))
                                                                .withValues(alpha: 0.7),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  _selectedButtonThreads.value == index
                                                      ? Positioned(
                                                          top: 0.h,
                                                          left: 1.w,
                                                          child: ReusableSvg(
                                                            imageName: SvgImages.checked_radio,
                                                          ))
                                                      : SizedBox.shrink(),
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    )
                                  : SizedBox.shrink(),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            onExpansionChanged: (value) {
                              _isEmbrodery.value = !_isEmbrodery.value;
                              if (_isEmbrodery.value) {
                                animationEmbroderyController.forward();
                              } else {
                                animationEmbroderyController.reverse();
                              }
                            },
                            childrenPadding: EdgeInsets.symmetric(horizontal: 10.w),
                            title: ReusableText(
                              text: "Embroidery Text",
                              fontSize: 20.sp,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff252836),
                            ),
                            trailing: AnimatedBuilder(
                              animation: animationEmbroderyController,
                              builder: (context, child) => Transform.rotate(
                                angle: animationEmbroderyController.value * 1.6,
                                child: Icon(
                                  Icons.keyboard_arrow_right_outlined,
                                  color: AppColor.pinkText,
                                ),
                              ),
                            ),
                            children: [
                              ReusableTextField(
                                hintText: "Your Text",
                                controller: _embroiderTex,
                                textFormFiledHeight: 52.w,
                                textAlignVertical: TextAlignVertical.center,
                                textStyle: TextStyle(
                                  color: Colors.black,
                                  fontFamily: selectedFOnt.value,
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                hintStyle: TextStyle(
                                  color: Colors.black.withAlpha(50),
                                  fontFamily: selectedFOnt.value,
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                enableBorderColor: Colors.black.withAlpha(60),
                                disabledBorderColor: Colors.black.withAlpha(60),
                                color: Colors.black.withAlpha(60),
                                boderRadius: 10.w,
                                focusedBorderColor: AppColor.pinkButton,
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Font",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                ),
                              ),
                              Container(
                                width: double.maxFinite,
                                child: _fontsList.value.isNotEmpty
                                    ? GridView.builder(
                                        shrinkWrap: true,
                                        itemCount: _fontsList.value.length,
                                        physics: NeverScrollableScrollPhysics(),
                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          crossAxisSpacing: 10.w,
                                          mainAxisSpacing: 10.w,
                                          mainAxisExtent: 55,
                                        ),
                                        itemBuilder: (context, index) {
                                          return Container(
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Checkbox(
                                                  value: _fontsList.value[index].fontCode == selectedFOnt.value,
                                                  activeColor: AppColor.pinkButton,
                                                  shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(6.r),
                                                      side: BorderSide(
                                                        width: 0.5.w,
                                                        color: AppColor.pinkButton,
                                                      )),
                                                  onChanged: (value) {
                                                    selectedFOnt.value = _fontsList.value[index].fontCode!;
                                                  },
                                                ),
                                                ReusableText(
                                                  text: "Abc",
                                                  fontSize: 42.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: _fontsList.value[index].fontCode,
                                                  color: Colors.black,
                                                )
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                    : ReusableText(
                                        text: "No Fonts Available",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w300,
                                        fontFamily: AppFont.poppins,
                                        color: Colors.black,
                                      ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Thread Color:",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                child: _threadColorsList.value.isNotEmpty
                                    ? GridView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: _threadColorsList.value.length,
                                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 4,
                                          crossAxisSpacing: 10.w,
                                          mainAxisSpacing: 10.w,
                                        ),
                                        itemBuilder: (context, index) {
                                          return Stack(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  _selectedEmboradaryThreads.value = index;
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.all(6.w),
                                                  child: ClipRRect(
                                                    borderRadius: BorderRadius.circular(10.r),
                                                    child: Container(
                                                      width: 50.w,
                                                      height: 50.w,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          image: AssetImage("assets/images/thread_base.png"),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      child: ColoredBox(
                                                        color: Color(int.parse(
                                                                "${_threadColorsList.value[index].colorCode?.replaceAll("#", "0xff")}"))
                                                            .withValues(alpha: 0.7),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              _selectedEmboradaryThreads.value == index
                                                  ? Positioned(
                                                      top: 5.h,
                                                      left: 5.w,
                                                      child: ReusableSvg(
                                                        imageName: SvgImages.checked_radio,
                                                      ),
                                                    )
                                                  : SizedBox.shrink(),
                                            ],
                                          );
                                        },
                                      )
                                    : ReusableText(
                                        text: "No Emborider Thread Color Available",
                                        fontSize: 14.sp,
                                        maxLines: 2,
                                        fontWeight: FontWeight.w300,
                                        fontFamily: AppFont.poppins,
                                        color: Colors.black,
                                      ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Position",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  itemCount: postions.length,
                                  physics: NeverScrollableScrollPhysics(),
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 0.w,
                                    mainAxisSpacing: 10.w,
                                    mainAxisExtent: 30,
                                  ),
                                  itemBuilder: (context, index) {
                                    return Container(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Checkbox(
                                            value: postions[index] == selectedPostion.value,
                                            activeColor: AppColor.pinkButton,
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(6.r),
                                                side: BorderSide(
                                                  width: 0.5.w,
                                                  color: AppColor.pinkButton,
                                                )),
                                            onChanged: (value) {
                                              selectedPostion.value = postions[index];
                                            },
                                          ),
                                          ReusableText(
                                            text: postions[index],
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: AppFont.poppins,
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                        ReusableButton(
                          width: 161.w,
                          onPressed: () {
                            if (_stylesList.value.isNotEmpty) {
                              BlocProvider.of<QuickOrderBloc>(context).add(
                                QuickOrderContrastSaveEvent(
                                  contrast: QuickOrderContrastAdd(
                                    customerId: QuickOrderFormState().order.value.orderCustomer!.id!,
                                    products: [
                                      Product(
                                        productId: QuickOrderFormState().order.value.orderProduct![int.parse(index)].id,
                                        name: QuickOrderFormState()
                                            .order
                                            .value
                                            .orderProduct![int.parse(index)]
                                            .productName,
                                        categories: _stylesList.value
                                            .map(
                                              (e) => ProductCategory(name: e.title, styles: [
                                                Style(
                                                  styleFabricImage: e.fabricImgUrl,
                                                  styleImage: e.imageUrl,
                                                  styleName: e.sytleType,
                                                  stylePostion: e.stylePostion,
                                                )
                                              ]),
                                            )
                                            .toList(),
                                        allContrast: isAllContrast.value ? 'true' : 'false',
                                        buttonHoles: _selectedButtonHoles.value != -1
                                            ? _buttonHole.value[_selectedButtonHoles.value].buttonHolecode
                                            : '',
                                        buttonThreads: _selectedButtonThreads.value != -1
                                            ? _colorsList.value[_selectedButtonThreads.value].buttonThreadcode
                                            : '',
                                        embroideryFonts: selectedFOnt.value,
                                        embroideryText: _embroiderTex.text,
                                        embroideryThreadColor: _selectedEmboradaryThreads.value != -1
                                            ? _threadColorsList.value[_selectedEmboradaryThreads.value].colorCode
                                            : '',
                                        customButton: isDefaultButton.value == false && _selectedButton.value != -1
                                            ? _buttonList.value[_selectedButton.value].buttonImage
                                            : '',
                                        defaultButton: isDefaultButton.value == true ? 'true' : 'false',
                                        defaultButtonContrast: isDefaultContrast.value ? 'true' : 'false',
                                        embroideryThreadPosition: selectedPostion.value,
                                        onlyCuffsContrast:
                                            isDefaultContrast.value == false && isAllContrast.value == false
                                                ? 'true'
                                                : 'false',
                                      )
                                    ],
                                    storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId,
                                  ),
                                ),
                              );
                            }
                          },
                          text: 'Save',
                          isLoading: _stylesList.value.isNotEmpty && state is QuickOrderLoadingState,
                          loadingColorRightDot: AppColor.white,
                          loadingColorLeftDot: AppColor.white,
                          isBoxDecoration: false,
                        ),
                        SizedBox(
                          height: 40.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildButton(Color colr) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              width: 6.w,
              color: Colors.black,
            ),
            borderRadius: BorderRadius.circular(
              100.r,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.r),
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
                    padding: EdgeInsets.all(1.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(1.w),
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
          width: 42.w,
          height: 42.w,
          child: Center(
            child: Transform.rotate(
              angle: 2.4,
              child: Container(
                width: 3.w,
                height: 12.w,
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
          width: 42.w,
          height: 42.w,
          child: Center(
            child: Transform.rotate(
              angle: 3.9,
              child: Container(
                width: 3.w,
                height: 12.w,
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
