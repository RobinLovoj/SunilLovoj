import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_request.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/quick_order_setup/presentation/product_setup/product_style_tree_view.dart';
import 'package:lovoj/quick_order_setup/widget/style_add_dailoge.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class QuickOrderSetupAdd extends HookWidget with ValidationMixin {
  QuickOrderSetupAdd({
    this.isEdit = false,
    this.data,
  });
  final bool isEdit;
  final QuickOrderSetupProductRequest? data;

  @override
  Widget build(BuildContext context) {
    final _produtNameController = useTextEditingController();
    // final _produtNumberController = useTextEditingController();
    final _formKey = useFormKey();
    var _formData = useState<QuickOrderSetupProductRequest>(QuickOrderSetupProductRequest(
      isOwn: true,
      name: '',
      productImage: '',
      gender: Gender(name: 'Men', categories: [Category(name: 'Shirt', subcategories: [])]),
    ));
    final tablet = useListenable(isTablet);
    useEffect(() {
      if (isEdit && data != null) {
        _formData.value = data!;
        _produtNameController.text = data!.name!;
        _formData.notifyListeners();
      }
      return () {};
    }, []);

    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Add Your Own Product",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 16.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(
          onPress: () {
            BlocProvider.of<QuickOrderSetupBloc>(context).add(
              QuickOrderSetupGetProductEvent(
                storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '',
                own: true,
              ),
            );
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRouteName.defaultRoute);
            }
          },
        ),
        actions: [
          GestureDetector(
            onTap: () {
              // Back To Setting
              context.pop();
              context.pop();

              BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
            },
            child: Container(
              width: tablet.value ? 22.w : 16.w,
              height: tablet.value ? 22.h : 16.h,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
          GestureDetector(
            onTap: () {
              // Back To Setting
              context.pop();
              context.pop();
            },
            child: Container(
              width: tablet.value ? 22.w : 16.w,
              height: tablet.value ? 22.h : 16.h,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
        child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
            listener: (context, state) {
              if (state is QuickOrderSetupImageUploadedState && state.isProductImage) {
                _formData.value.productImage = state.imageUrl;
                _formData.notifyListeners();
              }
            },
            builder: (context, state) => SingleChildScrollView(
                  primary: true,
                  child: Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 20.h,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableTextField(
                            isLabelExcluded: true,
                            controller: _produtNameController,
                            validator: (p0) => isEmptyText(text: p0),
                            excludedLabelText: 'Product Name',
                            excludedLabelStyle: TextStyle(
                              fontSize: 16.sp,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                            ),
                            isRequired: true,
                            readOnly: isEdit,
                            boderRadius: 6.w,
                            hintText: 'Enter Product Name',
                            hintColor: Color(0xff747474),
                            focusedBorderColor: AppColor.pinkButton,
                            enableBorderColor: Colors.black.withAlpha(30),
                            disabledBorderColor: Colors.black.withAlpha(30),
                            onChanged: (value) {
                              _formData.value.name = value;
                              _formData.value.gender!.categories![0].name = value;
                              _formData.notifyListeners();
                            },
                          ),
                          // SizedBox(
                          //   height: 20.h,
                          // ),
                          // ReusableTextField(
                          //   isLabelExcluded: true,
                          //   controller: _produtNumberController,
                          //   validator: (p0) => isEmptyText(text: p0),
                          //   excludedLabelText: 'Product ID',
                          //   isRequired: true,
                          //   readOnly: isEdit,
                          //   boderRadius: 6.w,
                          //   hintText: 'Enter Product ID',
                          //   hintColor: Color(0xff747474),
                          //   focusedBorderColor: AppColor.pinkButton,
                          //   enableBorderColor: Colors.black.withAlpha(30),
                          //   disabledBorderColor: Colors.black.withAlpha(30),
                          //   onChanged: (value) {
                          //     _formData.value.productNumber = value;
                          //     _formData.notifyListeners();
                          //   },
                          // ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Row(
                            children: [
                              ReusableText(
                                text: "Product Image ",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                              ReusableText(
                                text: "*",
                                textStyle: TextStyle(
                                  fontSize: ScreenUtil().setSp(14),
                                  color: Color(0xffc80404),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Center(
                            child: Container(
                              width: tablet.value ? 530.w : 340.w,
                              height: tablet.value ? 410.w : 310.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6.w),
                                border: Border.all(
                                  width: 0.8.w,
                                  color: Colors.black.withAlpha(30),
                                ),
                              ),
                              child: state is QuickOrderSetupImageUploadingState
                                  ? Center(
                                      child: CircularProgressIndicator(
                                        color: AppColor.pinkButton,
                                      ),
                                    )
                                  : _formData.value.productImage!.isEmpty
                                      ? GestureDetector(
                                          onTap: () {
                                            ReusableImagePicker().imagePicker(context: context).then((file) {
                                              if (file != null) {
                                                BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                                  QuickOrderSetupImageUploadEvent(
                                                    file: file,
                                                    isProduct: true,
                                                    isSubProduct: false,
                                                  ),
                                                );
                                              }
                                            });
                                          },
                                          child: Center(
                                            child: ReusableSvg(
                                              imageName: SvgImages.camera,
                                              width: 72.w,
                                              height: 72.h,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        )
                                      : Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(6.w),
                                              child: ReusableImage(
                                                imageUrl: _formData.value.productImage,
                                                reusableImageType: ReusableImageType.Network,
                                                boxFit: BoxFit.cover,
                                                width: 340.w,
                                                gaplessPlayback: true,
                                                height: 310.w,
                                              ),
                                            ),
                                            Positioned(
                                                top: 5,
                                                right: 5,
                                                child: ReusableCloseIcon(
                                                  onTap: () {
                                                    _formData.value.productImage = '';
                                                    _formData.notifyListeners();
                                                  },
                                                ))
                                          ],
                                        ),
                            ),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  ReusableText(
                                    text: "Gender",
                                    overflow: TextOverflow.ellipsis,
                                    textStyle: TextStyle(
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                  ReusableText(
                                    text: "*",
                                    textStyle: TextStyle(
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      color: Color(0xffc80404),
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              PopOverDropDown(
                                items: <String>['Men', 'Women', 'Both']
                                    .map(
                                      (e) => PopOverMenuItem(value: e, title: e),
                                    )
                                    .toList(),
                                selectedColor: AppColor.pinkButton,
                                selectedTextColor: Colors.white,
                                itemHeight: 55.h,
                                hintText: 'Select Gender',
                                borderDecoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(6.w),
                                    border: Border.all(
                                      width: 1.w,
                                      color: Colors.black.withAlpha(30),
                                    )),
                                value: _formData.value.gender!.name!,
                                textColor: Colors.black,
                                onChange: (value) {
                                  _formData.value.gender!.name = value;
                                  _formData.notifyListeners();
                                },
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          ReusableText(
                            text: "Style Details",
                            fontSize: tablet.value ? 18.sp : 16.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableButton(
                                isBoxDecoration: true,
                                text: '+ Add New Style',
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFont.poppins,
                                boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                width: 190.w,
                                fontSize: 16.sp,
                                loadingColorRightDot: AppColor.white,
                                loadingColorLeftDot: AppColor.white,
                                elevation: WidgetStatePropertyAll(0),
                                onPressed: () {
                                  ReusableStyleAdd(
                                    context: context,
                                    imageitle: 'Add New Style',
                                    lable: 'Style Name',
                                    hinttext: 'Style Name',
                                    styleLength: _formData.value.gender!.categories![0].subcategories!.length,
                                    onSave: (form) {
                                      if (form.name!.isNotEmpty &&
                                          form.subCatImage!.isNotEmpty &&
                                          form.subCatNumber!.isNotEmpty) {
                                        _formData.value.gender!.categories![0].subcategories!.add(
                                          Subcategory(
                                            name: form.name,
                                            styles: [],
                                            subCatImage: form.subCatImage,
                                            subCatNumber: form.subCatNumber,
                                          ),
                                        );
                                        _formData.notifyListeners();
                                      }
                                    },
                                  ).show();
                                },
                              ),
                              ReusableButton(
                                isBoxDecoration: true,
                                buttonBackgroundColor: Colors.white,
                                boxShadowColor: Color.fromARGB(30, 246, 3, 208),
                                textColor: AppColor.pinkButton,
                                elevation: WidgetStatePropertyAll(0),
                                onPressed: () {
                                  if (_formData.value.gender!.categories![0].subcategories != null &&
                                      _formData.value.gender!.categories![0].subcategories!.isNotEmpty) {
                                    Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => LibraryProductStyleTree(
                                          _formData.value.gender!.categories![0].subcategories!
                                              .map((e) => ProductSubcategory.fromJson(e.toJson()))
                                              .toList(),
                                          _formData.value.gender!.categories![0].name ?? ''),
                                    ));
                                  } else {
                                    ReusableSnackbar(message: "No Style Added Yet").showSnackMessage();
                                  }
                                },
                                width: 137.w,
                                text: 'Tree View',
                              )
                            ],
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return HookBuilder(
                                builder: (context) {
                                  final _textController = useTextEditingController(
                                      text: '"${_formData.value.gender!.categories![0].subcategories![index].name}"');
                                  var _isReadOnly = useState<bool>(true);

                                  return Container(
                                    width: double.maxFinite,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15.w),
                                      color: Colors.white,
                                      border: Border.all(
                                        width: 1.w,
                                        color: Color(0xffe8e6ea),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 60,
                                          offset: Offset(0, 4),
                                          color: Colors.grey.withAlpha(60),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: double.maxFinite,
                                          padding: EdgeInsets.only(
                                            left: 15.w,
                                            right: 15.w,
                                            top: 10.h,
                                          ),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(15.w),
                                                topRight: Radius.circular(15.w),
                                                bottomLeft: Radius.zero,
                                                bottomRight: Radius.zero,
                                              ),
                                              color: Colors.black),
                                          child: ReusableTextField(
                                            controller: _textController,
                                            readOnly: _isReadOnly.value,
                                            fillColor: Colors.transparent,
                                            enableBorderColor: Colors.transparent,
                                            disabledBorderColor: Colors.transparent,
                                            focusedBorderColor: Colors.transparent,
                                            textStyle: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontFamily: AppFont.poppins,
                                              fontSize: 16.sp,
                                              color: AppColor.pinkButton,
                                            ),
                                            cursorColor: Colors.white,
                                            prefixIcon: Container(
                                              height: 40.h,
                                              width: 60.w,
                                              child: Center(
                                                child: ReusableText(
                                                  text: "Styles",
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: AppFont.poppins,
                                                  fontSize: tablet.value ? 18.sp : 16.sp,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            suffixIcon: Container(
                                              width: 60.w,
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                children: [
                                                  ReusableSvg(
                                                    imageName: SvgImages.delete,
                                                    width: tablet.value ? 28.w : 24.w,
                                                    height: tablet.value ? 28.h : 24.h,
                                                    fit: BoxFit.contain,
                                                    color: Color(0xffADAFBB),
                                                    onTap: () {
                                                      _formData.value.gender!.categories![0].subcategories!
                                                          .removeAt(index);
                                                      _formData.notifyListeners();
                                                    },
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      _isReadOnly.value = !_isReadOnly.value;
                                                      _isReadOnly.notifyListeners();
                                                      if (_isReadOnly.value) {
                                                        _formData.value.gender!.categories![0].subcategories![index]
                                                            .name = _textController.text;
                                                        _textController.text = '"${_textController.text}"';
                                                        _formData.notifyListeners();
                                                      } else {
                                                        _textController.text =
                                                            '${_formData.value.gender!.categories![0].subcategories![index].name}';
                                                      }
                                                    },
                                                    child: Icon(
                                                      _isReadOnly.value ? Icons.border_color_outlined : Icons.check,
                                                      color: Colors.white,
                                                      size: tablet.value ? 24.sp : 20.sp,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              ReusableText(
                                                text: "SubStyles",
                                                fontSize: tablet.value ? 18.sp : 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xff636363),
                                              ),
                                              ReusableText(
                                                text:
                                                    "${_formData.value.gender!.categories![0].subcategories![index].styles?.length ?? 0}",
                                                fontSize: tablet.value ? 18.sp : 16.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xff636363),
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.h,
                                        ),
                                        ListView.separated(
                                          shrinkWrap: true,
                                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                                          physics: NeverScrollableScrollPhysics(),
                                          itemBuilder: (context, styleindex) {
                                            var item = _formData
                                                .value.gender!.categories![0].subcategories![index].styles![styleindex];
                                            return Container(
                                              width: double.maxFinite,
                                              padding: EdgeInsets.symmetric(vertical: 5.h),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(
                                                  15.w,
                                                ),
                                              ),
                                              child: Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      ReusableDailog(
                                                          context: context,
                                                          alertTitle: ReusableText(
                                                            text: "Set Default",
                                                            fontSize: tablet.value ? 18.sp : 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                          ),
                                                          alertContent: ReusableText(
                                                            text: "Are you sure you want set this Style as Default",
                                                            fontSize: tablet.value ? 16.sp : 14.sp,
                                                            fontWeight: FontWeight.w400,
                                                            fontFamily: AppFont.poppins,
                                                            maxLines: 4,
                                                          ),
                                                          contentPadding:
                                                              EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                                                          alertActions: [
                                                            ReusableButton(
                                                              width: 80.w,
                                                              hight: 55.h,
                                                              onPressed: () {
                                                                _formData.value.gender!.categories![0]
                                                                    .subcategories![index].styles!
                                                                    .forEach((element) {
                                                                  element.flag = false;
                                                                });
                                                                _formData
                                                                    .value
                                                                    .gender!
                                                                    .categories![0]
                                                                    .subcategories![index]
                                                                    .styles![styleindex]
                                                                    .flag = true;
                                                                _formData.notifyListeners();
                                                                Navigator.pop(context);
                                                              },
                                                              text: "Yes",
                                                            ),
                                                            ReusableButton(
                                                              width: 80.w,
                                                              hight: 55.h,
                                                              buttonBackgroundColor: Colors.white,
                                                              borderSideColor: AppColor.pinkButton,
                                                              textColor: AppColor.pinkButton,
                                                              onPressed: () {
                                                                Navigator.pop(context);
                                                              },
                                                              text: "No",
                                                            )
                                                          ]).alert();
                                                    },
                                                    child: Stack(
                                                      children: [
                                                        Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(10.w),
                                                            border: Border.all(
                                                              width: item.flag == false ? 0.5.w : 1.w,
                                                              color: item.flag == false
                                                                  ? Colors.grey.withValues(alpha: 0.1)
                                                                  : AppColor.pinkButton.withValues(alpha: 0.6),
                                                            ),
                                                          ),
                                                          child: ReusableImage(
                                                            reusableImageType: ReusableImageType.Network,
                                                            imageUrl: item.styleImage,
                                                            boxFit: BoxFit.contain,
                                                            borderRadius: BorderRadius.circular(10.w),
                                                            gaplessPlayback: true,
                                                            width: tablet.value ? 78.w : 60.w,
                                                            height: tablet.value ? 80.h : 55.h,
                                                          ),
                                                        ),
                                                        item.flag == true
                                                            ? Positioned(
                                                                top: 0,
                                                                right: 0,
                                                                child: ReusableSvg(
                                                                  imageName: SvgImages.done,
                                                                  width: 24.w,
                                                                  height: 24.h,
                                                                  fit: BoxFit.contain,
                                                                ),
                                                              )
                                                            : SizedBox.shrink(),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 10.w,
                                                  ),
                                                  Expanded(
                                                    flex: 6,
                                                    child: ReusableText(
                                                      text: item.catStyleName ?? 'Style Category 1',
                                                      fontWeight: FontWeight.w400,
                                                      fontFamily: AppFont.poppins,
                                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 10.w,
                                                  ),
                                                  Expanded(
                                                    flex: 2,
                                                    child: Row(
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            _formData.value.gender!.categories![0].subcategories![index]
                                                                .styles!
                                                                .removeAt(styleindex);
                                                            _formData.notifyListeners();
                                                          },
                                                          child: ReusableSvg(
                                                            imageName: SvgImages.delete,
                                                            color: Color(0xffADAFBB),
                                                            fit: BoxFit.contain,
                                                            width: tablet.value ? 28.w : 24.w,
                                                            height: tablet.value ? 28.h : 24.h,
                                                          ),
                                                        ),
                                                        Container(
                                                          width: tablet.value ? 34.w : 24.w,
                                                          height: tablet.value ? 34.h : 24.h,
                                                          child: Transform.scale(
                                                            scale: tablet.value ? 1.4 : 1.1,
                                                            child: Checkbox(
                                                              value: item.flag,
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(4.w)),
                                                              side: BorderSide(width: 1.w, color: AppColor.pinkButton),
                                                              activeColor: AppColor.pinkButton,
                                                              onChanged: (value) {
                                                                if (value == true) {
                                                                  ReusableDailog(
                                                                      context: context,
                                                                      alertTitle: ReusableText(
                                                                        text: "Set Default",
                                                                        fontSize: tablet.value ? 18.sp : 16.sp,
                                                                        fontWeight: FontWeight.w600,
                                                                        fontFamily: AppFont.poppins,
                                                                      ),
                                                                      alertContent: ReusableText(
                                                                        text:
                                                                            "Are you sure you want set this Style as Default",
                                                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                                                        fontWeight: FontWeight.w400,
                                                                        fontFamily: AppFont.poppins,
                                                                        maxLines: 4,
                                                                      ),
                                                                      contentPadding: EdgeInsets.symmetric(
                                                                          horizontal: 20.w, vertical: 12.h),
                                                                      alertActions: [
                                                                        ReusableButton(
                                                                          width: 120.w,
                                                                          hight: 45.h,
                                                                          onPressed: () {
                                                                            _formData.value.gender!.categories![0]
                                                                                .subcategories![index].styles!
                                                                                .forEach((element) {
                                                                              element.flag = false;
                                                                            });
                                                                            _formData
                                                                                .value
                                                                                .gender!
                                                                                .categories![0]
                                                                                .subcategories![index]
                                                                                .styles![styleindex]
                                                                                .flag = true;
                                                                            _formData.notifyListeners();
                                                                            Navigator.pop(context);
                                                                          },
                                                                          text: "Yes",
                                                                        ),
                                                                        ReusableButton(
                                                                          width: 120.w,
                                                                          hight: 45.h,
                                                                          buttonBackgroundColor: Colors.white,
                                                                          borderSideColor: AppColor.pinkButton,
                                                                          textColor: AppColor.pinkButton,
                                                                          onPressed: () {
                                                                            Navigator.pop(context);
                                                                          },
                                                                          text: "No",
                                                                        )
                                                                      ]).alert();
                                                                } else {
                                                                  _formData
                                                                      .value
                                                                      .gender!
                                                                      .categories![0]
                                                                      .subcategories![index]
                                                                      .styles![styleindex]
                                                                      .flag = false;
                                                                  _formData.notifyListeners();
                                                                }
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                          separatorBuilder: (context, index) => SizedBox(
                                            height: 15.h,
                                          ),
                                          itemCount: _formData
                                                  .value.gender!.categories![0].subcategories![index].styles?.length ??
                                              0,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableButton(
                                          isBoxDecoration: false,
                                          text: 'Add New Sub Style',
                                          fontWeight: FontWeight.w600,
                                          hight: 52.h,
                                          width: tablet.value ? 350.w : 280.w,
                                          fontFamily: AppFont.poppins,
                                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                          borderSideColor: AppColor.pinkButton,
                                          buttonBackgroundColor: Colors.white,
                                          textColor: AppColor.pinkButton,
                                          fontSize: 16.sp,
                                          elevation: WidgetStatePropertyAll(0),
                                          onPressed: () {
                                            ReusableStyleAdd(
                                              context: context,
                                              hinttext: 'Sub Style Name',
                                              imageitle: 'Add New Sub Style',
                                              lable: 'Sub Style Name',
                                              styleLength: _formData
                                                  .value.gender!.categories![0].subcategories![index].styles!.length,
                                              isSubStyle: true,
                                              onSave: (form) {
                                                if (form.name!.isNotEmpty &&
                                                    form.subCatImage!.isNotEmpty &&
                                                    form.subCatNumber!.isNotEmpty) {
                                                  _formData.value.gender!.categories![0].subcategories![index].styles!
                                                      .add(
                                                    Style(
                                                      catStyleName: form.name,
                                                      catStyleNumber: form.subCatNumber,
                                                      styleImage: form.subCatImage,
                                                      flag: (_formData.value.gender!.categories![0]
                                                                      .subcategories![index].styles?.length ??
                                                                  0) ==
                                                              0
                                                          ? true
                                                          : false,
                                                    ),
                                                  );
                                                  _formData.notifyListeners();
                                                }
                                              },
                                            ).show();
                                          },
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            separatorBuilder: (context, index) => SizedBox(
                              height: 30.h,
                            ),
                            itemCount: _formData.value.gender!.categories![0].subcategories?.length ?? 0,
                          ),
                          SizedBox(
                            height: 40.h,
                          ),
                          Container(
                            width: double.maxFinite,
                            child: Center(
                              child: ReusableButton(
                                width: tablet.value ? 210.w : 160.w,
                                isBoxDecoration: true,
                                isLoading: state is QuickOrderSetupLoadingState,
                                text: 'Submit',
                                loadingColorRightDot: AppColor.white,
                                loadingColorLeftDot: AppColor.white,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFont.poppins,
                                fontSize: tablet.value ? 18.sp : 16.sp,
                                elevation: WidgetStatePropertyAll(0),
                                onPressed: () {
                                  if (_formKey.currentState!.validate() &&
                                      _formData.value.name!.isNotEmpty &&
                                      _formData.value.productImage!.isNotEmpty &&
                                      _formData.value.gender!.categories!.isNotEmpty &&
                                      _formData.value.gender!.categories!.any(
                                        (element) => element.subcategories != null && element.subcategories!.isNotEmpty,
                                      )) {
                                    BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                      QuickOrderSetupAddProductEvent(
                                        context: context,
                                        request: _formData.value,
                                      ),
                                    );
                                  } else {
                                    ReusableSnackbar(message: "Invalid Fields", isDefault: false, isError: true)
                                        .showSnackMessage();
                                  }
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 40.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                )),
      ),
    );
  }
}
