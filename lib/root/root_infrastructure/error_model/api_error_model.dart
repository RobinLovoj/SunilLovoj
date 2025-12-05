part 'error.g.dart';

class ApiErrorModel {
  int? statusCode;
  String? statusMessage;
  bool? success;

  ApiErrorModel(this.statusCode, this.statusMessage, this.success);

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorModelToJson(this);
}
