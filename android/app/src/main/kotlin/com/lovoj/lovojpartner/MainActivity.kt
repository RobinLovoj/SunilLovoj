package com.lovoj.lovojpartner

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import android.app.Activity
import android.content.Intent
import android.database.Cursor
import android.net.Uri
import android.os.Bundle
import android.provider.ContactsContract
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {

    private val PICK_CONTACT_REQUEST = 1
    private val CHANNEL = "com.lovoj.lovojpartner/contactPicker"
    private var pendingResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Flutter Native View
         flutterEngine
            .platformViewsController
            .registry
            .registerViewFactory("Native-View", FlutterNativeFactory(flutterEngine.dartExecutor.binaryMessenger))

        // Set up method channel to communicate with Flutter
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "pickContact") {
                pendingResult = result
                openContactPicker()
            } else {
                result.notImplemented()
            }
        }
    }

    private fun openContactPicker() {
        val intent = Intent(Intent.ACTION_PICK, ContactsContract.Contacts.CONTENT_URI)
        startActivityForResult(intent, PICK_CONTACT_REQUEST)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)

        if (requestCode == PICK_CONTACT_REQUEST && resultCode == Activity.RESULT_OK) {
            val contactUri: Uri? = data?.data
            if (contactUri != null) {
                val cursor: Cursor? = contentResolver.query(contactUri, null, null, null, null)
                if (cursor != null && cursor.moveToFirst()) {
                    val id: String = cursor.getString(cursor.getColumnIndex(ContactsContract.Contacts._ID))
                    val name: String = cursor.getString(cursor.getColumnIndex(ContactsContract.Contacts.DISPLAY_NAME))

                    var phoneNumber: String? = null
                    var emailAddress: String? = null

                    // Retrieve phone number
                    val phonesCursor: Cursor? = contentResolver.query(
                        ContactsContract.CommonDataKinds.Phone.CONTENT_URI,
                        null,
                        "${ContactsContract.CommonDataKinds.Phone.CONTACT_ID} = ?",
                        arrayOf(id),
                        null
                    )

                    if (phonesCursor != null && phonesCursor.moveToFirst()) {
                        phoneNumber = phonesCursor.getString(phonesCursor.getColumnIndex(ContactsContract.CommonDataKinds.Phone.NUMBER))
                        phonesCursor.close()
                    }

                    // Retrieve email address
                    val emailCursor: Cursor? = contentResolver.query(
                        ContactsContract.CommonDataKinds.Email.CONTENT_URI,
                        null,
                        "${ContactsContract.CommonDataKinds.Email.CONTACT_ID} = ?",
                        arrayOf(id),
                        null
                    )

                    if (emailCursor != null && emailCursor.moveToFirst()) {
                        emailAddress = emailCursor.getString(emailCursor.getColumnIndex(ContactsContract.CommonDataKinds.Email.ADDRESS))
                        emailCursor.close()
                    }

                    val contact: MutableMap<String, Any?> = mutableMapOf(
                        "name" to name,
                        "number" to (phoneNumber ?: ""),
                        "email" to (emailAddress ?: "")
                    )

                    pendingResult?.success(contact)
                    cursor.close()
                }
            }
        }
    }


}
