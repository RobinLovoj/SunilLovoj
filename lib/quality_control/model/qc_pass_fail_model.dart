import 'dart:convert';

class QcPassFailModel {
  String? customerId;
  String? orderId;
  String? productId;
  String? productNumber;
  QcLog? qcLog;

  QcPassFailModel({
    this.customerId,
    this.orderId,
    this.productId,
    this.productNumber,
    this.qcLog,
  });

  QcPassFailModel copyWith({
    String? customerId,
    String? orderId,
    String? productId,
    String? productNumber,
    QcLog? qcLog,
  }) =>
      QcPassFailModel(
        customerId: customerId ?? this.customerId,
        orderId: orderId ?? this.orderId,
        productId: productId ?? this.productId,
        productNumber: productNumber ?? this.productNumber,
        qcLog: qcLog ?? this.qcLog,
      );

  factory QcPassFailModel.fromRawJson(String str) => QcPassFailModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QcPassFailModel.fromJson(Map<String, dynamic> json) => QcPassFailModel(
        customerId: json["customerId"],
        orderId: json["orderId"],
        productId: json["productId"],
        productNumber: json["productNumber"],
        qcLog: json["qcLog"] == null ? null : QcLog.fromJson(json["qcLog"]),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "orderId": orderId,
        "productId": productId,
        "productNumber": productNumber,
        "qcLog": qcLog?.toJson(),
      };
}

class QcLog {
  List<QCStyle>? styles;
  List<QCMesurment>? mesurments;
  List<QCStyle>? contrastStyles;

  QcLog({
    this.styles,
    this.mesurments,
    this.contrastStyles,
  });

  QcLog copyWith({
    List<QCStyle>? styles,
    List<QCMesurment>? mesurments,
    List<QCStyle>? contrastStyles,
  }) =>
      QcLog(
        styles: styles ?? this.styles,
        mesurments: mesurments ?? this.mesurments,
        contrastStyles: contrastStyles ?? this.contrastStyles,
      );

  factory QcLog.fromRawJson(String str) => QcLog.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QcLog.fromJson(Map<String, dynamic> json) => QcLog(
        styles: json["styles"] == null ? [] : List<QCStyle>.from(json["styles"]!.map((x) => QCStyle.fromJson(x))),
        mesurments: json["mesurments"] == null
            ? []
            : List<QCMesurment>.from(json["mesurments"]!.map((x) => QCMesurment.fromJson(x))),
        contrastStyles: json["contrastStyles"] == null
            ? []
            : List<QCStyle>.from(json["contrastStyles"]!.map((x) => QCStyle.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "contrastStyles": contrastStyles == null ? [] : List<dynamic>.from(contrastStyles!.map((x) => x.toJson())),
      };
}

class QCStyle {
  String? styleName;
  bool? qcCheck;

  QCStyle({
    this.styleName,
    this.qcCheck,
  });

  QCStyle copyWith({
    String? styleName,
    bool? qcCheck,
  }) =>
      QCStyle(
        styleName: styleName ?? this.styleName,
        qcCheck: qcCheck ?? this.qcCheck,
      );

  factory QCStyle.fromRawJson(String str) => QCStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QCStyle.fromJson(Map<String, dynamic> json) => QCStyle(
        styleName: json["styleName"],
        qcCheck: json["qcCheck"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "qcCheck": qcCheck,
      };
}

class QCMesurment {
  String? mesurmentName;
  bool? qcCheck;
  String? size;

  QCMesurment({
    this.mesurmentName,
    this.qcCheck,
    this.size,
  });

  QCMesurment copyWith({
    String? mesurmentName,
    bool? qcCheck,
    String? size,
  }) =>
      QCMesurment(
        mesurmentName: mesurmentName ?? this.mesurmentName,
        qcCheck: qcCheck ?? this.qcCheck,
        size: size ?? this.size,
      );

  factory QCMesurment.fromRawJson(String str) => QCMesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QCMesurment.fromJson(Map<String, dynamic> json) => QCMesurment(
        mesurmentName: json["mesurmentName"],
        qcCheck: json["qcCheck"],
        size: json["size"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "qcCheck": qcCheck,
        "size": size,
      };
}
