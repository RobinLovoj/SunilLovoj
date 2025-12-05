// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class StylistAllOrdes {
  bool? success;
  String? message;
  int? totalCount;
  String? page;
  ShowingResult? showingResult;
  int? count;
  List<Appointment>? appointments;

  StylistAllOrdes({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResult,
    this.count,
    this.appointments,
  });

  factory StylistAllOrdes.fromRawJson(String str) =>
      StylistAllOrdes.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistAllOrdes.fromJson(Map<String, dynamic> json) =>
      StylistAllOrdes(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResult: json["showingResult"] == null
            ? null
            : ShowingResult.fromJson(json["showingResult"]),
        count: json["count"],
        appointments: json["appointments"] == null
            ? []
            : List<Appointment>.from(
                json["appointments"]!.map((x) => Appointment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResult": showingResult?.toJson(),
        "count": count,
        "appointments": appointments == null
            ? []
            : List<dynamic>.from(appointments!.map((x) => x.toJson())),
      };
}

class Appointment {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  String? orderNumber;
  bool? measurmentpresent;
  bool? acceptappointement;
  DateTime? appointmentDate;
  String? appointmentTimeSlot;
  bool? offlineAppointment;
  bool? onlineAppointment;
  bool? onlineAppointmentForWholeProcess;
  bool? offlineAppointmentForWholeProcess;
  int? serviceCharges;
  String? customerName;
  String? customerNumber;
  String? customerEmail;
  String? location;
  String? customerFullAddress;
  String? description;
  String? timer;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Appointment({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
    this.orderNumber,
    this.measurmentpresent,
    this.acceptappointement,
    this.appointmentDate,
    this.appointmentTimeSlot,
    this.offlineAppointment,
    this.onlineAppointment,
    this.onlineAppointmentForWholeProcess,
    this.offlineAppointmentForWholeProcess,
    this.serviceCharges,
    this.customerName,
    this.customerNumber,
    this.customerEmail,
    this.location,
    this.customerFullAddress,
    this.description,
    this.timer,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Appointment.fromRawJson(String str) =>
      Appointment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        orderNumber:
            json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        measurmentpresent: json["measurmentpresent"],
        acceptappointement: json["acceptappointement"],
        appointmentDate: json["appointmentDate"] == null
            ? null
            : DateTime.parse(json["appointmentDate"]),
        appointmentTimeSlot: json["appointmentTimeSlot"],
        offlineAppointment: json["offlineAppointment"],
        onlineAppointment: json["onlineAppointment"],
        onlineAppointmentForWholeProcess:
            json["onlineAppointmentForWholeProcess"],
        offlineAppointmentForWholeProcess:
            json["offlineAppointmentForWholeProcess"],
        serviceCharges: json["serviceCharges"],
        customerName: json["CustomerName"],
        customerNumber: json["CustomerNumber"],
        customerEmail: json["CustomerEmail"],
        location: json["location"],
        timer: json['timer'],
        customerFullAddress: json["customerFullAddress"],
        description: json["Description"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "orderNumber": orderNumber,
        "measurmentpresent": measurmentpresent,
        "acceptappointement": acceptappointement,
        "appointmentDate": appointmentDate != null
            ? "${appointmentDate!.year.toString().padLeft(4, '0')}-${appointmentDate!.month.toString().padLeft(2, '0')}-${appointmentDate!.day.toString().padLeft(2, '0')}"
            : null,
        "appointmentTimeSlot": appointmentTimeSlot,
        "offlineAppointment": offlineAppointment,
        "onlineAppointment": onlineAppointment,
        "onlineAppointmentForWholeProcess": onlineAppointmentForWholeProcess,
        "offlineAppointmentForWholeProcess": offlineAppointmentForWholeProcess,
        "serviceCharges": serviceCharges,
        "CustomerName": customerName,
        "CustomerNumber": customerNumber,
        "CustomerEmail": customerEmail,
        "location": location,
        "timer": timer,
        "customerFullAddress": customerFullAddress,
        "Description": description,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class ShowingResult {
  int? from;
  int? to;

  ShowingResult({
    this.from,
    this.to,
  });

  factory ShowingResult.fromRawJson(String str) =>
      ShowingResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResult.fromJson(Map<String, dynamic> json) => ShowingResult(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
