import 'package:equatable/equatable.dart';

class ForgotPasswordModel with EquatableMixin {
  final bool? success;
  final String? message;
  final String? stack;

  ForgotPasswordModel({
    this.success,
    this.message,
    this.stack,
  });

  @override
  List<Object?> get props => [success, message, stack];

  ForgotPasswordModel copyWith({
    bool? success,
    String? message,
    String? stack,
  }) =>
      ForgotPasswordModel(
        success: success ?? this.success,
        message: message ?? this.message,
        stack: stack ?? this.stack,
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'stack': stack,
      };

  factory ForgotPasswordModel.fromJson(Map<String, dynamic> json) =>
      ForgotPasswordModel(
        success: json['success'] as bool?,
        message: json['message'] as String?,
        stack: json['stack'] as String?,
      );
}
