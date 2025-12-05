import 'dart:convert';

class StitchingToggleModel {
  String? status;
  bool? problem;
  List<String>? workerVideo;
  List<String>? workerPhoto;
  List<ProblemStatement>? problemStatements;

  StitchingToggleModel({
    this.status,
    this.problem,
    this.problemStatements,
    this.workerPhoto,
    this.workerVideo,
  });

  factory StitchingToggleModel.fromRawJson(String str) => StitchingToggleModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StitchingToggleModel.fromJson(Map<String, dynamic> json) => StitchingToggleModel(
        status: json["status"],
        problem: json["problem"],
        workerVideo: json['workerVideo'] == null ? [] : List<String>.from(json['workerVideo']),
        workerPhoto: json['workerPhoto'] == null ? [] : List<String>.from(json['workerPhoto']),
        problemStatements: json["problemStatements"] == null
            ? []
            : List<ProblemStatement>.from(json["problemStatements"]!.map((x) => ProblemStatement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "problem": problem,
        "workerVideo": workerVideo == null ? [] : List<dynamic>.from(workerVideo!.map((x) => x)),
        "workerPhoto": workerPhoto == null ? [] : List<dynamic>.from(workerPhoto!.map((x) => x)),
        "problemStatements":
            problemStatements == null ? [] : List<dynamic>.from(problemStatements!.map((x) => x.toJson())),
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

  factory ProblemStatement.fromRawJson(String str) => ProblemStatement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProblemStatement.fromJson(Map<String, dynamic> json) => ProblemStatement(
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
