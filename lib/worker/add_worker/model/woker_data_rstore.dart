import 'dart:convert';

WorkerDataRestoreModel workerDataRestoreModelFromJson(String str) =>
    WorkerDataRestoreModel.fromJson(json.decode(str));

String workerDataRestoreModelToJson(WorkerDataRestoreModel data) =>
    json.encode(data.toJson());

class WorkerDataRestoreModel {
  final String? name;
  final int? id;
  final String? profilePhoto;
  final String? password;
  final String? email;
  final String? role;

  WorkerDataRestoreModel({
    this.name,
    this.id,
    this.profilePhoto,
    this.password,
    this.email,
    this.role,
  });

  WorkerDataRestoreModel copyWith({
    String? name,
    int? id,
    String? profilePhoto,
    String? password,
    String? email,
    String? role,
  }) =>
      WorkerDataRestoreModel(
        name: name ?? this.name,
        id: id ?? this.id,
        profilePhoto: profilePhoto ?? this.profilePhoto,
        password: password ?? this.password,
        email: email ?? this.email,
        role: role ?? this.role,
      );

  factory WorkerDataRestoreModel.fromJson(Map<String, dynamic> json) =>
      WorkerDataRestoreModel(
        name: json["name"],
        id: json["id"],
        profilePhoto: json["profilePhoto"],
        password: json["password"],
        email: json["email"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "id": id,
        // "profilePhoto": profilePhoto,
        // "password": password,
        "email": email,
        // "role": role,
      };
}
