# Lovoj Application Documentation

## Application Overview

Lovoj is a comprehensive Flutter application for tailoring and fabric management businesses. It provides features for authentication, customer management, order processing, inventory management, appointment scheduling, reporting, and 3D visualization.

## App Folder Structure

The application is organized into the following main directories:

```
lib/
├── app/                      # Core application components
│   ├── aap_widgets/          # Reusable widgets
│   ├── app_bar/              # App bar components
│   ├── app_camera/           # Camera functionality
│   ├── app_color/            # Color definitions
│   ├── app_exit/             # Exit handling
│   ├── app_font/             # Font definitions
│   ├── app_function/         # Utility functions
│   ├── app_images/           # Image resources
│   ├── app_routes/           # Navigation routes
│   ├── app_snackbar/         # Snackbar notifications
│   ├── app_socket/           # Socket connections
│   ├── app_tab/              # Tab components
│   ├── app_urls/             # API URLs
│   ├── avatar_glow/          # Avatar glow effects
│   ├── csc_list/             # Country/State/City lists
│   ├── custom_hook/          # Custom Flutter hooks
│   ├── extension/            # Extension methods
│   ├── one_signal/           # OneSignal integration
│   └── url_launcher/         # URL launching utilities
```

## Application Screens

### Authentication & Profile Screens

#### Login & Registration

- **LoginPage**: Features a `FlipCard` that switches between login and sign-up forms
- **SignUpAuthenticationBox**: Contains the UI for the sign-up form
- **StylistLoginPage**: Specialized login for stylists

#### Profile Management

- **AccountStatusPage**: Displays account status with email/password fields
- **MyProfilePage**: User profile management screen
- **PersonalProfileOnboarding**: Handles user details and image uploads during onboarding
- **PersonalProfileAddressOnboarding**: Manages address information during onboarding

### Dashboard & Home Screens

- **DashboardPage**: Main dashboard showing key metrics (orders, customers, revenue) and recent orders with status indicators
- **DashboardCalendar**: Calendar widget for the dashboard
- **NewHomePage**: Main home screen of the application

### Notification & Settings

- **NotificationPage**: Displays a list of notifications with titles, messages, and timestamps
- **NotificationDialog**: Requests notification permissions
- **SettingPage**: Contains various settings sections for application configuration

### Reports & Analytics

- **ReportsPage**: Main reports page listing available report types
- **ReportSalesCustomer**: Shows sales and customer reports with date range selection
- **FirebaseAnalyticsServices**: Handles screen view logging

### Customer Management

- **CustomerListPage**: Displays a list of customers with search and filter options
- **AddCustomerPage**: UI for adding new customers
- **CustomerAddNewMeasurement**: Interface for adding new measurements for customers
- **CustomerCard**: Reusable customer card widget with selection checkbox

### Order Management

- **MyOrderPage**: Displays lists of online and offline orders
- **MyOrderProductCardDetails**: Shows detailed order information
- **RecentOrderTable**: Table component for displaying recent orders
- **AlterationOrder**: Manages alteration orders
- **StylistMeasurementAppointmentOrder**: Handles measurement appointments for stylists
- **MyOrderSkeleton**: Loading skeleton for order screens
- **CustomerOrderDetails**: Displays customer order details

### Inventory & Fabric Management

- **FabricHomePage**: Main fabric management screen
- **FindFabricPage**: Search interface for fabrics
- **FabricSettingPage**: Configuration for fabric settings
- **FabricQuickOrderPage**: Quick order interface for fabrics
- **FabricSetupListUser**: Handles loading and displaying fabric lists during onboarding
- **FabricHomeProductCard**: Displays fabric product cards
- **FabricProductStyle**: UI for inputting fabric quantity
- **ChangeFabricDialog**: Dialog for changing fabric
- **FilterSheetFabric**: Filter interface for fabric search

### Appointment Management

- **AppointmentPage**: Displays a list of appointments with details
- **AddAppointment**: UI for adding new appointments with date, time, and type selection
- **StylistAppointmentCardWidget**: Shows stylist appointment details
- **StylistAppointmentViewPage**: Manages display of current and upcoming stylist appointments

### 3D Model Viewer

- **ThreeDModelViewer**: Main 3D model viewer screen
- **ThreeDCategoryPage**: Category selection for 3D models
- **3DProductView**: Product view in 3D
- **ModelManagerWidget**: Manages 3D model display

### Quick Order Screens

- **QuickOrderPage**: Main quick order interface
- **QuickOrderCustomer**: Customer search for quick orders
- **CustomisedOrder**: Interface for customized orders
- **BillInvoiceGlobal**: Billing and invoice management

### Quality Control

- **QualityControlOngoingPage**: Displays ongoing quality control tasks
- **QCAlterationModel**: Data model for quality control alterations

### Visit Store

- **VisitStoreScreen**: Interface for store visits

## Core App Features

### Reusable Widgets (`app/aap_widgets/`)

- **ReusableText**: Customizable text widget
- **ReusableTextField**: Reusable text input field
- **ReusableButton**: Customizable button component
- **ReusableImage**: Image widget with loading and error handling
- **ReusableSvg**: SVG image widget
- **ReusableCircularProgress**: Loading indicators
- **ReusableSnackbar**: Notification messages
- **ReusableAppBar**: Consistent app bar
- **ReusableCheckBox**: Customizable checkbox
- **PopoverDropdown**: Dropdown menu component

### App Colors (`app/app_color/`)

- **AppColor**: Defines color constants used throughout the app
  - Primary colors (pinkButton, white, black)
  - Status colors (success, error, warning)
  - UI element colors (background, card, border)

### App Fonts (`app/app_font/`)

- **AppFont**: Font family definitions
  - Poppins
  - Manrope
  - Roboto
  - Custom fonts

### Camera Functionality (`app/app_camera/`)

- **FullScreenVideoPreview**: Video preview component
- Camera capture and image processing utilities

### Navigation (`app/app_routes/`)

- Route definitions for all screens
- Navigation helpers

### Notifications (`app/app_snackbar/` and `app/one_signal/`)

- **ReusableSnackbar**: Customizable snackbar notifications
- OneSignal integration for push notifications

### Utility Functions (`app/app_function/`)

- Date formatting
- String manipulation
- Currency formatting
- Validation functions

## User Roles and Access

The application supports different user roles with specific screen access:

1. **Designer Role**

   - Access to design-related screens
   - 3D model viewer
   - Fabric management

2. **Sales Role**

   - Customer management
   - Order processing
   - Appointment scheduling

3. **Manager Role**

   - All features
   - Reports and analytics
   - Dashboard

4. **Fabric Store Role**
   - Fabric inventory management
   - Fabric quick orders
   - Fabric setup

## Authentication and Session Management

The application uses token-based authentication with the following features:

- Login with email/password
- OTP verification
- Session persistence
- Role-based access control
- Token refresh mechanism

## Data Models

Key data models in the application include:

- **User**: User profile and authentication data
- **Customer**: Customer information and measurements
- **Order**: Order details including products, measurements, and status
- **Fabric**: Fabric inventory and properties
- **Appointment**: Scheduling information
- **Notification**: User notifications
- **Report**: Sales and inventory reports

## State Management

The application uses a combination of:

- BLoC pattern for complex state management
- Flutter hooks for local state
- ValueNotifier for simple reactive state
- Global data cubit for app-wide state

## API Integration

The app connects to backend services for:

- User authentication
- Data synchronization
- Order processing
- Inventory management
- Reporting

## Offline Capabilities

The application includes an offline module for:

- Cached data access
- Offline order creation
- Data synchronization when online

## 3D Visualization

The 3D model viewer provides:

- Product visualization in 3D
- Fabric texture application
- Model rotation and zoom
- Image capture and sharing
