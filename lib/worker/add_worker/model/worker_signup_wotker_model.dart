class WorkerSignUpWorkerModel {
  String? storeNumber;
  String? storeType;
  String? email;
  String? workerProfileImage;
  String? role;
  String? password;
  String? id;
  int? v;
  String? name;
  int? localId;

  WorkerSignUpWorkerModel({
    this.storeNumber,
    this.storeType,
    this.email,
    this.workerProfileImage,
    this.role,
    this.password,
    this.id,
    this.v,
    this.localId,
    this.name,
  });

  WorkerSignUpWorkerModel copyWith({
    String? storeNumber,
    String? storeType,
    String? email,
    String? workerProfileImage,
    String? role,
    String? password,
    String? id,
    String? name,
    int? v,
    int? localId,
  }) {
    return WorkerSignUpWorkerModel(
        storeNumber: storeNumber ?? this.storeNumber,
        storeType: storeType ?? this.storeType,
        email: email ?? this.email,
        workerProfileImage: workerProfileImage ?? this.workerProfileImage,
        role: role ?? this.role,
        password: password ?? this.password,
        id: id ?? this.id,
        v: v ?? this.v,
        name: name ?? this.name,
        localId: localId ?? this.localId);
  }

  Map<String, dynamic> toJson() {
    return {
      // 'storeNumber': storeNumber,
      // 'storeType': storeType,
      'email': email,
      'name': name,
      'id': localId,
      // 'workerProfileImage': workerProfileImage,
      // 'role': role,
      // 'password': password,
      // '_id': id,
      // '__v': v,
    };
  }

  factory WorkerSignUpWorkerModel.fromJson(Map<String, dynamic> json) {
    return WorkerSignUpWorkerModel(
      storeNumber: json['storeNumber'] as String?,
      storeType: json['storeType'] as String?,
      email: json['email'] as String?,
      workerProfileImage: json['workerProfileImage'] as String?,
      role: json['role'] as String?,
      password: json['password'] as String?,
      id: json['_id'] as String?,
      localId: json['id'] as int?,
      v: json['__v'] as int?,
    );
  }

  @override
  String toString() =>
      "Worker(storeNumber: $storeNumber,storeType: $storeType,email: $email,workerProfileImage: $workerProfileImage,role: $role,password: $password,id: $id,v: $v)";

  @override
  int get hashCode => Object.hash(
      storeNumber, storeType, email, workerProfileImage, role, password, id, v);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkerSignUpWorkerModel &&
          runtimeType == other.runtimeType &&
          storeNumber == other.storeNumber &&
          storeType == other.storeType &&
          email == other.email &&
          workerProfileImage == other.workerProfileImage &&
          role == other.role &&
          password == other.password &&
          id == other.id &&
          v == other.v;
}
