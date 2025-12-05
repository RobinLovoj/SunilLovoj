// // ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:lovoj/app/aap_validations/validation_mixin.dart';
// import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
// import 'package:lovoj/app/app_bar/reusable_appbar.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/app_svg_images/svg_images.dart';
// import 'package:lovoj/localization/app_localization.dart';
// import 'package:lovoj/profile/bloc/profile_bloc.dart';
// import 'package:lovoj/profile/controller/personal_profile.dart';
// import 'package:lovoj/profile/event/business_profile_event.dart';
// import 'package:lovoj/profile/model/profile_model.dart';
// import 'package:lovoj/profile/preseantation/personal_profile_page.dart';
// import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

// class FactoryInformationPage extends StatefulWidget {
//   final BusinessProfileDatum? businessProfileDatumUser;
//   FactoryInformationPage({
//     this.businessProfileDatumUser,
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<FactoryInformationPage> createState() => _FactoryInformationPageState();
// }

// class _FactoryInformationPageState extends State<FactoryInformationPage> with ValidationMixin {
//   TextEditingController street = TextEditingController();
//   BussinessProfileData businessProfileData = BussinessProfileData(BussinessUserData(
//     isBankStatementPdfVisible: false,
//     isbankStatementImgVisible: false,
//     isPancardVisible: false,
//     isSeleseRecordVisible: false,
//     uploadPicWithShopVisible: false,
//   ));

//   AdharCardImagePath adharCardImagePtah = AdharCardImagePath();
//   TextEditingController name = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController phone = TextEditingController();
//   TextEditingController nomineePersonalProfile = TextEditingController();
//   TextEditingController nomineeNumber = TextEditingController();
//   TextEditingController adharCardNumber = TextEditingController();
//   ValueNotifier<String> image = ValueNotifier('');
//   TextEditingController city = TextEditingController();

//   TextEditingController address = TextEditingController();

//   TextEditingController pincode = TextEditingController();
//   String? shopImage;
//   final _formKey = GlobalKey<FormState>();
//   bool isFrontImageUploaded = false;

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xffFFFFFF),
//       appBar: ReusableAppBar(
//         leading: ReusableSvg(
//           imageName: SvgImages.backbutton,
//           onTap: () {
//             Navigator.pop(context);
//           },
//         ),
//         title: ReusableText(
//           text: getTranslated('factoryname', context),
//           fontSize: 20.sp,
//           fontWeight: FontWeight.w400,
//         ),
//       ),
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               ReusableButton(
//                 onPressed: () {
//                   setState(() {
//                     shopImage = widget.businessProfileDatumUser?.uploadSelfieWithShop;
//                     name = TextEditingController(text: widget.businessProfileDatumUser?.businessName);

//                     email = TextEditingController(text: widget.businessProfileDatumUser?.businessEmail);

//                     // phone = TextEditingController(text: (widget.businessProfileDatumUser?.mobNumber?.contains('null') ?? false) ? '' : widget.businessProfileDatumUser?.mobNumber);
//                     address = TextEditingController(text: widget.businessProfileDatumUser?.businessAddress1);
//                     street = TextEditingController(text: widget.businessProfileDatumUser?.businessAddress2);
//                     city = TextEditingController(text: widget.businessProfileDatumUser?.city);
//                     pincode =
//                         TextEditingController(text: (widget.businessProfileDatumUser?.cityPinCode?.contains('null') ?? false) ? '' : widget.businessProfileDatumUser?.cityPinCode);
//                     street = TextEditingController(text: widget.businessProfileDatumUser?.businessAddress2);
//                   });
//                 },
//                 text: getTranslated('same_as_business', context),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
//                 child: Wrap(
//                   runSpacing: 10,
//                   children: [
//                     ReusableText(
//                       text: getTranslated('factoryname', context),
//                       textStyle: TextStyle(color: Color(0xff000000), fontSize: 16.sp, fontWeight: FontWeight.w500),
//                     ),
//                     ReusableTextField(
//                       controller: name,
//                       validator: (p0) => isEmptyText(text: p0),
//                       fillColor: Color(0xffFFFFFF),
//                       hintText: getTranslated('enteryourname', context),
//                       hintColor: Color(0xff636363),
//                     ),
//                     ReusableText(
//                       text: getTranslated('factory_email', context),
//                       textStyle: TextStyle(color: Color(0xff000000), fontSize: 16.sp, fontWeight: FontWeight.w500),
//                     ),
//                     ReusableTextField(
//                       controller: email,
//                       fillColor: Color(0xffFFFFFF),
//                       hintText: getTranslated('enter_your_email', context),
//                       hintColor: Color(0xff636363),
//                       validator: (p0) => isEmailValid(email: p0),
//                     ),
//                     ReusableText(
//                       text: getTranslated('alternatemobile', context),
//                       textStyle: TextStyle(color: Color(0xff000000), fontSize: 16.sp, fontWeight: FontWeight.w500),
//                     ),
//                     ReusableTextField(
//                       controller: phone,
//                       fillColor: Color(0xffFFFFFF),
//                       hintText: getTranslated('entermobilenumber', context),
//                       validationType: TextFormFieldInputValidationType.MobileNumber,
//                       validator: (p0) => validateMobile(p0 ?? ''),
//                       hintColor: Color(0xff636363),
//                       prefixIcon: Padding(
//                         padding: EdgeInsets.only(top: 5.h),
//                         child: SizedBox(
//                           width: 100.w,
//                           child: Padding(
//                             padding: const EdgeInsets.only(left: 8),
//                             child: IntlPhoneField(
//                               showDropdownIcon: false,
//                               decoration: InputDecoration(
//                                 suffixIcon: const Icon(Icons.arrow_drop_down_outlined),
//                                 counter: const Offstage(),
//                                 disabledBorder: InputBorder.none,
//                                 border: InputBorder.none,
//                                 contentPadding: EdgeInsets.only(top: 15.h),
//                               ),
//                               initialCountryCode: 'IN',
//                               onChanged: (phone) {
//                                 print(phone.completeNumber);
//                               },
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     ReusableText(
//                       text: getTranslated('factoryaddress', context),
//                       textStyle: TextStyle(color: Color(0xff000000), fontSize: 16.sp, fontWeight: FontWeight.w500),
//                     ),
//                     ReusableTextField(
//                       controller: address,
//                       validator: (p0) => isEmptyText(text: p0),
//                       fillColor: Color(0xffFFFFFF),
//                       hintText: getTranslated('houseflat', context),
//                       hintColor: Color(0xff636363),
//                     ),
//                     ReusableTextField(
//                       controller: street,
//                       validator: (p0) => isEmptyText(text: p0),
//                       fillColor: Color(0xffFFFFFF),
//                       hintText: getTranslated('appartmentroad', context),
//                       hintColor: Color(0xff636363),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//                           width: MediaQuery.sizeOf(context).width * 0.43,
//                           child: ReusableTextField(
//                             controller: city,
//                             fillColor: Color(0xffFFFFFF),
//                             hintText: getTranslated('city', context),
//                             validator: (p0) => isEmptyText(text: p0),
//                             hintColor: Color(0xff636363),
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.sizeOf(context).width * 0.43,
//                           child: ReusableTextField(
//                             validator: (p0) => validateMPin(p0),
//                             fillColor: Color(0xffFFFFFF),
//                             hintText: getTranslated('pincode', context),
//                             controller: pincode,
//                             validationType: TextFormFieldInputValidationType.PinCode,
//                             hintColor: Color(0xff636363),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: 12.h,
//                     ),
//                     Column(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(border: Border.all(width: 0), borderRadius: BorderRadius.all(Radius.circular(6))),
//                           child: ExpansionTile(
//                             shape: RoundedRectangleBorder(
//                                 side: BorderSide(
//                               color: AppColor.pinkButton,
//                             )),
//                             iconColor: AppColor.pinkButton,
//                             collapsedIconColor: AppColor.pinkButton,
//                             title: ReusableText(
//                               text: getTranslated(
//                                 'factory_document_proof',
//                                 context,
//                               ),
//                             ),
//                             children: [
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: Color(0xffCBCBCB)),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   // expansion tile for pdf file card
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: "Bank Statement(last 6 months )"),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 Container(
//                                                   height: 150.h,
//                                                   width: 150.w,
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(color: Color(0xffCBCBCB)),
//                                                     borderRadius: BorderRadius.all(
//                                                       Radius.circular(6),
//                                                     ),
//                                                   ),
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.isBankStatementPdfVisible ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context, isPDF: true)?.then((filePath) {
//                                                           if (filePath != null) {
//                                                             businessProfileData.value.bankStatementPdf = filePath;
//                                                             businessProfileData.value.isBankStatementPdfVisible = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if (businessProfileData.value.isBankStatementPdfVisible ?? false) {
//                                                           if (businessProfileData.value.bankStatementPdf!.endsWith('.pdf')) {
//                                                             String fileName = businessProfileData.value.bankStatementPdf!.split('/').last;

//                                                             // Use the Stack to show the file and the delete button
//                                                             return Stack(
//                                                               alignment: Alignment.center,
//                                                               children: [
//                                                                 Center(
//                                                                   child: ReusableText(
//                                                                     text: fileName,
//                                                                     textStyle: TextStyle(
//                                                                       fontSize: 16.sp,
//                                                                       fontWeight: FontWeight.w500,
//                                                                       fontFamily: AppFont.poppins,
//                                                                     ),
//                                                                     overflow: TextOverflow.ellipsis,
//                                                                   ),
//                                                                 ),
//                                                                 Positioned(
//                                                                   right: 5,
//                                                                   top: 0,
//                                                                   child: ReusableSvg(
//                                                                     onTap: () {
//                                                                       businessProfileData.value.isBankStatementPdfVisible = false;
//                                                                       businessProfileData.notifyListeners();
//                                                                     },
//                                                                     imageName: SvgImages.closeIcon,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           } else {
//                                                             // Your existing image display logic can be used here
//                                                           }
//                                                         } else {
//                                                           return ReusableSvg(
//                                                             imageName: SvgImages.pdfIcon,
//                                                             fit: BoxFit.none,
//                                                             height: double.infinity,
//                                                             width: double.infinity,
//                                                           );
//                                                         }
//                                                         return SizedBox.shrink();
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 Container(
//                                                   height: 150.h,
//                                                   width: 150.w,
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(color: Color(0xffCBCBCB)),
//                                                     borderRadius: BorderRadius.all(
//                                                       Radius.circular(6),
//                                                     ),
//                                                   ),
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.isbankStatementImgVisible ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                           if (imagePath != null) {
//                                                             businessProfileData.value.banckStatementImg = imagePath;
//                                                             businessProfileData.value.isbankStatementImgVisible = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if ((businessProfileData.value.isbankStatementImgVisible ?? false)) {
//                                                           return Stack(
//                                                             alignment: Alignment.center,
//                                                             fit: StackFit.expand,
//                                                             children: [
//                                                               ClipRRect(
//                                                                   child: ReusableImage(
//                                                                 reusableImageType: ReusableImageType.File,
//                                                                 imagePath: businessProfileData.value.banckStatementImg,
//                                                                 boxFit: BoxFit.cover,
//                                                               )),
//                                                               Positioned(
//                                                                 right: 5,
//                                                                 top: 0,
//                                                                 child: ReusableSvg(
//                                                                   onTap: () {
//                                                                     businessProfileData.value.isbankStatementImgVisible = false;
//                                                                     businessProfileData.notifyListeners();
//                                                                   },
//                                                                   imageName: SvgImages.closeIcon,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         } else {
//                                                           return widget.businessProfileDatumUser?.businessBankStatementPicture != null
//                                                               ? ReusableImage(
//                                                                   imageUrl: widget.businessProfileDatumUser?.businessBankStatementPicture,
//                                                                 )
//                                                               : ReusableSvg(
//                                                                   imageName: SvgImages.defaultUploadImage,
//                                                                   fit: BoxFit.none,
//                                                                   height: double.infinity,
//                                                                   width: double.infinity,
//                                                                 );
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               ),

//                               //expansion tile for passwort
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: Color(0xffCBCBCB)),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: getTranslated('pancard', context)),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Column(
//                                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                         children: [
//                                           Padding(
//                                             padding: const EdgeInsets.all(8.0),
//                                             child: SizedBox(
//                                               width: 300.w,
//                                               height: 179.h,
//                                               child: InkWell(
//                                                 onTap: () {
//                                                   if (!(businessProfileData.value.isPancardVisible ?? false)) {
//                                                     ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                       if (imagePath != null) {
//                                                         businessProfileData.value.panCard = imagePath;
//                                                         businessProfileData.value.isPancardVisible = true;
//                                                         businessProfileData.notifyListeners();
//                                                       }
//                                                     });
//                                                   }
//                                                 },
//                                                 child: ValueListenableBuilder(
//                                                   valueListenable: businessProfileData,
//                                                   builder: (context, value, child) {
//                                                     if ((businessProfileData.value.isPancardVisible ?? false)) {
//                                                       return Stack(
//                                                         alignment: Alignment.center,
//                                                         fit: StackFit.expand,
//                                                         children: [
//                                                           ReusableImage(
//                                                             reusableImageType: ReusableImageType.File,
//                                                             imagePath: businessProfileData.value.panCard,
//                                                             boxFit: BoxFit.cover,
//                                                             width: double.infinity,
//                                                           ),
//                                                           Positioned(
//                                                             right: 5,
//                                                             top: 0,
//                                                             child: ReusableSvg(
//                                                                 onTap: () {
//                                                                   businessProfileData.value.isPancardVisible = false;
//                                                                   businessProfileData.notifyListeners();
//                                                                 },
//                                                                 imageName: SvgImages.closeIcon),
//                                                           ),
//                                                         ],
//                                                       );
//                                                     } else {
//                                                       return widget.businessProfileDatumUser?.businessPancard != null
//                                                           ? ReusableImage(
//                                                               imageUrl: widget.businessProfileDatumUser?.businessPancard,
//                                                             )
//                                                           : Column(
//                                                               children: [
//                                                                 Flexible(
//                                                                   flex: 6,
//                                                                   child: ReusableSvg(
//                                                                     imageName: SvgImages.defaultUploadImage,
//                                                                     fit: BoxFit.none,
//                                                                     height: double.infinity,
//                                                                     width: double.infinity,
//                                                                   ),
//                                                                 ),
//                                                                 Flexible(
//                                                                   child: ReusableText(
//                                                                     text: getTranslated('pancard', context),
//                                                                     color: Color(0xff636363),
//                                                                     fontFamily: AppFont.roboto,
//                                                                     fontSize: 14.sp,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                     }
//                                                   },
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               // Expansion tile for sales Record
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Color(0xffCBCBCB),
//                                     ),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: getTranslated('salesrecord', context)),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 310.w,
//                                                   height: 179.h,
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.isSeleseRecordVisible ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                           if (imagePath != null && imagePath.isNotEmpty) {
//                                                             businessProfileData.value.selesRecord = imagePath;

//                                                             businessProfileData.value.isSeleseRecordVisible = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if ((businessProfileData.value.isSeleseRecordVisible ?? false)) {
//                                                           return Stack(
//                                                             alignment: Alignment.center,
//                                                             fit: StackFit.expand,
//                                                             children: [
//                                                               ReusableImage(
//                                                                 reusableImageType: ReusableImageType.File,
//                                                                 imagePath: businessProfileData.value.selesRecord,
//                                                                 boxFit: BoxFit.cover,
//                                                                 width: double.infinity,
//                                                               ),
//                                                               Positioned(
//                                                                 right: 5,
//                                                                 top: 0,
//                                                                 child: ReusableSvg(
//                                                                     onTap: () {
//                                                                       businessProfileData.value.isSeleseRecordVisible = false;
//                                                                       businessProfileData.notifyListeners();
//                                                                     },
//                                                                     imageName: SvgImages.closeIcon),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         } else {
//                                                           return widget.businessProfileDatumUser?.businessSalePurchaseFile != null
//                                                               ? ReusableImage(
//                                                                   imageUrl: widget.businessProfileDatumUser?.businessSalePurchaseFile.toString(),
//                                                                 )
//                                                               : Column(
//                                                                   children: [
//                                                                     Flexible(
//                                                                       flex: 6,
//                                                                       child: ReusableSvg(
//                                                                         imageName: SvgImages.defaultUploadImage,
//                                                                         fit: BoxFit.none,
//                                                                         height: double.infinity,
//                                                                         width: double.infinity,
//                                                                       ),
//                                                                     ),
//                                                                     Flexible(
//                                                                       child: ReusableText(
//                                                                         text: getTranslated('addpicture', context),
//                                                                         color: Color(0xff636363),
//                                                                         fontFamily: AppFont.roboto,
//                                                                         fontSize: 14.sp,
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 );
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Color(0xffCBCBCB),
//                                     ),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: getTranslated('gst', context)),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 310.w,
//                                                   height: 179.h,
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.isGstVisible ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                           if (imagePath != null && imagePath.isNotEmpty) {
//                                                             businessProfileData.value.gst = imagePath;

//                                                             businessProfileData.value.isGstVisible = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if ((businessProfileData.value.isGstVisible ?? false)) {
//                                                           return Stack(
//                                                             alignment: Alignment.center,
//                                                             fit: StackFit.expand,
//                                                             children: [
//                                                               ReusableImage(
//                                                                 reusableImageType: ReusableImageType.File,
//                                                                 imagePath: businessProfileData.value.gst,
//                                                                 boxFit: BoxFit.cover,
//                                                                 width: double.infinity,
//                                                               ),
//                                                               Positioned(
//                                                                 right: 5,
//                                                                 top: 0,
//                                                                 child: ReusableSvg(
//                                                                     onTap: () {
//                                                                       businessProfileData.value.isGstVisible = false;
//                                                                       businessProfileData.notifyListeners();
//                                                                     },
//                                                                     imageName: SvgImages.closeIcon),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         } else {
//                                                           return
//                                                               // widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile !=
//                                                               //         null
//                                                               //     ? ReusableImage(
//                                                               //         imageUrl: widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile
//                                                               //             .toString())
//                                                               //     :
//                                                               Column(
//                                                             children: [
//                                                               Flexible(
//                                                                 flex: 6,
//                                                                 child: ReusableSvg(
//                                                                   imageName: SvgImages.defaultUploadImage,
//                                                                   fit: BoxFit.none,
//                                                                   height: double.infinity,
//                                                                   width: double.infinity,
//                                                                 ),
//                                                               ),
//                                                               Flexible(
//                                                                 child: ReusableText(
//                                                                   text: getTranslated('addpicture', context),
//                                                                   color: Color(0xff636363),
//                                                                   fontFamily: AppFont.roboto,
//                                                                   fontSize: 14.sp,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Color(0xffCBCBCB),
//                                     ),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: getTranslated('visit_card', context)),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 310.w,
//                                                   height: 179.h,
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.isVisitingCard ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                           if (imagePath != null) {
//                                                             businessProfileData.value.visitingCard = imagePath;

//                                                             businessProfileData.value.isVisitingCard = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if ((businessProfileData.value.isVisitingCard ?? false)) {
//                                                           return Stack(
//                                                             alignment: Alignment.center,
//                                                             fit: StackFit.expand,
//                                                             children: [
//                                                               ReusableImage(
//                                                                 reusableImageType: ReusableImageType.File,
//                                                                 imagePath: businessProfileData.value.visitingCard,
//                                                                 boxFit: BoxFit.cover,
//                                                                 width: double.infinity,
//                                                               ),
//                                                               Positioned(
//                                                                 right: 5,
//                                                                 top: 0,
//                                                                 child: ReusableSvg(
//                                                                     onTap: () {
//                                                                       businessProfileData.value.isVisitingCard = false;
//                                                                       businessProfileData.notifyListeners();
//                                                                     },
//                                                                     imageName: SvgImages.closeIcon),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         } else {
//                                                           return
//                                                               //  widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile !=
//                                                               //         null
//                                                               //     ? ReusableImage(
//                                                               //         imageUrl: widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile
//                                                               //             .toString())
//                                                               //     :
//                                                               Column(
//                                                             children: [
//                                                               Flexible(
//                                                                 flex: 6,
//                                                                 child: ReusableSvg(
//                                                                   imageName: SvgImages.defaultUploadImage,
//                                                                   fit: BoxFit.none,
//                                                                   height: double.infinity,
//                                                                   width: double.infinity,
//                                                                 ),
//                                                               ),
//                                                               Flexible(
//                                                                 child: ReusableText(
//                                                                   text: getTranslated('addpicture', context),
//                                                                   color: Color(0xff636363),
//                                                                   fontFamily: AppFont.roboto,
//                                                                   fontSize: 14.sp,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Color(0xffCBCBCB),
//                                     ),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: getTranslated('shop_photo', context)),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 310.w,
//                                                   height: 179.h,
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.isShop ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                           if (imagePath != null && imagePath.isNotEmpty) {
//                                                             businessProfileData.value.shopPhoto = imagePath;

//                                                             businessProfileData.value.isShop = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if ((businessProfileData.value.isShop ?? false)) {
//                                                           return Stack(
//                                                             alignment: Alignment.center,
//                                                             fit: StackFit.expand,
//                                                             children: [
//                                                               ReusableImage(
//                                                                 reusableImageType: ReusableImageType.File,
//                                                                 imagePath: businessProfileData.value.shopPhoto,
//                                                                 boxFit: BoxFit.cover,
//                                                                 width: double.infinity,
//                                                               ),
//                                                               Positioned(
//                                                                 right: 5,
//                                                                 top: 0,
//                                                                 child: ReusableSvg(
//                                                                     onTap: () {
//                                                                       businessProfileData.value.isShop = false;
//                                                                       businessProfileData.notifyListeners();
//                                                                     },
//                                                                     imageName: SvgImages.closeIcon),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         } else {
//                                                           return
//                                                               // widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile !=
//                                                               //         null
//                                                               //     ? ReusableImage(
//                                                               //         imageUrl: widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile
//                                                               //             .toString())
//                                                               //     :
//                                                               Column(
//                                                             children: [
//                                                               Flexible(
//                                                                 flex: 6,
//                                                                 child: ReusableSvg(
//                                                                   imageName: SvgImages.defaultUploadImage,
//                                                                   fit: BoxFit.none,
//                                                                   height: double.infinity,
//                                                                   width: double.infinity,
//                                                                 ),
//                                                               ),
//                                                               Flexible(
//                                                                 child: ReusableText(
//                                                                   text: getTranslated('addpicture', context),
//                                                                   color: Color(0xff636363),
//                                                                   fontFamily: AppFont.roboto,
//                                                                   fontSize: 14.sp,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: Color(0xffCBCBCB),
//                                     ),
//                                     borderRadius: BorderRadius.all(
//                                       Radius.circular(6),
//                                     ),
//                                   ),
//                                   child: ExpansionTile(
//                                     shape: RoundedRectangleBorder(side: BorderSide(color: AppColor.pinkButton)),
//                                     collapsedIconColor: AppColor.pinkButton,
//                                     iconColor: AppColor.pinkButton,
//                                     title: ReusableText(text: getTranslated('any_other_prof', context)),
//                                     trailing: Icon(Icons.add_circle_outlined),
//                                     children: [
//                                       Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Column(
//                                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 310.w,
//                                                   height: 179.h,
//                                                   child: InkWell(
//                                                     onTap: () {
//                                                       if (!(businessProfileData.value.otherBusiness ?? false)) {
//                                                         ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                                                           if (imagePath != null) {
//                                                             businessProfileData.value.otherBusinessProof = imagePath;

//                                                             businessProfileData.value.otherBusiness = true;
//                                                             businessProfileData.notifyListeners();
//                                                           }
//                                                         });
//                                                       }
//                                                     },
//                                                     child: ValueListenableBuilder(
//                                                       valueListenable: businessProfileData,
//                                                       builder: (context, value, child) {
//                                                         if ((businessProfileData.value.otherBusiness ?? false)) {
//                                                           return Stack(
//                                                             alignment: Alignment.center,
//                                                             fit: StackFit.expand,
//                                                             children: [
//                                                               ReusableImage(
//                                                                 reusableImageType: ReusableImageType.File,
//                                                                 imagePath: businessProfileData.value.otherBusinessProof,
//                                                                 boxFit: BoxFit.cover,
//                                                                 width: double.infinity,
//                                                               ),
//                                                               Positioned(
//                                                                 right: 5,
//                                                                 top: 0,
//                                                                 child: ReusableSvg(
//                                                                     onTap: () {
//                                                                       businessProfileData.value.otherBusiness = false;
//                                                                       businessProfileData.notifyListeners();
//                                                                     },
//                                                                     imageName: SvgImages.closeIcon),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         } else {
//                                                           return
//                                                               // (widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile
//                                                               //             ?.length !=
//                                                               //         0)
//                                                               //     ? ReusableImage(
//                                                               //         imageUrl: widget
//                                                               //             .businessProfileDatumUser
//                                                               //             ?.businessSalePurchaseFile?[0])
//                                                               //     :
//                                                               Column(
//                                                             children: [
//                                                               Flexible(
//                                                                 flex: 6,
//                                                                 child: ReusableSvg(
//                                                                   imageName: SvgImages.defaultUploadImage,
//                                                                   fit: BoxFit.none,
//                                                                   height: double.infinity,
//                                                                   width: double.infinity,
//                                                                 ),
//                                                               ),
//                                                               Flexible(
//                                                                 child: ReusableText(
//                                                                   text: getTranslated('addpicture', context),
//                                                                   color: Color(0xff636363),
//                                                                   fontFamily: AppFont.roboto,
//                                                                   fontSize: 14.sp,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           );
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),

//                     // Sales Record expansion tile end.....

//                     ReusableText(
//                       text: getTranslated('uploadshoppicture', context),
//                       textStyle: TextStyle(color: Color(0xff000000), fontSize: 16.sp, fontWeight: FontWeight.w500),
//                     ),

//                     Container(
//                       decoration: BoxDecoration(border: Border.all(color: AppColor.pinkButton, width: 1)),
//                       height: 180.h,
//                       width: MediaQuery.sizeOf(context).width,
//                       child: InkWell(
//                         onTap: () => ReusableImagePicker().imagePicker(context: context)?.then((imagePath) {
//                           if (imagePath != null) {
//                             businessProfileData.value.uploadPicWithShop = imagePath;

//                             businessProfileData.value.uploadPicWithShopVisible = true;
//                             businessProfileData.notifyListeners();
//                           }
//                         }),
//                         child: ValueListenableBuilder(
//                           valueListenable: businessProfileData,
//                           builder: (context, value, child) {
//                             if ((businessProfileData.value.uploadPicWithShopVisible ?? false)) {
//                               return Stack(
//                                 alignment: Alignment.center,
//                                 fit: StackFit.expand,
//                                 children: [
//                                   ReusableImage(
//                                     reusableImageType: ReusableImageType.File,
//                                     imagePath: businessProfileData.value.uploadPicWithShop,
//                                     boxFit: BoxFit.cover,
//                                     width: double.infinity,
//                                   ),
//                                   Positioned(
//                                     right: 5,
//                                     top: 0,
//                                     child: ReusableSvg(
//                                         onTap: () {
//                                           businessProfileData.value.uploadPicWithShopVisible = false;
//                                           businessProfileData.notifyListeners();
//                                         },
//                                         imageName: SvgImages.closeIcon),
//                                   ),
//                                 ],
//                               );
//                             } else {
//                               return shopImage != null
//                                   ? ReusableImage(
//                                       imageUrl: widget.businessProfileDatumUser?.uploadSelfieWithShop,
//                                     )
//                                   : Column(
//                                       children: [
//                                         Flexible(
//                                           flex: 6,
//                                           child: ReusableSvg(
//                                             imageName: SvgImages.imageIconSvg,
//                                             fit: BoxFit.none,
//                                             height: double.infinity,
//                                             width: double.infinity,
//                                           ),
//                                         ),
//                                         Flexible(
//                                           child: ReusableText(
//                                             text: getTranslated('selectfile', context),
//                                             color: Color(0xff636363),
//                                             fontFamily: AppFont.roboto,
//                                             fontSize: 14.sp,
//                                           ),
//                                         ),
//                                       ],
//                                     );
//                             }
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: 20,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: SizedBox(
//                   width: MediaQuery.sizeOf(context).width,
//                   child: BlocBuilder<ProfileBloc, ProfileState>(
//                     builder: (context, state) {
//                       return ReusableButton(
//                         isLoading: state.apiStatusEnum == ApiStatusEnum.loading ? true : false,
//                         text: getTranslated('next', context),
//                         onPressed: () {
//                           if (_formKey.currentState?.validate() ?? false) {
//                             BlocProvider.of<ProfileBloc>(context).add(BusinessProfileEvent(
//                                 context: context,
//                                 request: BusinessProfileDatum(),
//                                 isForUpdate: widget.businessProfileDatumUser?.businessEmail == null ? false : true,
//                                ));
//                           }
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
