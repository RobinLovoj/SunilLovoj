import 'package:equatable/equatable.dart';

class UserLoginModel with EquatableMixin {
  String? id;
  String? storeId;
  String? storeNumber;
  String? email;
  String? password;
  String? mobileNumber;
  String? name;
  String? storeType;
  String? role;
  String? createdDate;
  String? countryCode;
  UserLoginModel({
    this.id,
    this.storeId,
    this.storeNumber,
    this.email,
    this.password,
    this.mobileNumber,
    this.name,
    this.storeType,
    this.role,
    this.createdDate,
    this.countryCode,
  });

  @override
  List<Object?> get props => [
        id,
        storeId,
        storeNumber,
        email,
        password,
        mobileNumber,
        name,
        storeType,
        role,
        createdDate,
        countryCode,
      ];

  UserLoginModel copyWith({
    String? id,
    String? storeId,
    String? storeNumber,
    String? email,
    String? password,
    String? mobileNumber,
    String? name,
    String? storeType,
    String? role,
    String? createdDate,
    String? countryCode,
  }) =>
      UserLoginModel(
        id: id ?? this.id,
        storeId: storeId ?? this.storeId,
        storeNumber: storeNumber ?? this.storeNumber,
        email: email ?? this.email,
        password: password ?? this.password,
        mobileNumber: mobileNumber ?? this.mobileNumber,
        name: name ?? this.name,
        storeType: storeType ?? this.storeType,
        role: role ?? this.role,
        createdDate: createdDate ?? this.createdDate,
        countryCode: countryCode ?? this.countryCode,
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'storeId': storeId,
        'storeNumber': storeNumber,
        'email': email,
        'password': password,
        'mobileNumber': mobileNumber,
        'name': name,
        'storeType': storeType,
        'role': role,
        'createdDate': createdDate,
        'countryCode': countryCode,
      };

  factory UserLoginModel.fromJson(Map<String, dynamic> json) => UserLoginModel(
        id: json['_id'] as String?,
        storeId: json['storeId'] as String?,
        storeNumber: json['storeNumber'] as String?,
        email: json['email'] as String?,
        password: json['password'] as String?,
        mobileNumber: json['mobileNumber'] as String?,
        name: json['name'] as String?,
        storeType: json['storeType'] as String?,
        role: json['role'] as String?,
        createdDate: json['createdDate'] as String?,
        countryCode: json['countryCode'] as String?,
      );
}
