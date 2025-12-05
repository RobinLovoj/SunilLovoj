# Appointment Management Documentation

## Overview

The Appointment Management feature in the Lovoj application allows users to schedule, track, and manage appointments between customers and stylists. This module provides a comprehensive system for handling various types of appointments, including online consultations, in-store visits, and on-site customer location appointments.

## Key Components

### Appointment Models

The application uses several models to represent appointment data:

#### Main Appointment Model

```dart
class Appointment {
  String? id;
  String? startTime;
  String? endTime;
  String? type;
  String? appointmentDate;
  String? appointment_number;
  String? status;
  AddressLocation? location;
  String? orderId;
  String? createdAt;
  String? updatedAt;
  int? v;
  StylistData? stylistData;
  AppointmentCustomerData? customerData;
  AddressData? addressData;
}
```

This model contains all essential information about an appointment, including timing, location, status, and associated entities (stylist, customer, address).

### Appointment Types

The application supports multiple appointment types:

1. **Online**: Virtual appointments conducted remotely
2. **In Store**: Appointments at the store/boutique location
3. **Customer Location**: Appointments at the customer's location

### Appointment Status

Appointments can have various statuses throughout their lifecycle:

- **Pending**: Appointment is scheduled but not yet started
- **Started**: Stylist has begun the appointment
- **Reached**: Stylist has arrived at the appointment location
- **Completed**: Appointment has been successfully completed

## User Interface Components

### AddAppointment Widget

The `AddAppointment` widget provides an interface for creating new appointments. It includes:

- Date picker for selecting appointment date
- Time slot selection dropdown
- Appointment type selection
- Customer information fields

### Stylist Appointment Views

The application provides specialized views for stylists to manage their appointments:

- **Current Appointments**: Appointments scheduled for the current day
- **Future Appointments**: Upcoming appointments
- **Completed Appointments**: Past appointments that have been fulfilled

### Appointment Cards

The `StylistAppointmentCard` widget displays appointment information in a card format, with color-coding based on status:

- **Pending**: Orange
- **Started**: Blue
- **Reached**: Blue
- **Completed**: Green

## State Management

### StylistBloc

The `StylistBloc` manages the state and business logic for appointment-related operations using the BLoC pattern. It handles various events:

- `StylistAppointmentListEvent`: Retrieves the list of appointments
- `StylistAppointmentStartJourneyEvent`: Marks an appointment as started

Corresponding states include:

- `StylistLoadingState`: Indicates loading operations
- `StylistAppointmentListState`: Contains retrieved appointment data

## User Flow

### Creating an Appointment

1. **Access Appointment Creation**:
   - User navigates to the appointment creation screen

2. **Select Date and Time**:
   - User selects appointment date using the date picker
   - User selects a time slot from available options

3. **Choose Appointment Type**:
   - User selects appointment type (Online, In Store, Customer Location)

4. **Enter Customer Information**:
   - For new customers, user enters customer details
   - For existing customers, user selects from customer list

5. **Confirm Appointment**:
   - System validates and saves the appointment information

### Managing Appointments (Stylist View)

1. **View Appointments**:
   - Stylist accesses the appointment list screen
   - Appointments are categorized as Current, Future, and Completed

2. **Start Appointment**:
   - Stylist selects an appointment and marks it as "Started"
   - System updates appointment status and notifies relevant parties

3. **Mark as Reached** (for on-site appointments):
   - Stylist indicates arrival at customer location
   - System updates appointment status

4. **Complete Appointment**:
   - Stylist marks appointment as completed after service delivery
   - System updates appointment status and records completion time

## Integration with Other App Features

The Appointment Management feature integrates with several other components of the Lovoj application:

- **Order Management**: Appointments can be associated with specific orders
- **Customer Management**: Appointments are linked to customer profiles
- **Stylist Management**: Appointments are assigned to specific stylists
- **Location Services**: On-site appointments use location data for navigation

## Time Slot Management

The application offers predefined time slots for appointments:

```dart
[
  '9:00-10:00 AM',
  '10:00-11:00 AM',
  '11:00-12:00 AM',
  '12:00-13:00 PM',
  '13:00-14:00 PM',
  '14:00-15:00 PM',
  '15:00-16:00 PM',
  '16:00-17:00 PM',
  '17:00-18:00 PM',
  '18:00-19:00 PM',
  '19:00-20:00 PM',
  '20:00-21:00 PM',
  '21:00-22:00 PM',
]
```

These time slots provide structured scheduling options for both customers and stylists.

## Appointment Prioritization

The application implements intelligent appointment prioritization:

```dart
// Re-arrange array to push started array to the top
List<Appointment> tempStartedAppointememnt = List.from(appointmentList
    .value!.currentAppointments!
    .where((e) => e.status == "started" || e.status == 'reached')
    .toList());
List<Appointment> tempRestAppointememnt = List.from(appointmentList
    .value!.currentAppointments!
    .where((e) => e.status != "started" && e.status != 'reached')
    .toList());
appointmentList.value!.currentAppointments = [
  ...tempStartedAppointememnt,
  ...tempRestAppointememnt
];
```

This ensures that active appointments (those with "started" or "reached" status) are displayed at the top of the list for immediate attention.

## Best Practices for Development

1. **State Management**:
   - Use the BLoC pattern for managing appointment state
   - Separate UI from business logic

2. **Error Handling**:
   - Provide clear error messages for failed operations
   - Handle network connectivity issues gracefully

3. **User Experience**:
   - Show loading indicators during API operations
   - Provide clear visual differentiation between appointment statuses
   - Implement intuitive navigation between appointment screens

## Future Enhancements

1. **Calendar Integration**: Sync appointments with device calendars
2. **Automated Reminders**: Send notifications before appointments
3. **Rescheduling Workflow**: Streamlined process for changing appointment times
4. **Availability Management**: Allow stylists to set their available time slots
5. **Customer Feedback**: Collect post-appointment ratings and comments

## Troubleshooting

### Common Issues

1. **Appointment Not Appearing**:
   - Verify API connectivity
   - Check if the appointment was properly created
   - Ensure date filters are set correctly

2. **Status Update Failures**:
   - Check network connectivity
   - Verify user permissions
   - Ensure proper authentication

3. **Time Slot Conflicts**:
   - Check for overlapping appointments
   - Verify stylist availability
   - Ensure time zone settings are correct