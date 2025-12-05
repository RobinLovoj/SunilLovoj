// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_data_cubit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GlobalDataState _$GlobalDataStateFromJson(Map<String, dynamic> json) =>
    GlobalDataState(
      token: json['token'] as String?,
      storeNumber: json['storeNumber'] as String?,
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      storeName: json['storeName'] as String?,
      storeType: json['storeType'] as String?,
      storeEmail: json['storeEmail'] as String?,
      storeMobile: json['storeMobile'] as String?,
      storeCity: json['storeCity'] as String?,
      storeExperience: json['storeExperience'] as String?,
      profileImage: json['profileImage'] as String?,
      storeImage: json['storeImage'] as String?,
      profession: json['profession'] as String?,
      shopName: json['shopName'] as String?,
      shopAdress: json['shopAdress'] as String?,
      loginModel: json['loginModel'] == null
          ? null
          : LoginModel.fromJson(json['loginModel'] as Map<String, dynamic>),
      isHomeSearchPage: json['isHomeSearchPage'] as bool?,
      privacy_policy: json['privacy_policy'] as String?,
      terms_of_use: json['terms_of_use'] as String?,
    );

Map<String, dynamic> _$GlobalDataStateToJson(GlobalDataState instance) =>
    <String, dynamic>{
      'token': instance.token,
      'storeNumber': instance.storeNumber,
      'userId': instance.userId,
      'userName': instance.userName,
      'storeName': instance.storeName,
      'storeType': instance.storeType,
      'storeEmail': instance.storeEmail,
      'storeMobile': instance.storeMobile,
      'storeCity': instance.storeCity,
      'storeExperience': instance.storeExperience,
      'profileImage': instance.profileImage,
      'storeImage': instance.storeImage,
      'profession': instance.profession,
      'shopName': instance.shopName,
      'shopAdress': instance.shopAdress,
      'loginModel': instance.loginModel,
      'isHomeSearchPage': instance.isHomeSearchPage,
      'privacy_policy': instance.privacy_policy,
      'terms_of_use': instance.terms_of_use,
    };
