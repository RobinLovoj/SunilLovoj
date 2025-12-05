import 'dart:convert';

class CscModel {
  int? id;
  String? name;
  String? emoji;
  String? emojiU;
  List<CSState>? state;

  CscModel({
    this.id,
    this.name,
    this.emoji,
    this.emojiU,
    this.state,
  });

  factory CscModel.fromRawJson(String str) =>
      CscModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CscModel.fromJson(Map<String, dynamic> json) => CscModel(
        id: json["id"],
        name: json["name"],
        emoji: json["emoji"],
        emojiU: json["emojiU"],
        state: json["state"] == null
            ? []
            : List<CSState>.from(
                json["state"]!.map((x) => CSState.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "emoji": emoji,
        "emojiU": emojiU,
        "state": state == null
            ? []
            : List<dynamic>.from(state!.map((x) => x.toJson())),
      };
}

class CSState {
  int? id;
  String? name;
  int? countryId;
  List<City>? city;

  CSState({
    this.id,
    this.name,
    this.countryId,
    this.city,
  });

  factory CSState.fromRawJson(String str) => CSState.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CSState.fromJson(Map<String, dynamic> json) => CSState(
        id: json["id"],
        name: json["name"],
        countryId: json["country_id"],
        city: json["city"] == null
            ? []
            : List<City>.from(json["city"]!.map((x) => City.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "country_id": countryId,
        "city": city == null
            ? []
            : List<dynamic>.from(city!.map((x) => x.toJson())),
      };
}

class City {
  int? id;
  String? name;
  int? stateId;

  City({
    this.id,
    this.name,
    this.stateId,
  });

  factory City.fromRawJson(String str) => City.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory City.fromJson(Map<String, dynamic> json) => City(
        id: json["id"],
        name: json["name"],
        stateId: json["state_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "state_id": stateId,
      };
}
