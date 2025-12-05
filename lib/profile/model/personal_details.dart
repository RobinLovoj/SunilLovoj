import 'package:equatable/equatable.dart';

class PersonalDetails with EquatableMixin {
  String? user;
  String? name;
  String? email;
  String? phoneNumber;
  String? ownerCityName;
  String? uploadAdharCardFront;
  String? uploadAdharCardBack;
  String? uploadPassport;
  String? uploadResidence;
  String? nominee;
  String? nomineePhoneNumber;
  String? nomineeAdharNumber;
  String? country;
  String? state;
  String? ownerAreaPinCode;
  String? id;
  int? v;

  PersonalDetails({
    this.user,
    this.name,
    this.email,
    this.phoneNumber,
    this.ownerCityName,
    this.uploadAdharCardFront,
    this.uploadAdharCardBack,
    this.uploadPassport,
    this.uploadResidence,
    this.nominee,
    this.nomineePhoneNumber,
    this.nomineeAdharNumber,
    this.country,
    this.state,
    this.ownerAreaPinCode,
    this.id,
    this.v,
  });

  @override
  List<Object?> get props => [
        user,
        name,
        email,
        phoneNumber,
        ownerCityName,
        uploadAdharCardFront,
        uploadAdharCardBack,
        uploadPassport,
        uploadResidence,
        nominee,
        nomineePhoneNumber,
        nomineeAdharNumber,
        country,
        state,
        ownerAreaPinCode,
        id,
      ];

  PersonalDetails copyWith({
    String? user,
    String? name,
    String? email,
    String? phoneNumber,
    String? ownerCityName,
    String? uploadAdharCardFront,
    String? uploadAdharCardBack,
    String? uploadPassport,
    String? uploadResidence,
    String? nominee,
    String? nomineePhoneNumber,
    String? nomineeAdharNumber,
    String? pinCode,
    String? country,
    String? state,
    String? ownerAreaPinCode,
    String? id,
    int? v,
  }) {
    return PersonalDetails(
      user: user ?? this.user,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      ownerCityName: ownerCityName ?? this.ownerCityName,
      uploadAdharCardFront: uploadAdharCardFront ?? this.uploadAdharCardFront,
      uploadAdharCardBack: uploadAdharCardBack ?? this.uploadAdharCardBack,
      uploadPassport: uploadPassport ?? this.uploadPassport,
      uploadResidence: uploadResidence ?? this.uploadResidence,
      nominee: nominee ?? this.nominee,
      nomineePhoneNumber: nomineePhoneNumber ?? this.nomineePhoneNumber,
      nomineeAdharNumber: nomineeAdharNumber ?? this.nomineeAdharNumber,
      id: id ?? this.id,
      v: v ?? this.v,
      ownerAreaPinCode: ownerAreaPinCode ?? this.ownerAreaPinCode,
      state: state ?? this.state,
      country: country ?? this.country,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'ownerCityName': ownerCityName,
      'uploadAdharCardFront': uploadAdharCardFront,
      'uploadAdharCardBack': uploadAdharCardBack,
      'uploadPassport': uploadPassport,
      'uploadResidence': uploadResidence,
      'Nominee': nominee,
      'NomineePhoneNumber': nomineePhoneNumber,
      'NomineeAdharNumber': nomineeAdharNumber,
      '_id': id,
      '__v': v,
      'ownerAreaPinCode': ownerAreaPinCode,
      'state': state,
      'country': country,
    };
  }

  factory PersonalDetails.fromJson(Map<String, dynamic> json) {
    return PersonalDetails(
      user: json['user'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phoneNumber'].toString(),
      ownerCityName: json['ownerCityName'],
      uploadAdharCardFront: json['uploadAdharCardFront'],
      uploadAdharCardBack: json['uploadAdharCardBack'],
      uploadPassport: json['uploadPassport'],
      uploadResidence: json['uploadResidence'],
      nominee: json['Nominee'],
      nomineePhoneNumber: json['NomineePhoneNumber'].toString(),
      nomineeAdharNumber: json['NomineeAdharNumber'].toString(),
      id: json['_id'],
      v: json['__v'],
      ownerAreaPinCode: json['ownerAreaPinCode'].toString(),
      state: json['state'],
      country: json['country'],
    );
  }
}
