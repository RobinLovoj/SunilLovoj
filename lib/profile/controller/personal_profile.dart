// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';

class PersonalProfileAdharCardImage extends ValueNotifier<UserData> {
  PersonalProfileAdharCardImage(super.value);

  isVisible() {
    value.isAdharFrontImageVisible != value.isAdharFrontImageVisible;
  }

  String frontPath() => value.adharCardFront ?? '';

  String backPath() => value.adharCardBack ?? '';
}

class UserData {
  String? adharCardFront;
  String? adharCardBack;
  bool? isAdharFrontImageVisible;
  bool? isAdharBackImageVisible;
  String? panCardPath;
  bool? isPanFrontImageVisible;
  bool? isResidenceImageVisible;
  String? passPortPath;
  bool? isPashPortVisible;
  String? banckStatementPdf;
  String? banckStatementImg;
  String? panCard;
  String? selesRecord;

  UserData(
      {this.adharCardFront,
      this.adharCardBack,
      this.isAdharFrontImageVisible,
      this.isAdharBackImageVisible,
      this.isPanFrontImageVisible,
      this.isResidenceImageVisible,
      this.panCardPath,
      this.isPashPortVisible,
      this.passPortPath,
      this.panCard,
      this.banckStatementImg,
      this.banckStatementPdf,
      this.selesRecord});

  UserData copyWith({
    String? front,
    String? back,
    String? pdf,
    String? img,
    bool? isImageVisible,
  }) {
    return UserData(
      adharCardFront: front ?? this.adharCardFront,
      adharCardBack: back ?? this.adharCardBack,
      banckStatementPdf: pdf ?? this.banckStatementPdf,
      banckStatementImg: img ?? this.banckStatementImg,
      panCard: img ?? this.panCard,
      selesRecord: img ?? this.selesRecord,
      isAdharFrontImageVisible: isImageVisible ?? this.isAdharFrontImageVisible,
    );
  }
}

class BussinessProfileData extends ValueNotifier<BussinessUserData> {
  BussinessProfileData(super.value);

  isVisible() {
    value.isBankStatementPdfVisible != value.isBankStatementPdfVisible;
  }

  String pdfPath() => value.bankStatementPdf ?? '';

  String imgPath() => value.banckStatementImg ?? '';
}

class BussinessUserData {
  bool? isBankStatementPdfVisible;
  bool? isbankStatementImgVisible;
  bool? isPancardVisible;
  bool? isSeleseRecordVisible;
  bool? isGstVisible;
  bool? isVisitingCard;
  bool? isCardShopVisible;
  bool? isShop;
  bool? photoAny;
  bool? otherBusiness;
  bool? uploadPicWithShopVisible;
  String? bankStatementPdf;
  String? banckStatementImg;

  String? panCard;
  String? selesRecord;
  String? uploadPicWithShop;
  String? gst;
  String? visitingCard;
  String? shopPhoto;
  String? otherBusinessProof;

  BussinessUserData({
    this.isBankStatementPdfVisible,
    this.isbankStatementImgVisible,
    this.isPancardVisible,
    this.isSeleseRecordVisible,
    this.uploadPicWithShopVisible,
    this.panCard,
    this.banckStatementImg,
    this.bankStatementPdf,
    this.selesRecord,
    this.uploadPicWithShop,
    this.gst,
    this.isCardShopVisible,
    this.isGstVisible,
    this.isShop,
    this.isVisitingCard,
    this.otherBusiness,
    this.otherBusinessProof,
    this.photoAny,
    this.shopPhoto,
    this.visitingCard,
  });

  BussinessUserData copyWith({
    String? pdf,
    String? img,
    bool? isImageVisible,
  }) {
    return BussinessUserData(
      bankStatementPdf: pdf ?? this.bankStatementPdf,
      banckStatementImg: img ?? this.banckStatementImg,
      panCard: img ?? this.panCard,
      selesRecord: img ?? this.selesRecord,
      uploadPicWithShop: img ?? this.uploadPicWithShop,
    );
  }
}
