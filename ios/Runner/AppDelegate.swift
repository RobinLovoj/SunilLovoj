import ContactsUI
import Flutter
import GoogleMaps
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, CNContactPickerDelegate {
    var result: FlutterResult?

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication
            .LaunchOptionsKey: Any]?
    ) -> Bool {
        GMSServices.provideAPIKey("AIzaSyA5CS2ICUS6xlQiUYfrnqvY6u0qliSyGKA")

        let controller: FlutterViewController =
            window?.rootViewController as! FlutterViewController
        let contactChannel = FlutterMethodChannel(
            name: "com.lovoj.lovojpartner/contactPicker",
            binaryMessenger: controller.binaryMessenger)

        contactChannel.setMethodCallHandler {
            [weak self]
            (call: FlutterMethodCall, result: @escaping FlutterResult) in
            if call.method == "pickContact" {
                self?.result = result
                self?.openContactPicker()
            } else {
                result(FlutterMethodNotImplemented)
            }
        }

        GeneratedPluginRegistrant.register(with: self)

        return super.application(
            application, didFinishLaunchingWithOptions: launchOptions)
    }

    private func openContactPicker() {
        let contactPicker = CNContactPickerViewController()
        contactPicker.delegate = self
        window?.rootViewController?.present(
            contactPicker, animated: true, completion: nil)
    }

    func contactPicker(
        _ picker: CNContactPickerViewController, didSelect contact: CNContact
    ) {
        let name = "\(contact.givenName) \(contact.familyName)"

        // Get phone number without country code
        var phoneNumber = contact.phoneNumbers.first?.value.stringValue ?? ""

        // Get email if available
        let email = contact.emailAddresses.first?.value as String? ?? ""

        let contactDetails: [String: Any] = [
            "name": name, "number": phoneNumber, "email": email,
        ]
        result?(contactDetails)
    }

}
