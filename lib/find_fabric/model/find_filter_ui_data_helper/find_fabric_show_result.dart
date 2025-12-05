class FindFabricShowingResults {
  int? from;
  int? to;

  FindFabricShowingResults({
    this.from,
    this.to,
  });

  FindFabricShowingResults copyWith({
    int? from,
    int? to,
  }) {
    return FindFabricShowingResults(
      from: from ?? this.from,
      to: to ?? this.to,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'from': from,
      'to': to,
    };
  }

  factory FindFabricShowingResults.fromJson(Map<String, dynamic> json) {
    return FindFabricShowingResults(
      from: json['from'] as int?,
      to: json['to'] as int?,
    );
  }

  @override
  String toString() => "ShowingResults(from: $from,to: $to)";

  @override
  int get hashCode => Object.hash(from, to);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FindFabricShowingResults &&
          runtimeType == other.runtimeType &&
          from == other.from &&
          to == other.to;
}
