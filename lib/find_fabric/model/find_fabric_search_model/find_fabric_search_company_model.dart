class FindFabricSearchCompanyModel {
  String? name;
  String? catchPhrase;
  String? bs;

  FindFabricSearchCompanyModel({
    this.name,
    this.catchPhrase,
    this.bs,
  });

  FindFabricSearchCompanyModel copyWith({
    String? name,
    String? catchPhrase,
    String? bs,
  }) {
    return FindFabricSearchCompanyModel(
      name: name ?? this.name,
      catchPhrase: catchPhrase ?? this.catchPhrase,
      bs: bs ?? this.bs,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'catchPhrase': catchPhrase,
      'bs': bs,
    };
  }

  factory FindFabricSearchCompanyModel.fromJson(Map<String, dynamic> json) {
    return FindFabricSearchCompanyModel(
      name: json['name'] as String?,
      catchPhrase: json['catchPhrase'] as String?,
      bs: json['bs'] as String?,
    );
  }

  @override
  String toString() => "Company(name: $name,catchPhrase: $catchPhrase,bs: $bs)";

  @override
  int get hashCode => Object.hash(name, catchPhrase, bs);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FindFabricSearchCompanyModel &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          catchPhrase == other.catchPhrase &&
          bs == other.bs;
}
