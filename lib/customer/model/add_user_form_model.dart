// ignore_for_file: override_on_non_overriding_member

import 'package:flutter/material.dart';

class AddCustomerForm {
  String? mobileNumber;
  TextEditingController? mobileController;
  String? email;
  TextEditingController? emailController;
  String? customerName;
  TextEditingController? customernameController;
  String? alternateNumber;
  TextEditingController? alternateNumberController;
  String? gender;
  String? dob;
  TextEditingController? dobController;
  String? country;
  TextEditingController? countryController;
  String? address;
  TextEditingController? addressController;
  AddCustomerForm({
    this.mobileNumber,
    this.mobileController,
    this.email,
    this.emailController,
    this.customerName,
    this.customernameController,
    this.alternateNumber = "",
    this.alternateNumberController,
    this.gender,
    this.dob,
    this.dobController,
    this.country,
    this.countryController,
    this.address = "",
    this.addressController,
  });

  @override
  String toJson() {
    return '{mobile: $mobileNumber, email: $email, customerName: $customerName, alternateNumber: $alternateNumber, gender: $gender, dob: $dob, country: $country, address: $address}';
  }
}
