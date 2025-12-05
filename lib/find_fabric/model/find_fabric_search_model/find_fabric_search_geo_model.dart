class FindFabricSearchGeoModel {
  String? lat;
  String? lng;

  FindFabricSearchGeoModel({
    this.lat,
    this.lng,
  });

  FindFabricSearchGeoModel copyWith({
    String? lat,
    String? lng,
  }) {
    return FindFabricSearchGeoModel(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }

  factory FindFabricSearchGeoModel.fromJson(Map<String, dynamic> json) {
    return FindFabricSearchGeoModel(
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
    );
  }

  @override
  String toString() => "Geo(lat: $lat,lng: $lng)";

  @override
  int get hashCode => Object.hash(lat, lng);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FindFabricSearchGeoModel &&
          runtimeType == other.runtimeType &&
          lat == other.lat &&
          lng == other.lng;
}
