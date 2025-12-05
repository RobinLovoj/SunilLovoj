class WorkerWorkerModel {
  String? id;
  String? storeNumber;
  String? storeType;
  String? email;
  String? workerProfileImage;
  String? role;
  int? v;

  WorkerWorkerModel({
    this.id,
    this.storeNumber,
    this.storeType,
    this.email,
    this.workerProfileImage,
    this.role,
    this.v,
  });

  WorkerWorkerModel copyWith({
    String? id,
    String? storeNumber,
    String? storeType,
    String? email,
    String? workerProfileImage,
    String? role,
    int? v,
  }) {
    return WorkerWorkerModel(
      id: id ?? this.id,
      storeNumber: storeNumber ?? this.storeNumber,
      storeType: storeType ?? this.storeType,
      email: email ?? this.email,
      workerProfileImage: workerProfileImage ?? this.workerProfileImage,
      role: role ?? this.role,
      v: v ?? this.v,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'storeNumber': storeNumber,
      'storeType': storeType,
      'email': email,
      'workerProfileImage': workerProfileImage,
      'role': role,
      '__v': v,
    };
  }

  factory WorkerWorkerModel.fromJson(Map<String, dynamic> json) {
    return WorkerWorkerModel(
      id: json['_id'] as String?,
      storeNumber: json['storeNumber'] as String?,
      storeType: json['storeType'] as String?,
      email: json['email'] as String?,
      workerProfileImage: json['workerProfileImage'] as String?,
      role: json['role'] as String?,
      v: json['__v'] as int?,
    );
  }

  @override
  String toString() =>
      "Worker(id: $id,storeNumber: $storeNumber,storeType: $storeType,email: $email,workerProfileImage: $workerProfileImage,role: $role,v: $v)";

  @override
  int get hashCode => Object.hash(
      id, storeNumber, storeType, email, workerProfileImage, role, v);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkerWorkerModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          storeNumber == other.storeNumber &&
          storeType == other.storeType &&
          email == other.email &&
          workerProfileImage == other.workerProfileImage &&
          role == other.role &&
          v == other.v;
}
