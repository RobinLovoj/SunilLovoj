// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorModel _$ErrorModelFromJson(Map<String, dynamic> json) => ApiErrorModel(
      json['status_code'] as int,
      json['status_message'] as String,
      json['success'] as bool,
    );

Map<String, dynamic> _$ErrorModelToJson(ApiErrorModel instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'status_message': instance.statusMessage,
      'success': instance.success,
    };
