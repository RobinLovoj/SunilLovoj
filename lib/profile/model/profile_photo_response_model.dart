import 'dart:convert';

class ProfilePhotosResponseModel {
    bool? success;
    String? message;
    List<AdminProfileImage>? adminProfileImages;

    ProfilePhotosResponseModel({
        this.success,
        this.message,
        this.adminProfileImages,
    });

    factory ProfilePhotosResponseModel.fromRawJson(String str) => ProfilePhotosResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProfilePhotosResponseModel.fromJson(Map<String, dynamic> json) => ProfilePhotosResponseModel(
        success: json["success"],
        message: json["message"],
        adminProfileImages: json["adminProfileImages"] == null ? [] : List<AdminProfileImage>.from(json["adminProfileImages"]!.map((x) => AdminProfileImage.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "adminProfileImages": adminProfileImages == null ? [] : List<dynamic>.from(adminProfileImages!.map((x) => x.toJson())),
    };
}

class AdminProfileImage {
    List<List<String>>? adminPersonalPhotos;
    List<List<String>>? adminBusinessPhotos;

    AdminProfileImage({
        this.adminPersonalPhotos,
        this.adminBusinessPhotos,
    });

    factory AdminProfileImage.fromRawJson(String str) => AdminProfileImage.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AdminProfileImage.fromJson(Map<String, dynamic> json) => AdminProfileImage(
        adminPersonalPhotos: json["adminPersonalPhotos"] == null ? [] : List<List<String>>.from(json["adminPersonalPhotos"]!.map((x) => List<String>.from(x.map((x) => x)))),
        adminBusinessPhotos: json["adminBusinessPhotos"] == null ? [] :  List<List<String>>.from(json["adminBusinessPhotos"]!.map((x) => List<String>.from(x.map((x) => x)))),
    );

    Map<String, dynamic> toJson() => {
        "adminPersonalPhotos": adminPersonalPhotos == null ? [] : List<dynamic>.from(adminPersonalPhotos!.map((x) => List<dynamic>.from(x.map((x) => x)))),
        "adminBusinessPhotos": adminBusinessPhotos == null ? [] : List<dynamic>.from(adminBusinessPhotos!.map((x) => List<dynamic>.from(x.map((x) => x)))),
    };
}
