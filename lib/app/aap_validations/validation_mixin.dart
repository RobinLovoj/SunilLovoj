import 'dart:math';

import 'package:lovoj/app/aap_validations/adhar_validator.dart';

mixin ValidationMixin {
  // dynamic isPasswordValid(String password) =>
  //     password.length == 6 ? null : 'Enter a valid password';

  // String? phoneNumberValidator({String? value}) {
  //   const Pattern pattern = r'/^\(?(\d{3})\)?[- ]?(\d{3})[- ]?(\d{4})$/';
  //   final regex = RegExp(pattern.toString());

  //   return !regex.hasMatch(value ?? '') && (value?.length)! > 10
  //       ? 'Enter a valid Number'
  //       : null;
  // }
  String? validateMobile(String? num) {
    if (num == null || num.isEmpty) {
      return 'Please enter a mobile number';
    }

    if (num.length < 10) {
      return 'Mobile number must be at least 10 digits';
    }

    String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(num)) {
      return 'Please enter a valid mobile number';
    }
    return null;
  }

  // String? validateMobile(String? num) {
  //   String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
  //   RegExp regExp = RegExp(pattern);
  //   if (!regExp.hasMatch(num ?? '')) {
  //     return 'Please enter valid mobile number';
  //   }
  //   return null;
  // }

  String? validateMPin(String? p0) {
    String pattern = r'([1-9]{1}[0-9]{5}|[1-9]{1}[0-9]{3}\\s[0-9]{3})';
    RegExp regExp = new RegExp(pattern);
    if (!regExp.hasMatch(p0 ?? '')) {
      return 'Please enter valid Pin Code';
    }
    return null;
  }

  String? isEmailValid({String? email}) {
    const Pattern pattern =
        r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    final regex = RegExp(pattern.toString());

    return regex.hasMatch(email as String) ? null : 'Enter a valid Email';
  }

  String? isEmptyText({required String? text}) {
    if (text?.isEmpty ?? false) {
      return "Field can't be empty";
    }

    return null;
  }

  // String? isAlfaSpecial({String? p0}) {
  //   if (p0!.length < 6) {
  //     return 'Password must have at least 6 characters';
  //   }
  //   if (!RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[^A-Za-z0-9\s]?).{6,}$').hasMatch(p0)) {
  //     return 'Password must contain (A-Z),(a-z),(0-9)';
  //   }

  //   return null;
  // }
  String? isAlfaSpecial({String? p0}) {
    if (p0!.length < 6) {
      return 'Password must have at least 6 characters';
    }

    if (!RegExp(r'^(?=.*[A-Z])').hasMatch(p0)) {
      return 'Password must contain at least one uppercase letter';
    }

    if (!RegExp(r'^(?=.*[a-z])').hasMatch(p0)) {
      return 'Password must contain at least one lowercase letter';
    }

    if (!RegExp(r'^(?=.*[0-9])').hasMatch(p0)) {
      return 'Password must contain at least one digit';
    }

    return null;
  }

  String? aadharValidate(String? p0) {
    String pattern = r'(^(?:[+0]9)?[0-9]{12,12}$)';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(p0 ?? '') && AadharValidator.validateAadhar(p0 ?? '')) {
      return 'Please enter valid Aadhar number';
    }
    return null;
  }

  String? dropdownValidate({required String? text}) {
    if (text?.isEmpty ?? true) {
      return "Field can't be empty";
    }

    return null;
  }
}

extension RandomOfDigits on Random {
  int nextIntOfDigits(int digitCount) {
    assert(1 <= digitCount && digitCount <= 9, "digitCount must be between 1 and 9");
    int min = digitCount == 1 ? 0 : pow(10, digitCount - 1).toInt();
    int max = pow(10, digitCount).toInt();
    return min + nextInt(max - min);
  }
}
