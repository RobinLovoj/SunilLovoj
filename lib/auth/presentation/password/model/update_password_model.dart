import 'package:equatable/equatable.dart';

class UpdatePasswordModel with EquatableMixin {
  bool? success;
  String? message;
  String? stack;

  UpdatePasswordModel({
    this.success,
    this.message,
    this.stack,
  });

  @override
  List<Object?> get props => [success, message, stack];

  UpdatePasswordModel copyWith({
    bool? success,
    String? message,
    String? stack,
  }) =>
      UpdatePasswordModel(
        success: success ?? this.success,
        message: message ?? this.message,
        stack: stack ?? this.stack,
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'stack': stack,
      };

  factory UpdatePasswordModel.fromJson(Map<String, dynamic> json) =>
      UpdatePasswordModel(
        success: json['success'] as bool?,
        message: json['message'] as String?,
        stack: json['stack'] as String?,
      );
}
