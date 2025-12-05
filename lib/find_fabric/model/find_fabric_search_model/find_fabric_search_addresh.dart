import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_geo_model.dart';

class FindFabricSearchModelAddress {
  String? street;
  String? suite;
  String? city;
  String? zipcode;
  FindFabricSearchGeoModel? geo;

  FindFabricSearchModelAddress({
    this.street,
    this.suite,
    this.city,
    this.zipcode,
    this.geo,
  });

  FindFabricSearchModelAddress copyWith({
    String? street,
    String? suite,
    String? city,
    String? zipcode,
    FindFabricSearchGeoModel? geo,
  }) {
    return FindFabricSearchModelAddress(
      street: street ?? this.street,
      suite: suite ?? this.suite,
      city: city ?? this.city,
      zipcode: zipcode ?? this.zipcode,
      geo: geo ?? this.geo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'suite': suite,
      'city': city,
      'zipcode': zipcode,
      'geo': geo,
    };
  }

  factory FindFabricSearchModelAddress.fromJson(Map<String, dynamic> json) {
    return FindFabricSearchModelAddress(
      street: json['street'] as String?,
      suite: json['suite'] as String?,
      city: json['city'] as String?,
      zipcode: json['zipcode'] as String?,
      geo: json['geo'] == null
          ? null
          : FindFabricSearchGeoModel.fromJson(
              json['geo'] as Map<String, dynamic>),
    );
  }

  @override
  String toString() =>
      "Address(street: $street,suite: $suite,city: $city,zipcode: $zipcode,geo: $geo)";

  @override
  int get hashCode => Object.hash(street, suite, city, zipcode, geo);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FindFabricSearchModelAddress &&
          runtimeType == other.runtimeType &&
          street == other.street &&
          suite == other.suite &&
          city == other.city &&
          zipcode == other.zipcode &&
          geo == other.geo;
}
