# Reusable Widgets and Application Flow

## Reusable Widgets Overview

The Lovoj application utilizes a comprehensive set of reusable widgets to maintain consistency across the UI and streamline development. These widgets are primarily located in the `lib/app/aap_widgets/` directory.

### Button Components

#### ReusableButton

A highly customizable button component that supports various styling options, loading states, and icon placements.

```dart
ReusableButton(
  text: 'Submit',
  onPressed: () => handleSubmit(),
  buttonBackgroundColor: AppColor.pinkButton,
  textColor: AppColor.white,
  width: 295.w,
  height: 53.h,
  borderRadius: 15,
  isLoading: isSubmitting,
)
```

Key features:
- Customizable size, colors, and border radius
- Loading state with customizable loading indicators
- Support for prefix and suffix icons
- Box shadow customization
- Text styling options

### Text Components

#### ReusableText

A text component that ensures consistent typography throughout the application.

```dart
ReusableText(
  text: 'Hello World',
  fontSize: 16.sp,
  fontWeight: FontWeight.w500,
  color: AppColor.black,
  fontFamily: AppFont.poppins,
  textAlign: TextAlign.center,
)
```

Key features:
- Font family, size, weight, and color customization
- Text alignment and overflow handling
- Line height and max lines control
- Text decoration options

### Input Components

#### ReusableTextField

A customizable text input field with built-in validation support.

```dart
ReusableTextField(
  controller: emailController,
  hintText: 'Email',
  keyboardType: TextInputType.emailAddress,
  validator: (value) => validateEmail(value),
)
```

#### ReusablePhoneField

A specialized input field for phone numbers with country code selection.

#### ReusableDatePicker

A date selection component with customizable date range and formatting.

#### ReusableDropdown

A dropdown selection component with customizable items and styling.

### Display Components

#### ReusableImage

An image component that handles various image sources (network, asset, file) with loading and error states.

```dart
ReusableImage(
  imagePath: 'assets/images/logo.png',
  height: 100.h,
  width: 100.w,
  fit: BoxFit.cover,
)
```

#### ReusableSvg

A specialized component for SVG images with similar features to ReusableImage.

#### ReusableCircularProgress

A loading indicator with customizable colors and sizes.

#### SkeletonEffect

A loading skeleton effect for content placeholders.

### Layout Components

#### DottedBorder

A container with a customizable dotted border.

#### FlipCard

A card component with front and back sides that can be flipped with animation.

#### AutoResizableText

A text component that automatically adjusts font size to fit available space.

### Dialog Components

#### ReusableDialog

A customizable dialog component for alerts, confirmations, and user inputs.

```dart
ReusableDialog.show(
  context: context,
  title: 'Confirmation',
  content: 'Are you sure you want to proceed?',
  actions: [
    ReusableButton(
      text: 'Cancel',
      onPressed: () => Navigator.pop(context),
    ),
    ReusableButton(
      text: 'Confirm',
      onPressed: () => handleConfirmation(),
    ),
  ],
)
```

#### GenderDialog

A specialized dialog for gender selection.

### Animation Components

#### WaveAnimation

A wave animation effect for visual feedback.

#### AvatarGlow

A glowing effect for avatar images or icons.

#### AppAnimatedStepper

An animated stepper component for multi-step processes.

## Application Flow

The Lovoj application implements a role-based navigation system where different user roles have access to different screens. The navigation is primarily managed through the `HiddenDrawer` component and the screen lists defined in `hidden_drawer/mock_data/screen_list.dart`.

### Main Navigation Flow

1. **Authentication Flow**:
   - Login Screen → OTP Verification → Role-specific Home Screen
   - Registration → Profile Setup → Role Selection → Role-specific Home Screen

2. **Designer Flow**:
   - Home → Dashboard → Find Fabric → 3D Model Viewer → Quick Order → My Orders → Appointment → Settings

3. **Sales Flow**:
   - Home → Find Fabric → 3D View → Quick Order → My Orders → Appointment → Customer Management

4. **Manager Flow**:
   - Access to all Designer and Sales screens
   - Additional access to Reports, Accounts, and Settings

5. **Fabric Store Flow**:
   - Fabric Home → Fabric Setting → Fabric Quick Order → Find Fabric

6. **Stylist Flow**:
   - Stylist Appointments → Measurement Orders → Customer Measurements

7. **Quality Control Flow**:
   - Quality Control Ongoing → Order Inspection

8. **Production Flows** (Cutter, Master Tailor, Stitching):
   - Role-specific production screens and task management

### Screen Transitions

The application uses the Go Router package for navigation, with routes defined in `app/app_routes/app_routes.dart` and route names in `app/app_routes_name/app_route_name.dart`.

Example navigation:

```dart
Navigator.pushNamed(context, AppRouteName.quickOrderRouteName);
```

Or using Go Router:

```dart
context.go(AppRouteName.quickOrderRouteName);
```

### Common User Journeys

#### Order Creation Journey

1. **Quick Order Initiation**:
   - Designer/Sales selects Quick Order from the drawer menu

2. **Customer Selection**:
   - Search for existing customer or add a new customer

3. **Product Selection**:
   - Select products or create custom designs
   - Use 3D Model Viewer for visualization if needed

4. **Measurement Collection**:
   - Enter customer measurements or select from saved measurements

5. **Special Instructions**:
   - Add any special instructions for the order

6. **Order Confirmation**:
   - Review order details and confirm

7. **Payment Processing**:
   - Process payment or mark as pending

8. **Order Tracking**:
   - Track order status through My Orders screen

#### Appointment Management Journey

1. **Appointment Creation**:
   - Sales/Designer selects Appointment from the drawer menu
   - Adds new appointment with customer details and time

2. **Appointment Notification**:
   - Customer receives notification about the appointment

3. **Appointment Fulfillment**:
   - Stylist views appointments and processes them
   - Takes measurements and creates orders if needed

#### Fabric Management Journey

1. **Fabric Addition**:
   - Fabric Store staff adds new fabric to inventory

2. **Fabric Search**:
   - Designers search for fabrics using Find Fabric

3. **Fabric Order**:
   - Place orders for fabrics using Fabric Quick Order

## Color System

The application uses a consistent color system defined in `app/app_color/app_color.dart`:

- **Primary Colors**:
  - `AppColor.primaryColor`: #1C3E66 (Dark Blue)
  - `AppColor.secondaryColor`: #030868 (Deep Blue)
  - `AppColor.pinkButton`: #F603D0 (Bright Pink)

- **Neutral Colors**:
  - `AppColor.white`: #FFFFFF
  - `AppColor.black`: #000000
  - `AppColor.greyText`: #5A5A5A
  - `AppColor.backgroundGray`: #F0F0F0

## Best Practices for Development

1. **Use Reusable Widgets**: Always use the reusable widgets from `app/aap_widgets/` instead of creating custom implementations.

2. **Follow Color Guidelines**: Use the color constants from `AppColor` to maintain visual consistency.

3. **Responsive Design**: Use `ScreenUtil` for responsive sizing (e.g., `16.sp` for font sizes, `100.w` for widths).

4. **Role-Based Access**: Check user roles before displaying role-specific UI elements.

5. **Navigation**: Use the route names defined in `AppRouteName` for consistent navigation.

6. **Error Handling**: Use `ReusableSnackbar` for user notifications and error messages.

7. **Loading States**: Use `ReusableCircularProgress` or `SkeletonEffect` for loading states.