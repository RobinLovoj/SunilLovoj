# Payment Setup Documentation

## Overview

The Payment Setup feature in the Lovoj application allows users to configure various payment methods for receiving payments. This module provides a comprehensive interface for managing different payment options, including PayPal, IBAN, Bank Accounts, UPI, and QR Codes.

## Key Components

### PaymentSetupBloc

The `PaymentSetupBloc` manages the state and business logic for the payment setup feature using the BLoC (Business Logic Component) pattern. It handles various events related to payment setup and responds with appropriate states.

**Key Events:**

- `PaymentAddEvent`: Adds a new payment method
- `PaymentSetupGetMethodsEvent`: Retrieves configured payment methods
- `UploadQrEvent`: Uploads a QR code image for payment

**Key States:**

- `PaymentSetupLoadingState`: Indicates loading operations
- `PaymentSetupMethodsLoadingState`: Indicates loading of payment methods
- `PaymentSetupMethodGetState`: Contains retrieved payment methods
- `UploadQrImageState`: Contains uploaded QR image information

### Payment Method Models

The application supports multiple payment methods, each with its own data model:

1. **PayPal**
   ```dart
   class Paypal {
     String? paypalNumber;
     String? id;
   }
   ```

2. **IBAN (International Bank Account Number)**
   ```dart
   class Iban {
     String? ibanNumber;
     String? id;
   }
   ```

3. **Bank Account**
   ```dart
   class Account {
     String? accountNumber;
     String? id;
   }
   ```

4. **UPI (Unified Payment Interface)**
   ```dart
   class Upi {
     String? upiId;
     String? id;
   }
   ```

5. **QR Code**
   ```dart
   class QrCode {
     String? qrCodeImage;
     String? id;
   }
   ```

### PaymentSetupRepository

The `PaymentSetupRepo` handles API communication for payment-related operations:

- `paymentSetup`: Configures payment methods
- `getPayments`: Retrieves configured payment methods
- `addPaymentQR`: Uploads QR code images for payment

## User Interface

### Payment Setup Page

The main interface for configuring payment methods. It displays a list of available payment options and allows users to navigate to specific setup screens for each method.

**Features:**

- Lists all supported payment methods
- Provides navigation to detailed setup screens for each method
- Shows loading indicators during API operations
- Refreshes payment method list after updates

### Payment Method Selection

During the order process, users can select from configured payment methods. The `PaymentMethod` widget displays available payment options based on what has been configured in the Payment Setup.

## User Flow

1. **Access Payment Setup**:
   - User navigates to the Payment Setup screen from settings or account management

2. **Configure Payment Methods**:
   - User selects a payment method type (PayPal, IBAN, Bank Account, UPI, QR Code)
   - User enters required details for the selected payment method
   - System validates and saves the payment method information

3. **View Configured Methods**:
   - User can view all configured payment methods
   - User can add multiple instances of each payment method type

4. **Use During Checkout**:
   - During order processing, configured payment methods are available for selection
   - If no payment methods are configured, appropriate messages guide the user to complete setup

## Integration with Other App Features

The Payment Setup feature integrates with several other components of the Lovoj application:

- **Quick Order**: Uses configured payment methods during checkout
- **Order Management**: Associates payments with specific orders
- **User Profile**: Links payment methods to user accounts

## API Endpoints

The Payment Setup module interacts with the following API endpoints:

- `ApiUrls.getPaymentMethods`: Retrieves configured payment methods
- `ApiUrls.paymentSetup`: Configures new payment methods
- `ApiUrls.uploadQrCode`: Uploads QR code images for payment

## Error Handling

The module implements comprehensive error handling:

- Network errors are captured and displayed to users via snackbar messages
- Validation errors prevent submission of invalid payment information
- Loading states provide visual feedback during API operations

## Best Practices for Development

1. **State Management**:
   - Use the BLoC pattern for managing payment setup state
   - Separate UI from business logic

2. **Error Handling**:
   - Provide clear error messages for failed operations
   - Handle network connectivity issues gracefully

3. **User Experience**:
   - Show loading indicators during API operations
   - Provide clear navigation between payment method setup screens
   - Validate input before submission

## Future Enhancements

1. **Additional Payment Methods**: Support for more payment gateways and methods
2. **Payment Analytics**: Track payment method usage and success rates
3. **Automated Verification**: Implement verification processes for payment methods
4. **Default Payment Method**: Allow users to set default payment methods

## Troubleshooting

### Common Issues

1. **Payment Method Not Appearing**:
   - Verify API connectivity
   - Check if the payment method was properly configured
   - Ensure user has appropriate permissions

2. **QR Code Upload Failures**:
   - Verify image format and size
   - Check network connectivity
   - Ensure proper authentication

3. **API Communication Errors**:
   - Check server status
   - Verify authentication token validity
   - Ensure proper request formatting