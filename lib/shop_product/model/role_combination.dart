class RoleCombinations {
  int? rollLength;
  String? rollIdentity;
  int? beforeDiscount;
  double? afterDiscount;

  RoleCombinations({
    this.rollLength,
    this.rollIdentity,
    this.beforeDiscount,
    this.afterDiscount,
  });

  RoleCombinations copyWith({
    int? rollLength,
    String? rollIdentity,
    int? beforeDiscount,
    double? afterDiscount,
  }) {
    return RoleCombinations(
      rollLength: rollLength ?? this.rollLength,
      rollIdentity: rollIdentity ?? this.rollIdentity,
      beforeDiscount: beforeDiscount ?? this.beforeDiscount,
      afterDiscount: afterDiscount ?? this.afterDiscount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rollLength': rollLength,
      'rollIdentity': rollIdentity,
      'beforeDiscount': beforeDiscount,
      'afterDiscount': afterDiscount,
    };
  }

  factory RoleCombinations.fromJson(Map<String, dynamic> json) {
    return RoleCombinations(
      rollLength: json['rollLength'] as int?,
      rollIdentity: json['rollIdentity'] as String?,
      beforeDiscount: json['beforeDiscount'] as int?,
      afterDiscount: json['afterDiscount'] as double?,
    );
  }

  @override
  String toString() =>
      "Combinations(rollLength: $rollLength,rollIdentity: $rollIdentity,beforeDiscount: $beforeDiscount,afterDiscount: $afterDiscount)";

  @override
  int get hashCode =>
      Object.hash(rollLength, rollIdentity, beforeDiscount, afterDiscount);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoleCombinations &&
          runtimeType == other.runtimeType &&
          rollLength == other.rollLength &&
          rollIdentity == other.rollIdentity &&
          beforeDiscount == other.beforeDiscount &&
          afterDiscount == other.afterDiscount;
}
