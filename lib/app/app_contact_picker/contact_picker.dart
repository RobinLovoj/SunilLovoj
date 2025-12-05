import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lovoj/app/reusable_phone_field/model/dial_code_model.dart';

class ContactPicker {
  static const platform = MethodChannel('com.lovoj.lovojpartner/contactPicker');

  // Singleton instance
  static final ContactPicker _instance = ContactPicker._internal();

  factory ContactPicker() {
    return _instance;
  }

  ContactPicker._internal();

  Future<Map<String, dynamic>> pickContact(BuildContext context) async {
    Map<String, dynamic> contactData = {};
    try {
      final contact = await platform.invokeMethod('pickContact');
      debugPrint("Picked Contact: ${contact.toString()}");
      contactData['name'] = contact['name'];
      contactData['email'] = contact['email'];
      contactData['number'] = await seperatePhoneAndDialCode(context, contact['number']);
    } on PlatformException catch (e) {
      throw Exception(e.message);
    }
    return contactData;
  }

  Future<String> seperatePhoneAndDialCode(BuildContext context, String phoneWithDialCode) async {
    debugPrint("Phone with dial code: $phoneWithDialCode");
    DialCodeModel foundedCountry = DialCodeModel();
    String newPhoneNumber = phoneWithDialCode;
    List<DialCodeModel> countries = [];
    await DefaultAssetBundle.of(context).loadString("assets/json/dial_code.json").then((_json) {
      for (var item in jsonDecode(_json)) {
        countries.add(DialCodeModel.fromJson(item));
      }
    });
    debugPrint("Countries: $countries");
    for (var country in countries) {
      String dialCode = country.dialCode ?? '';
      if (phoneWithDialCode.contains(dialCode)) {
        foundedCountry = country;
      }
    }
    debugPrint("Founded Country: $foundedCountry");
    if (foundedCountry.dialCode != null) {
      var dialCode = phoneWithDialCode.substring(
        0,
        foundedCountry.dialCode!.length,
      );
      debugPrint("Dial Code: $dialCode");
      var newNumber = phoneWithDialCode.substring(
        foundedCountry.dialCode!.length,
      );
      debugPrint("New Number: $newNumber");
      newPhoneNumber = newNumber;
      debugPrint("${{dialCode, newPhoneNumber}}");
    }
    return newPhoneNumber.replaceAll(" ", "").replaceAll("-", "");
  }
}
