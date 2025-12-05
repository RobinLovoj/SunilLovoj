# User Roles and Access Control

## Overview

The Lovoj application implements a role-based access control system that determines which screens and features are available to different types of users. This document outlines the various user roles and their corresponding access permissions.

## Role Types

Based on the codebase analysis, the application supports the following primary user roles:

1. **Designer**
2. **Sales**
3. **Manager**
4. **Fabric Store**
5. **Stylist**
6. **Quality Control**
7. **Cutter**
8. **Master Tailor**
9. **Stitching**

## Screen Access by Role

### Designer Role

Designers have access to design-related screens and tools:

- **Dashboard**: `DashboardPage`
- **Home**: `NewHomePage`
- **Fabric Management**: `FindFabricPage`
- **3D Visualization**: `ThreeDModelViewer`
- **Quick Order**: `QuickOrderPage`

Designers focus on creating and visualizing designs, working with fabrics, and initiating quick orders.

### Sales Role

Sales personnel have access to customer-facing and order management screens:

- **Appointment Management**: `AppointmentPage`
- **Customer Management**: `CustomerListPage`, `AddCustomerPage`
- **Order Processing**: `MyOrderScreenNew`
- **Quick Order**: `QuickOrderPage`
- **Fabric Search**: `FindFabricPage`

Sales roles focus on customer interactions, appointment scheduling, and order processing.

### Manager Role

Managers have comprehensive access to all application features:

- All Designer screens
- All Sales screens
- **Reports**: `ReportsPage`
- **Settings**: `SettingPage`
- **Accounts**: `AccountsPage`

Managers oversee all aspects of the business, including reporting, settings configuration, and account management.

### Fabric Store Role

Fabric store personnel have access to fabric-related screens:

- **Fabric Home**: `FabricHomePage`
- **Fabric Settings**: `FabricSettingPage`
- **Fabric Quick Order**: `FabricQuickOrderPage`
- **Find Fabric**: `FindFabricPage`

Fabric store roles focus on fabric inventory management and processing fabric-specific orders.

### Stylist Role

Stylists have access to appointment and measurement-related screens:

- **Stylist Appointments**: `StylistAppointmentViewPage`
- **Measurement Orders**: `StylistMeasurementAppointmentOrder`
- **Customer Measurements**: `CustomerAddNewMeasurement`

Stylists focus on customer appointments, taking measurements, and creating measurement-based orders.

### Quality Control Role

Quality control personnel have access to quality assurance screens:

- **Quality Control Ongoing**: `QualityControlOngoingPage`
- **Order Inspection**: Order inspection interfaces

Quality control roles focus on inspecting orders and ensuring quality standards are met.

### Production Roles (Cutter, Master Tailor, Stitching)

Production personnel have access to production-related screens:

- **Order Processing**: Production-specific order views
- **Task Management**: Task assignment and tracking interfaces

Production roles focus on their specific stages in the manufacturing process.

## Access Control Implementation

The application implements access control primarily through the `hidden_drawer/mock_data/screen_list.dart` file, which defines screen lists for different user roles:

```dart
static List<ScreenList> designerScreens = [
  ScreenList(name: "Dashboard", screen: DashboardPage()),
  ScreenList(name: "Home", screen: NewHomePage()),
  ScreenList(name: "Find Fabric", screen: FindFabricPage()),
  ScreenList(name: "3D Model", screen: ThreeDModelViewer()),
  ScreenList(name: "Quick Order", screen: QuickOrderPage()),
  // ...
];

static List<ScreenList> salesScreens = [
  ScreenList(name: "Appointment", screen: AppointmentPage()),
  ScreenList(name: "Customer", screen: CustomerListPage()),
  ScreenList(name: "My Orders", screen: MyOrderScreenNew()),
  // ...
];

static List<ScreenList> fabricScreens = [
  ScreenList(name: "Fabric Home", screen: FabricHomePage()),
  ScreenList(name: "Fabric Setting", screen: FabricSettingPage()),
  // ...
];
```

The `HiddenDrawer` component in `hidden_drawer/hidden_drawer.dart` then uses these screen lists to determine which screens to display based on the user's role:

```dart
List<ScreenList> screens = [];

if (userRole == "designer") {
  screens = ScreenList.designerScreens;
} else if (userRole == "sales") {
  screens = ScreenList.salesScreens;
} else if (userRole == "manager") {
  screens = [...ScreenList.designerScreens, ...ScreenList.salesScreens];
} else if (userRole.contains("fabric")) {
  screens = ScreenList.fabricScreens;
}
```

## Authentication and Role Assignment

User roles are assigned during the authentication process:

1. User logs in with credentials
2. Backend validates credentials and returns user information including role
3. Application stores role information in secure storage
4. Application configures available screens based on the user's role

## Best Practices for Role-Based Development

1. **Check Role Before Accessing Features**: Always verify the user's role before allowing access to role-specific features

2. **Use Role Constants**: Use predefined constants for role names to avoid typos and inconsistencies

3. **Implement UI Adaptations**: Adapt the UI based on the user's role to show only relevant controls and information

4. **Backend Validation**: Always validate permissions on the backend as well, not just in the UI

5. **Role Transitions**: Implement clean handling of role transitions when a user's role changes

## Future Enhancements

Potential enhancements to the role-based access control system include:

1. **Fine-grained Permissions**: Implement more granular permissions within roles

2. **Role Combinations**: Support users with multiple roles

3. **Custom Role Creation**: Allow administrators to create custom roles with specific permissions

4. **Role-Based Analytics**: Track feature usage by role to optimize the user experience
