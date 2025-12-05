import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';

class QrCodeProductDetails extends HookWidget {
  final Productqr productDetails;

  const QrCodeProductDetails({Key? key, required this.productDetails}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Details'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (productDetails.fabricImage != null && productDetails.fabricImage!.isNotEmpty)
              Image.network(
                productDetails.fabricImage!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            SizedBox(height: 16),
            Text('Order Number: ${productDetails.orderNumber}',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Product Name: ${productDetails.productName}'),
            SizedBox(height: 8),
            Text('Quantity: ${productDetails.quantity}'),
            SizedBox(height: 8),
            Text('Product ID: ${productDetails.productId}'),
            SizedBox(height: 8),
            Text('Delivery Date: ${DateFormat('yyyy-MM-dd').format(productDetails.deliveryDate!)}'),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Navigate to task acceptance or other actions
              },
              child: Text('Accept Task'),
            ),
          ],
        ),
      ),
    );
  }
}
