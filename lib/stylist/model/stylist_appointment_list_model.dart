import 'dart:convert';

class StylistAssignedAppointments {
  bool? success;
  List<Appointment>? currentAppointments;
  List<Appointment>? futureAppointments;
  List<Appointment>? completedAppointments;

  StylistAssignedAppointments({
    this.success,
    this.currentAppointments,
    this.futureAppointments,
    this.completedAppointments,
  });

  factory StylistAssignedAppointments.fromRawJson(String str) => StylistAssignedAppointments.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistAssignedAppointments.fromJson(Map<String, dynamic> json) => StylistAssignedAppointments(
        success: json["success"],
        currentAppointments: json["current_appointments"] == null
            ? []
            : List<Appointment>.from(json["current_appointments"]!.map((x) => Appointment.fromJson(x))),
        futureAppointments: json["future_appointments"] == null
            ? []
            : List<Appointment>.from(json["future_appointments"]!.map((x) => Appointment.fromJson(x))),
        completedAppointments: json["completed_appointments"] == null
            ? []
            : List<Appointment>.from(json["completed_appointments"]!.map((x) => Appointment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "current_appointments":
            currentAppointments == null ? [] : List<dynamic>.from(currentAppointments!.map((x) => x.toJson())),
        "future_appointments":
            futureAppointments == null ? [] : List<dynamic>.from(futureAppointments!.map((x) => x.toJson())),
        "completed_appointments":
            completedAppointments == null ? [] : List<dynamic>.from(completedAppointments!.map((x) => x.toJson())),
      };
}

class Appointment {
  String? id;
  String? startTime;
  String? endTime;
  String? type;
  String? appointmentDate;
  String? appointment_number;
  String? status;
  AddressLocation? location;
  String? orderId;
  String? createdAt;
  String? updatedAt;
  int? v;
  StylistData? stylistData;
  AppointmentCustomerData? customerData;
  AddressData? addressData;

  Appointment({
    this.id,
    this.type,
    this.startTime,
    this.appointment_number,
    this.endTime,
    this.appointmentDate,
    this.status,
    this.location,
    this.orderId,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.stylistData,
    this.customerData,
    this.addressData,
  });

  factory Appointment.fromRawJson(String str) => Appointment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
        id: json["_id"],
        startTime: json["start_time"],
        endTime: json["end_time"],
        appointment_number: json['appointment_number'],
        type: json['type'],
        appointmentDate: json["appointment_date"],
        status: json["status"],
        location: json["location"] == null ? null : AddressLocation.fromJson(json["location"]),
        orderId: json["order_id"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        stylistData: json["stylist_data"] == null ? null : StylistData.fromJson(json["stylist_data"]),
        customerData: json["customer_data"] == null ? null : AppointmentCustomerData.fromJson(json["customer_data"]),
        addressData: json["address_data"] == null ? null : AddressData.fromJson(json["address_data"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "start_time": startTime,
        "end_time": endTime,
        "type": type,
        "appointment_number": appointment_number,
        "appointment_date": appointmentDate,
        "status": status,
        "location": location?.toJson(),
        "order_id": orderId,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "stylist_data": stylistData?.toJson(),
        "customer_data": customerData?.toJson(),
        "address_data": addressData?.toJson(),
      };
}

class AddressData {
  String? id;
  String? customerId;
  String? fullName;
  String? email;
  String? mobileNumber;
  String? address1;
  String? landmark;
  int? pincode;
  String? cityName;
  String? state;
  String? country;
  bool? defaultAddress;
  int? v;

  AddressData({
    this.id,
    this.customerId,
    this.fullName,
    this.email,
    this.mobileNumber,
    this.address1,
    this.landmark,
    this.pincode,
    this.cityName,
    this.state,
    this.country,
    this.defaultAddress,
    this.v,
  });

  factory AddressData.fromRawJson(String str) => AddressData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressData.fromJson(Map<String, dynamic> json) => AddressData(
        id: json["_id"],
        customerId: json["customer_id"],
        fullName: json["full_name"],
        email: json["email"],
        mobileNumber: json["mobile_number"],
        address1: json["address_1"],
        landmark: json["landmark"],
        pincode: json["pincode"],
        cityName: json["city_name"],
        state: json["state"],
        country: json["country"],
        defaultAddress: json["default_address"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "customer_id": customerId,
        "full_name": fullName,
        "email": email,
        "mobile_number": mobileNumber,
        "address_1": address1,
        "landmark": landmark,
        "pincode": pincode,
        "city_name": cityName,
        "state": state,
        "country": country,
        "default_address": defaultAddress,
        "__v": v,
      };
}

class AppointmentCustomerData {
  String? id;
  String? email;
  String? type;
  String? mobileNumber;
  String? name;
  String? role;
  String? createdAt;
  String? updatedAt;
  int? v;
  String? otp;
  String? otpSentAt;

  AppointmentCustomerData({
    this.id,
    this.email,
    this.type,
    this.mobileNumber,
    this.name,
    this.role,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.otp,
    this.otpSentAt,
  });

  factory AppointmentCustomerData.fromRawJson(String str) => AppointmentCustomerData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AppointmentCustomerData.fromJson(Map<String, dynamic> json) => AppointmentCustomerData(
        id: json["_id"],
        email: json["email"],
        type: json["type"],
        mobileNumber: json["mobileNumber"],
        name: json["name"],
        role: json["role"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        otp: json["otp"],
        otpSentAt: json["otpSentAt"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "type": type,
        "mobileNumber": mobileNumber,
        "name": name,
        "role": role,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "otp": otp,
        "otpSentAt": otpSentAt,
      };
}

class AddressLocation {
  String? type;
  List<double>? coordinates;

  AddressLocation({
    this.type,
    this.coordinates,
  });

  factory AddressLocation.fromRawJson(String str) => AddressLocation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressLocation.fromJson(Map<String, dynamic> json) => AddressLocation(
        type: json["type"],
        coordinates:
            json["coordinates"] == null ? [] : List<double>.from(json["coordinates"]!.map((x) => x?.toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null ? [] : List<dynamic>.from(coordinates!.map((x) => x)),
      };
}

class StylistData {
  String? id;
  String? email;
  String? name;

  StylistData({
    this.id,
    this.email,
    this.name,
  });

  factory StylistData.fromRawJson(String str) => StylistData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistData.fromJson(Map<String, dynamic> json) => StylistData(
        id: json["_id"],
        email: json["email"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "name": name,
      };
}
