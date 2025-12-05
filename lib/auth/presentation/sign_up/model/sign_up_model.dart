// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class SignUpModel extends Equatable {
  final bool? status;
  final String? message;

  const SignUpModel({
    this.status,
    this.message,
  });

  SignUpModel copyWith({
    bool? status,
    String? message,
  }) =>
      SignUpModel(
        status: status ?? this.status,
        message: message ?? this.message,
      );

  Map<String, dynamic> toJson() => {
        'success': status,
        'message': message,
      };

  factory SignUpModel.fromJson(Map<String, dynamic> json) => SignUpModel(
        status: json['success'] as bool?,
        message: json['message'] as String?,
      );

  @override
  List<Object> get props => [status ?? false, message ?? ''];
}
