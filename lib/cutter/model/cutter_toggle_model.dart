import 'dart:convert';

class CutterToggleModel {
  String? status;
  bool? problem;
  List<ProblemStatement>? problemStatements;

  CutterToggleModel({
    this.status,
    this.problem,
    this.problemStatements,
  });

  factory CutterToggleModel.fromRawJson(String str) =>
      CutterToggleModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CutterToggleModel.fromJson(Map<String, dynamic> json) =>
      CutterToggleModel(
        status: json["status"],
        problem: json["problem"],
        problemStatements: json["problemStatements"] == null
            ? []
            : List<ProblemStatement>.from(json["problemStatements"]!
                .map((x) => ProblemStatement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "problem": problem,
        "problemStatements": problemStatements == null
            ? []
            : List<dynamic>.from(problemStatements!.map((x) => x.toJson())),
      };
}

class ProblemStatement {
  bool? notFound;
  bool? notEnough;
  String? quantity;
  bool? other;
  String? voicerecording;

  ProblemStatement({
    this.notFound,
    this.notEnough,
    this.quantity,
    this.other,
    this.voicerecording,
  });

  factory ProblemStatement.fromRawJson(String str) =>
      ProblemStatement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProblemStatement.fromJson(Map<String, dynamic> json) =>
      ProblemStatement(
        notFound: json["notFound"],
        notEnough: json["notEnough"],
        quantity: json["quantity"],
        other: json["Other"],
        voicerecording: json["voicerecording"],
      );

  Map<String, dynamic> toJson() => {
        "notFound": notFound,
        "notEnough": notEnough,
        "quantity": quantity,
        "Other": other,
        "voicerecording": voicerecording,
      };
}
