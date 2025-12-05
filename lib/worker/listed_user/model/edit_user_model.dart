class EditUserModel {
  bool? success;
  String? message;
  Worker? worker;

  EditUserModel({
    this.success,
    this.message,
    this.worker,
  });

  EditUserModel copyWith({
    bool? success,
    String? message,
    Worker? worker,
  }) {
    return EditUserModel(
      success: success ?? this.success,
      message: message ?? this.message,
      worker: worker ?? this.worker,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'worker': worker,
    };
  }

  factory EditUserModel.fromJson(Map<String, dynamic> json) {
    return EditUserModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      worker: json['worker'] == null ? null : Worker.fromJson(json['worker'] as Map<String, dynamic>),
    );
  }

  @override
  String toString() => "EditUserModel(success: $success,message: $message,worker: $worker)";

  @override
  int get hashCode => Object.hash(success, message, worker);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is EditUserModel && runtimeType == other.runtimeType && success == other.success && message == other.message && worker == other.worker;
}

class Worker {
  String? id;
  String? storeNumber;
  String? storeType;
  String? name;
  String? email;
  String? workerProfileImage;
  String? role;
  String? joiningDate;
  String? salary;
  String? address;
  String? aadharCardFront;
  String? aadharCardBack;
  String? panCardFront;
  String? employmentDocumentPdf1;
  String? employmentDocumentPdf2;
  String? otherDocument1;
  String? otherDocument2;
  int? v;

  Worker({
    this.id,
    this.storeNumber,
    this.storeType,
    this.name,
    this.email,
    this.workerProfileImage,
    this.role,
    this.joiningDate,
    this.salary,
    this.address,
    this.aadharCardFront,
    this.aadharCardBack,
    this.panCardFront,
    this.employmentDocumentPdf1,
    this.employmentDocumentPdf2,
    this.otherDocument1,
    this.otherDocument2,
    this.v,
  });

  Worker copyWith({
    String? id,
    String? storeNumber,
    String? storeType,
    String? name,
    String? email,
    String? workerProfileImage,
    String? role,
    String? joiningDate,
    String? salary,
    String? address,
    String? aadharCardFront,
    String? aadharCardBack,
    String? panCardFront,
    String? employmentDocumentPdf1,
    String? employmentDocumentPdf2,
    String? otherDocument1,
    String? otherDocument2,
    int? v,
  }) {
    return Worker(
      id: id ?? this.id,
      storeNumber: storeNumber ?? this.storeNumber,
      storeType: storeType ?? this.storeType,
      name: name ?? this.name,
      email: email ?? this.email,
      workerProfileImage: workerProfileImage ?? this.workerProfileImage,
      role: role ?? this.role,
      joiningDate: joiningDate ?? this.joiningDate,
      salary: salary ?? this.salary,
      address: address ?? this.address,
      aadharCardFront: aadharCardFront ?? this.aadharCardFront,
      aadharCardBack: aadharCardBack ?? this.aadharCardBack,
      panCardFront: panCardFront ?? this.panCardFront,
      employmentDocumentPdf1: employmentDocumentPdf1 ?? this.employmentDocumentPdf1,
      employmentDocumentPdf2: employmentDocumentPdf2 ?? this.employmentDocumentPdf2,
      otherDocument1: otherDocument1 ?? this.otherDocument1,
      otherDocument2: otherDocument2 ?? this.otherDocument2,
      v: v ?? this.v,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'storeNumber': storeNumber,
      'storeType': storeType,
      'name': name,
      'email': email,
      'workerProfileImage': workerProfileImage,
      'role': role,
      'joiningDate': joiningDate,
      'salary': salary,
      'address': address,
      'aadharCardFront': aadharCardFront,
      'aadharCardBack': aadharCardBack,
      'panCardFront': panCardFront,
      'employmentDocumentPdf1': employmentDocumentPdf1,
      'employmentDocumentPdf2': employmentDocumentPdf2,
      'otherDocument1': otherDocument1,
      'otherDocument2': otherDocument2,
      '__v': v,
    };
  }

  factory Worker.fromJson(Map<String, dynamic> json) {
    return Worker(
      id: json['_id'].toString(),
      storeNumber: json['storeNumber'].toString(),
      storeType: json['storeType'].toString(),
      name: json['name'].toString(),
      email: json['email'].toString(),
      workerProfileImage: json['workerProfileImage'].toString(),
      role: json['role'].toString(),
      joiningDate: json['joiningDate'].toString(),
      salary: json['salary'].toString(),
      address: json['address'].toString(),
      aadharCardFront: json['aadharCardFront'].toString(),
      aadharCardBack: json['aadharCardBack'].toString(),
      panCardFront: json['panCardFront'].toString(),
      employmentDocumentPdf1: json['employmentDocumentPdf1'].toString(),
      employmentDocumentPdf2: json['employmentDocumentPdf2'].toString(),
      otherDocument1: json['otherDocument1'].toString(),
      otherDocument2: json['otherDocument2'].toString(),
      v: json['__v'] as int?,
    );
  }

  @override
  String toString() =>
      "Worker(id: $id,storeNumber: $storeNumber,storeType: $storeType,name: $name,email: $email,workerProfileImage: $workerProfileImage,role: $role,joiningDate: $joiningDate,salary: $salary,address: $address,aadharCardFront: $aadharCardFront,aadharCardBack: $aadharCardBack,panCardFront: $panCardFront,employmentDocumentPdf1: $employmentDocumentPdf1,employmentDocumentPdf2: $employmentDocumentPdf2,otherDocument1: $otherDocument1,otherDocument2: $otherDocument2,v: $v)";

  @override
  int get hashCode => Object.hash(id, storeNumber, storeType, name, email, workerProfileImage, role, joiningDate, salary, address, aadharCardFront, aadharCardBack, panCardFront,
      employmentDocumentPdf1, employmentDocumentPdf2, otherDocument1, otherDocument2, v);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Worker &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          storeNumber == other.storeNumber &&
          storeType == other.storeType &&
          name == other.name &&
          email == other.email &&
          workerProfileImage == other.workerProfileImage &&
          role == other.role &&
          joiningDate == other.joiningDate &&
          salary == other.salary &&
          address == other.address &&
          aadharCardFront == other.aadharCardFront &&
          aadharCardBack == other.aadharCardBack &&
          panCardFront == other.panCardFront &&
          employmentDocumentPdf1 == other.employmentDocumentPdf1 &&
          employmentDocumentPdf2 == other.employmentDocumentPdf2 &&
          otherDocument1 == other.otherDocument1 &&
          otherDocument2 == other.otherDocument2 &&
          v == other.v;
}
