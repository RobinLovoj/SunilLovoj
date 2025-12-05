import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class ReusableTextField extends HookWidget {
  final String? _hintText;
  final String? labelText;
  final bool? obscureText;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final bool? otpFirst;
  final void Function()? onEditingComplete;
  final bool? otpLast;
  final void Function(String)? onFieldSubmitted;
  final bool? isOtp;
  final Color? cursorColor;
  final Color? _color;
  final double? borderWidth;
  final double? boderRadius;
  final double? width;
  final double? height;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? fillColor;
  final Color? hintColor;
  final Color? focusedBorderColor;
  final TextInputType? inputType;
  void Function(bool)? onFocusChange;
  final void Function()? onTap;
  final int? maxLength;
  final TextFormFieldInputValidationType validationType;
  final int? maxLine;
  final TextAlign? textAlign;
  final double? textFormFiledWidth;
  final bool? readOnly;
  final bool? autofocus;
  final void Function(String value)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final InputBorder? border;
  final TextInputType? keyboard;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final double? textFormFiledHeight;
  final TextStyle? labelStyle;
  final String? value;
  final String? excludedLabelText;
  final TextStyle? excludedLabelStyle;
  final double? excludedlabelSpace;
  final bool? isLabelExcluded;
  final int? excludedlabelLines;
  final TextOverflow? excludedlabelOverflow;
  final EdgeInsets? contentPadding;
  final Color? enableBorderColor;
  final Color? disabledBorderColor;
  final TextAlignVertical? textAlignVertical;
  final bool isRequired;
  final VoidCallback? onTapOutSide;
  final Iterable<String>? autoHints;
  final BoxConstraints? suffixIconConstraints;
  final BoxConstraints? preffixIconConstraints;
  ReusableTextField({
    super.key,
    String? hintText,
    this.textAlign,
    this.autoHints,
    this.textAlignVertical = TextAlignVertical.center,
    Color? color,
    this.readOnly,
    this.autofocus,
    this.onTapOutSide,
    this.borderWidth,
    this.maxLength,
    this.isRequired = false,
    this.width,
    this.onTap,
    this.inputFormatters,
    this.onChanged,
    this.height,
    this.cursorColor,
    this.prefixIcon,
    this.suffixIcon,
    this.border,
    this.hintStyle,
    this.textStyle,
    this.fillColor,
    this.validator,
    this.onFieldSubmitted,
    this.controller,
    this.labelText,
    this.inputType,
    this.hintColor,
    this.obscureText,
    this.maxLine,
    this.textFormFiledWidth,
    this.boderRadius,
    this.onEditingComplete,
    this.isOtp,
    this.otpFirst = false,
    this.otpLast = false,
    this.onFocusChange,
    this.focusNode,
    this.keyboard,
    this.textInputAction,
    this.value,
    this.validationType = TextFormFieldInputValidationType.None,
    this.textFormFiledHeight,
    this.labelStyle,
    this.excludedLabelText,
    this.excludedLabelStyle,
    this.excludedlabelSpace,
    this.isLabelExcluded = false,
    this.excludedlabelLines,
    this.excludedlabelOverflow,
    this.contentPadding,
    this.enableBorderColor,
    this.disabledBorderColor,
    this.focusedBorderColor,
    this.preffixIconConstraints,
    this.suffixIconConstraints,
  })  : _hintText = hintText,
        _color = color;

  @override
  Widget build(BuildContext context) {
    var _errorText = useState<String?>(null);
    var _formatter = useCallback(() {
      switch (validationType) {
        case TextFormFieldInputValidationType.MobileNumber:
          return [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ];
        case TextFormFieldInputValidationType.PinCode:
          return [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(6),
          ];
        case TextFormFieldInputValidationType.AdharCard:
          return [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(12),
          ];
        case TextFormFieldInputValidationType.BankNumber:
          return [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(16),
          ];
        case TextFormFieldInputValidationType.Number:
          return [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9\.,]')),
            TextInputFormatter.withFunction((oldValue, newValue) {
              String text = newValue.text;
              if (text.isEmpty) return newValue;

              // Remove spaces and commas (common thousand separators)
              text = text.replaceAll(' ', '').replaceAll(',', '');

              // If multiple dots exist, keep only the first
              if ('.'.allMatches(text).length > 1) {
                final firstDot = text.indexOf('.');
                text = text.substring(0, firstDot + 1) +
                    text.substring(firstDot + 1).replaceAll('.', '');
              }

              // If the dot is being used as a thousands separator (e.g., 5.000, 10.000.000),
              // remove all dots (because decimal part would be > 2 digits)
              if (text.contains('.')) {
                final parts = text.split('.');
                if (parts.length == 2 && parts[1].length > 2) {
                  text = text.replaceAll('.', '');
                } else if (parts.length > 2) {
                  // Already handled above; as a safety, remove remaining dots after the first
                  final firstDot = text.indexOf('.');
                  text = text.substring(0, firstDot + 1) +
                      text.substring(firstDot + 1).replaceAll('.', '');
                }
              }

              // Allow up to two decimals if a decimal exists, but if user is typing ending dot just accept raw
              if (text.endsWith('.')) {
                return TextEditingValue(
                  text: text,
                  selection: TextSelection.collapsed(offset: text.length),
                );
              }
              final match = RegExp(r'^(\d+)(?:\.(\d{0,2}))?$').firstMatch(text);
              if (match != null) {
                final sanitized = match.group(2) == null
                    ? match.group(1)!
                    : '${match.group(1)}.${match.group(2)}';
                return TextEditingValue(
                  text: sanitized,
                  selection: TextSelection.collapsed(offset: sanitized.length),
                );
              }

              // Fallback: only digits
              final digitsOnly = text.replaceAll(RegExp(r'[^0-9]'), '');
              return TextEditingValue(
                text: digitsOnly,
                selection: TextSelection.collapsed(offset: digitsOnly.length),
              );
            }),
          ];
        case TextFormFieldInputValidationType.Email:
          return [
            FilteringTextInputFormatter.deny(RegExp(r'\s')),
          ];
        default:
          return inputFormatters;
      }
    }, [validationType]);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isLabelExcluded == true
              ? Row(
                  children: [
                    ReusableText(
                      text: excludedLabelText ?? "",
                      maxLines: excludedlabelLines ?? 2,
                      overflow: excludedlabelOverflow ?? TextOverflow.ellipsis,
                      textStyle: excludedLabelStyle ??
                          TextStyle(
                            fontSize: ScreenUtil().setSp(14),
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                    ),
                    isRequired
                        ? ReusableText(
                            text: "*",
                            textStyle: TextStyle(
                              fontSize: ScreenUtil().setSp(14),
                              color: Color(0xffc80404),
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                )
              : SizedBox.shrink(),
          isLabelExcluded == true
              ? SizedBox(
                  height: excludedlabelSpace ?? ScreenUtil().setHeight(10),
                )
              : SizedBox.shrink(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: textFormFiledWidth,
                height: textFormFiledHeight,
                child: TextFormField(
                  autofillHints: autoHints,
                  focusNode: focusNode,
                  onTapOutside: (event) {
                    if (onTapOutSide != null) {
                      onTapOutSide!();
                    }
                  },
                  autocorrect: false,
                  autofocus: autofocus ?? false,
                  readOnly: readOnly ?? false,
                  style: (textStyle ??
                          TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w400,
                          ))
                      .copyWith(
                    height: 1.2.h,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                  textAlign: TextAlign.left,
                  textDirection: TextDirection.ltr,
                  inputFormatters: _formatter.call(),
                  obscureText: obscureText ?? false,
                  textAlignVertical: TextAlignVertical.center,
                  maxLines: maxLine ?? 1,
                  cursorColor: (readOnly ?? false) ? Colors.transparent : cursorColor ?? AppColor.pinkButton,
                  maxLength: maxLength,
                  showCursor: true,
                  onTap: onTap,
                  validator: (value) {
                    final error = validator?.call(value);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _errorText.value = error;
                    });
                    return null;
                  },
                  onFieldSubmitted: onFieldSubmitted,
                  onEditingComplete: onEditingComplete,
                  keyboardType: (inputType ?? keyboard) ?? TextInputType.text,
                  textInputAction: textInputAction ?? TextInputAction.next,
                  decoration: InputDecoration(
                    counterText: '',
                    errorStyle: TextStyle(height: 0, color: Colors.transparent),
                    labelText: labelText,
                    contentPadding: contentPadding ??
                        EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: (textFormFiledHeight ?? 47.h) / 3.5,
                        ),
                    suffixIcon: suffixIcon,
                    prefixIcon: prefixIcon,
                    suffixIconConstraints: suffixIconConstraints,
                    prefixIconConstraints: preffixIconConstraints,
                    border: border,
                    fillColor: fillColor ?? const Color(0XFFFFFFFF),
                    filled: false,
                    hintText: _hintText,
                    hintStyle: hintStyle ??
                        TextStyle(
                          color: hintColor ?? const Color(0XFF4F4F4F),
                          height: height,
                        ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(boderRadius ?? 5.r),
                      borderSide: BorderSide(
                        width: borderWidth ?? 0.89.w,
                        color: _errorText.value != null && _errorText.value!.isNotEmpty
                            ? Colors.red
                            : focusedBorderColor ?? AppColor.pinkAuthBackground,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(boderRadius ?? 5.r),
                      borderSide: BorderSide(
                        width: borderWidth ?? 0.89.w,
                        color: _errorText.value != null && _errorText.value!.isNotEmpty
                            ? Colors.red
                            : enableBorderColor ?? Colors.grey,
                      ),
                    ),
                  ),
                  controller: controller,
                  onChanged: onChanged,
                ),
              ),
              _errorText.value != null && _errorText.value!.isNotEmpty
                  ? ReusableText(
                      text: _errorText.value,
                      color: Colors.red,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                    )
                  : SizedBox.shrink()
            ],
          ),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('hintText', _hintText))
      ..add(StringProperty('labelText', labelText))
      ..add(DiagnosticsProperty<bool?>('obscureText', obscureText))
      ..add(ColorProperty('color', _color))
      ..add(DoubleProperty('borderWidth', borderWidth))
      ..add(DoubleProperty('boderRadius', boderRadius))
      ..add(DoubleProperty('width', width))
      ..add(DoubleProperty('hight', height))
      ..add(ColorProperty('fillColor', fillColor))
      ..add(ColorProperty('hintColor', hintColor))
      ..add(DiagnosticsProperty<TextInputType?>('inputType', inputType))
      ..add(ObjectFlagProperty<void Function()?>.has('onTap', onTap))
      ..add(IntProperty('maxLength', maxLength))
      ..add(IntProperty('maxLine', maxLine))
      ..add(EnumProperty<TextAlign?>('textAlign', textAlign))
      ..add(DiagnosticsProperty<bool?>('readOnly', readOnly))
      ..add(ObjectFlagProperty<void Function(String p1)?>.has('onChanged', onChanged))
      ..add(IterableProperty<TextInputFormatter>('inputFormatters', inputFormatters))
      ..add(ObjectFlagProperty<String? Function(String? p1)?>.has('validator', validator))
      ..add(DiagnosticsProperty<TextEditingController?>('controller', controller))
      ..add(DiagnosticsProperty<InputBorder?>('border', border))
      ..add(DoubleProperty('textFormFiledSize', textFormFiledWidth));
  }
}
