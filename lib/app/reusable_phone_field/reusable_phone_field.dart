import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_phone_field/model/dial_code_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class ReusablePhoneField extends HookWidget with ValidationMixin {
  final TextEditingController? controller;
  final String? hintText;
  final double? boderRadius;
  final ValueChanged? onChanged;
  final String? text;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final bool isLabelExcluded;
  final TextStyle? excludedLabelStyle;
  final String? excludedLabelText;
  final String? initialCode;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(bool)? onFocusChange;
  final FocusNode? focusNode;
  final void Function(String)? onFieldSubmitted;
  final Widget? suffixIcon;
  final ValueChanged? onCodeChange;
  final bool isReadOnly;
  final Color? enableBorderColor;
  final Color? hintColor;
  final Color? focusedBorderColor;
  final Color? disabledBorderColor;
  final bool isRequired;
  final double? textFormFiledWidth;
  final double? textFormFiledHeight;
  final double? height;
  final double? width;
  final double? dialCodeWidth;
  final double? dailcodeSize;
  final double? dailCodeFontSize;

  const ReusablePhoneField({
    super.key,
    this.controller,
    this.hintText,
    this.hintStyle,
    this.boderRadius,
    this.onChanged,
    this.text,
    this.textStyle,
    this.isLabelExcluded = false,
    this.excludedLabelStyle,
    this.excludedLabelText,
    this.initialCode = 'US',
    this.validator,
    this.inputFormatters,
    this.onFocusChange,
    this.focusNode,
    this.onFieldSubmitted,
    this.suffixIcon,
    this.onCodeChange,
    this.isReadOnly = false,
    this.isRequired = false,
    this.enableBorderColor,
    this.hintColor,
    this.focusedBorderColor,
    this.disabledBorderColor,
    this.textFormFiledHeight,
    this.textFormFiledWidth,
    this.width,
    this.height,
    this.dailCodeFontSize,
    this.dailcodeSize,
    this.dialCodeWidth,
  });

  @override
  Widget build(BuildContext context) {
    var _list = useState<List<DialCodeModel>>([]);
    final query = useTextEditingController();
    var _selected = useState<DialCodeModel>(DialCodeModel());

    String countryEmoji(String code) {
      String flag = code
          .toUpperCase()
          .replaceAllMapped(RegExp(r'[A-Z]'), (match) => String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397));
      return flag;
    }

    useEffect(() {
      Future.microtask(() async {
        await DefaultAssetBundle.of(context).loadString("assets/json/dial_code.json").then((_json) {
          for (var item in jsonDecode(_json)) {
            _list.value.add(DialCodeModel.fromJson(item));
          }
          String _code = '+' + (initialCode?.trim() ?? '91');

          _selected.value = _list.value.firstWhere((e) => e.code == _code || e.dialCode == _code);
        }).catchError((e) {
          debugPrint('Error Loading Csv $e');
        });
      });
      return () {};
    }, []);

    _showBottomSheet(context) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: true,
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
        builder: (context) {
          return HookBuilder(builder: (context) {
            var _filter = useState<List<DialCodeModel>>([]);

            useEffect(() {
              query.clear();
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _filter.value = List.from(_list.value);
              });
              return () {};
            }, []);
            return Container(
              height: 550.h,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: ReusableSearchBox(
                      textController: query,
                      searchHint: 'Search by name or code',
                      onSearchQuery: (value) {
                        if (value.isNotEmpty) {
                          List<DialCodeModel> _temp = List.from(_list.value);
                          _filter.value = _temp
                              .where(
                                  (e) => e.name.toString().toLowerCase().contains(value) || e.dialCode!.contains(value))
                              .toList();
                          _filter.notifyListeners();
                        } else {
                          _filter.value = List.from(_list.value);
                          _filter.notifyListeners();
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: ClampingScrollPhysics(),
                      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 6.w),
                      itemCount: _filter.value.length,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 40.h,
                          child: ListTile(
                            onTap: () {
                              _selected.value = _filter.value[index];
                              Navigator.pop(context);
                            },
                            leading: ReusableText(
                              text: countryEmoji(_filter.value[index].code ?? ''),
                              fontSize: 24.sp,
                            ),
                            title: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: ReusableText(
                                    textAlign: TextAlign.start,
                                    text: _filter.value[index].dialCode,
                                    textStyle: TextStyle(
                                      color: AppColor.black,
                                      fontFamily: AppFont.roboto,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 7,
                                  child: ReusableText(
                                    textAlign: TextAlign.start,
                                    text: _filter.value[index].name,
                                    textStyle: TextStyle(
                                      color: AppColor.black,
                                      fontFamily: AppFont.roboto,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            );
          });
        },
      );
    }

    return ReusableTextField(
      validationType: TextFormFieldInputValidationType.MobileNumber,
      inputFormatters: inputFormatters ?? [LengthLimitingTextInputFormatter(10)],
      validator: validator,
      textFormFiledWidth: textFormFiledWidth,
      textFormFiledHeight: textFormFiledHeight,
      height: height,
      width: width,
      isRequired: isRequired,
      isLabelExcluded: isLabelExcluded,
      excludedLabelStyle: excludedLabelStyle,
      excludedLabelText: excludedLabelText,
      controller: controller,
      readOnly: isReadOnly,
      focusNode: focusNode,
      hintStyle: hintStyle ?? TextStyle(color: AppColor.black.withValues(alpha: 0.5)),
      textStyle: textStyle ?? TextStyle(color: AppColor.black),
      onFieldSubmitted: onFieldSubmitted,
      onFocusChange: onFocusChange,
      enableBorderColor: enableBorderColor ?? Colors.grey,
      disabledBorderColor: disabledBorderColor ?? const Color(0XFF000000).withValues(alpha: 0.3),
      fillColor: Color.fromARGB(255, 46, 20, 20),
      hintText: hintText ?? 'Enter Mobile Number',
      hintColor: hintColor ?? const Color(0xff636363),
      boderRadius: boderRadius ?? 15.r,
      focusedBorderColor: focusedBorderColor ?? AppColor.pinkAuthBackground,
      inputType: TextInputType.number,
      prefixIcon: GestureDetector(
        onTap: () {
          if (isReadOnly == false) {
            _showBottomSheet(context);
          }
        },
        child: Container(
          width: ((_selected.value.dialCode?.length ?? 2) >= 4 ? (dialCodeWidth ?? 110.w) : (dialCodeWidth ?? 90.w)),
          margin: EdgeInsets.only(right: 6.w),
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(
                color: Color(0XFF4F4F4F),
                width: 0.6.w,
              ),
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 10.w,
              ),
              ReusableText(
                text: _selected.value.emoji,
                textStyle: textStyle ??
                    TextStyle(
                      color: AppColor.black,
                      fontSize: dailCodeFontSize ?? 18.sp,
                    ),
              ),
              SizedBox(
                width: 5.w,
              ),
              ReusableText(
                text: _selected.value.dialCode,
                textStyle: textStyle ??
                    TextStyle(
                      color: AppColor.black,
                      fontSize: dailCodeFontSize ?? 14.sp,
                      fontFamily: AppFont.roboto,
                      fontWeight: FontWeight.w400,
                    ),
              ),
              Icon(
                Icons.arrow_drop_down,
                size: dailcodeSize ?? 24.sp,
                color: Colors.black.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
      suffixIcon: suffixIcon,
      onChanged: (value) {
        if (onChanged != null) {
          onChanged!(value);
        }
        if (onCodeChange != null) {
          onCodeChange!(_selected.value.dialCode);
        }
      },
    );
  }
}
