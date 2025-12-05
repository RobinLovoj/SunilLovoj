import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUrlsSender {
  String? encodeQueryParameters({required Map<String, String> param}) => param.entries.map((e) => '${Uri.encodeComponent(e.key)} - ${Uri.encodeComponent(e.value)}').toString();

  Future<void> sendMail({required String mailTO}) async {
    debugPrint("launching MailService");
    Uri emailUri = Uri(
      scheme: 'mailTo',
      path: mailTO,
      query: encodeQueryParameters(
        param: {"Subject": "New Mail", "body": "Hi There"},
      ),
    );
    if (await canLaunchUrl(emailUri)) {
      launchUrl(emailUri);
    } else {
      debugPrint("Could not launch MailService");
    }
  }

  Future<void> sendSMS({required String phoneNumber}) async {
    debugPrint("launching SMSService");

    final Uri smsLaunchUri = Uri(
      scheme: 'sms',
      path: '${phoneNumber}',
      queryParameters: <String, String>{
        'body': Uri.encodeComponent('Hi There!'),
      },
    );
    if (await canLaunchUrl(smsLaunchUri)) {
      launchUrl(smsLaunchUri);
    } else {
      debugPrint("Could not launch SMSService");
    }
  }

  Future<void> call({required String phoneNumber}) async {
    debugPrint("launching CallService");
    final Uri callUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(callUri)) {
      launchUrl(callUri);
    } else {
      debugPrint("Could not launch CallService");
    }
  }
}
