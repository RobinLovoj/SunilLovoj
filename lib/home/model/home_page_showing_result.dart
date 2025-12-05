class HomePageShowingResults {
  int? from;
  int? to;

  HomePageShowingResults({
    this.from,
    this.to,
  });

  HomePageShowingResults copyWith({
    int? from,
    int? to,
  }) {
    return HomePageShowingResults(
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

  factory HomePageShowingResults.fromJson(Map<dynamic, dynamic> json) {
    return HomePageShowingResults(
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
      other is HomePageShowingResults &&
          runtimeType == other.runtimeType &&
          from == other.from &&
          to == other.to;
}
