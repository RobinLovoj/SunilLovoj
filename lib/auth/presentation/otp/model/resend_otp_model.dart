import 'package:equatable/equatable.dart';

class ResendOtpModel with EquatableMixin {
  bool? success;
  String? message;
  String? stack;

  ResendOtpModel({
    this.success,
    this.message,
    this.stack,
  });

  @override
  List<Object?> get props => [success, message, stack];

  ResendOtpModel copyWith({
    bool? success,
    String? message,
    String? stack,
  }) =>
      ResendOtpModel(
        success: success ?? this.success,
        message: message ?? this.message,
        stack: stack ?? this.stack,
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'stack': stack,
      };

  factory ResendOtpModel.fromJson(Map<String, dynamic> json) => ResendOtpModel(
        success: json['success'] as bool?,
        message: json['message'] as String?,
        stack: json['stack'] as String?,
      );
}
