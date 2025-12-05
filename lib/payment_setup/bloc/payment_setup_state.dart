// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:lovoj/payment_setup/model/payment_method_model.dart';
import 'package:lovoj/payment_setup/model/payment_setup_response_model.dart';

class PaymentSetupState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PaymentSetupLoadingState extends PaymentSetupState {}

class PaymentSetupMethodsLoadingState extends PaymentSetupState {}

class PaymentAddState extends PaymentSetupState {
  final PaymentSetupResponseModel paymentResponse;

  PaymentAddState({
    required this.paymentResponse,
  });

  PaymentAddState copyWith({
    PaymentSetupResponseModel? paymentResponse,
  }) {
    return PaymentAddState(
      paymentResponse: paymentResponse ?? this.paymentResponse,
    );
  }
}

class PaymentSetupMethodGetState extends PaymentSetupState {
  final PaymentMethodListModel list;

  PaymentSetupMethodGetState({required this.list});

  PaymentSetupMethodGetState copyWith({
    PaymentMethodListModel? list,
  }) {
    return PaymentSetupMethodGetState(
      list: list ?? this.list,
    );
  }
}

class UploadQrImageState extends PaymentSetupState {
  final String file;
  UploadQrImageState({required this.file});
  UploadQrImageState copyWith({
    String? file,
  }) {
    return UploadQrImageState(
      file: file ?? this.file,
    );
  }
}
