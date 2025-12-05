import 'package:flutter/material.dart';
import 'package:lovoj/auth/presentation/login/presentation/ui_model/auth_ui_model.dart';

import '../../../../app/aap_validations/validation_mixin.dart';

class UiModeOtp with ValidationMixin {
  List<AuthUiModel> otpListData() => [
        AuthUiModel(
          controller: TextEditingController(),
          validator: (p0) => isEmptyText(text: p0),
          isFirstOtp: true,
        ),
        AuthUiModel(
          controller: TextEditingController(),
          validator: (p0) => isEmailValid(email: p0),
        ),
        AuthUiModel(
          controller: TextEditingController(),
          validator: (p0) => isEmptyText(text: p0),
        ),
        AuthUiModel(
          controller: TextEditingController(),
          validator: (p0) => isEmptyText(text: p0),
          isLastOtp: true,
        ),
      ];
}
