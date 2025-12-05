import 'package:equatable/equatable.dart';

class PaymentSetupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PaymentAddEvent extends PaymentSetupEvent {
  final String? paypalNumber;
  final String? ibanNumber;
  final String? accNumber;
  final String? bankName;
  final String? ifscCode;
  final String? accHolderName;
  final String? upiNumber;
  final String? qrCode;
  PaymentAddEvent({
    this.paypalNumber,
    this.ibanNumber,
    this.accNumber,
    this.bankName,
    this.ifscCode,
    this.accHolderName,
    this.upiNumber,
    this.qrCode,
  });
  PaymentAddEvent copyWith({
    String? paypalNumber,
    String? ibanNumber,
    String? accNumber,
    String? bankName,
    String? ifscCode,
    String? accHolderName,
    String? upiNumber,
    String? qrCode,
  }) {
    return PaymentAddEvent(
      paypalNumber: paypalNumber ?? this.paypalNumber,
      ibanNumber: ibanNumber ?? this.ibanNumber,
      accNumber: accNumber ?? this.accNumber,
      upiNumber: upiNumber ?? this.upiNumber,
      qrCode: qrCode ?? this.qrCode,
      bankName: bankName ?? this.bankName,
      ifscCode: ifscCode ?? this.ifscCode,
      accHolderName: accHolderName ?? this.accHolderName,
    );
  }
}

class PaymentSetupGetMethodsEvent extends PaymentSetupEvent {}

class UploadQrEvent extends PaymentSetupEvent {
  final String? file;
  UploadQrEvent({required this.file});

  UploadQrEvent copyWith({String? file}) {
    return UploadQrEvent(
      file: file ?? this.file,
    );
  }
}
