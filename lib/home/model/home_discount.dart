import 'package:equatable/equatable.dart';

class HomeDiscount with EquatableMixin {
  String? id;
  String? fabAddName;
  String? fabAddImage;
  String? fabAddDescription;
  String? fabAddCode;
  String? storeNumber;
  int? v;

  HomeDiscount({
    this.id,
    this.fabAddName,
    this.fabAddImage,
    this.fabAddDescription,
    this.fabAddCode,
    this.storeNumber,
    this.v,
  });

  @override
  List<Object?> get props => [
        id,
        fabAddName,
        fabAddImage,
        fabAddDescription,
        fabAddCode,
        storeNumber,
        v
      ];

  HomeDiscount copyWith({
    String? id,
    String? fabAddName,
    String? fabAddImage,
    String? fabAddDescription,
    String? fabAddCode,
    String? storeNumber,
    int? v,
  }) {
    return HomeDiscount(
      id: id ?? this.id,
      fabAddName: fabAddName ?? this.fabAddName,
      fabAddImage: fabAddImage ?? this.fabAddImage,
      fabAddDescription: fabAddDescription ?? this.fabAddDescription,
      fabAddCode: fabAddCode ?? this.fabAddCode,
      storeNumber: storeNumber ?? this.storeNumber,
      v: v ?? this.v,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fabAddName': fabAddName,
      'fabAddImage': fabAddImage,
      'fabAddDescription': fabAddDescription,
      'fabAddCode': fabAddCode,
      'storeNumber': storeNumber,
      '__v': v,
    };
  }

  factory HomeDiscount.fromJson(Map<String, dynamic> json) {
    return HomeDiscount(
      id: json['_id'] as String?,
      fabAddName: json['fabAddName'] as String?,
      fabAddImage: json['fabAddImage'] as String?,
      fabAddDescription: json['fabAddDescription'] as String?,
      fabAddCode: json['fabAddCode'] as String?,
      storeNumber: json['storeNumber'] as String?,
      v: json['__v'] as int?,
    );
  }
}
