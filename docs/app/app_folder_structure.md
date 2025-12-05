# App Folder Structure Documentation

## Overview

The `app` folder contains core application components that are used throughout the Lovoj application. This directory houses reusable widgets, utility functions, styling definitions, and other essential elements that form the foundation of the application.

## Directory Structure

### Widgets (`app_widgets/`)

Contains reusable UI components used throughout the application:

- **Animated Components**
  - `app_animated_stepper/` - Step indicators for multi-step processes
  - `app_audio_player/` - Audio playback components
  - `wave_animation/` - Wave animation effects

- **Input Components**
  - `reusable_textfiled/` - Text input fields
  - `reusable_checkbox/` - Checkbox components
  - `reusable_radiobutton/` - Radio button components
  - `reusable_date_picker/` - Date selection components
  - `custom_dropdown/` - Dropdown selection components
  - `reusable_phone_field/` - Phone number input fields

- **Display Components**
  - `reusable_text/` - Text display components
  - `reusable_image/` - Image display components
  - `reusable_circularprogress/` - Loading indicators
  - `reusable_separator/` - Visual separators
  - `app_gif/` - GIF display components
  - `full_image_view/` - Full-screen image viewers
  - `skelton_effect/` - Loading skeleton effects

- **Interactive Components**
  - `reusable_button/` - Button components
  - `reusable_like_button/` - Like/favorite buttons
  - `app_rating/` - Rating components
  - `app_refresh_indicator/` - Pull-to-refresh components
  - `app_show_more/` - Expandable content components

- **Layout Components**
  - `auto_reszable/` - Auto-resizing components
  - `dotted_border/` - Dotted border decorations
  - `flip_card/` - Flip animation cards
  - `popover_dropdown/` - Popover menus

- **Specialized Components**
  - `gender_dailouge/` - Gender selection dialogs
  - `google_map/` - Map integration components
  - `widget_to_image/` - Widget to image conversion utilities

### App Bar (`app_bar/`)

- `reusable_appbar.dart` - Consistent app bar implementation used across screens

### Camera Functionality (`app_camera/`)

- `app_camera.dart` - Camera implementation
- `full_screen_video_preview.dart` - Video preview component
- `reusable_video_picker.dart` - Video selection component

### Styling (`app_color/` and `app_font/`)

- `app_color.dart` - Color constants used throughout the app
- `app_font.dart` - Font family definitions

### Assets (`app_images/`, `app_svg_images/`, `app_png_images/`)

- `app_images.dart` - Image asset references
- `svg_images.dart` - SVG asset references
- `png_images.dart` - PNG asset references

### Navigation (`app_routes/` and `app_routes_name/`)

- `app_routes.dart` - Route definitions
- `app_route_name.dart` - Route name constants
- `page_animation_enum.dart` - Page transition animations
- `route_observer.dart` - Route observation utilities
- `router_transition_factory.dart` - Transition factory for routes

### Notifications (`app_snackbar/` and `one_signal/`)

- `reusable_snackbar.dart` - Snackbar notification implementation
- `one_signal_init.dart` - OneSignal push notification integration

### Networking (`app_socket/` and `app_urls/`)

- `app_socket.dart` - Socket connection implementation
- `api_urls.dart` - API endpoint URLs
- `custom_urls.dart` - Custom URL definitions

### Utilities

- `app_function/` - Utility functions
  - `count_down/` - Countdown timer utilities
  - `debouncer/` - Debounce function implementation
  - `directory_path/` - Directory path utilities
  - `fix_grid_hieght/` - Grid height adjustment utilities
  - `share_data.dart` - Data sharing utilities

- `app_exit/` - Application exit handling
  - `showExitPopup.dart` - Exit confirmation dialog

- `avatar_glow/` - Glow effect utilities
  - `avatar_glow.dart` - Avatar glow implementation
  - `widget_to_text.dart` - Widget to text conversion

- `custom_hook/` - Custom Flutter hooks
  - `form_key_hook.dart` - Form key hook
  - `use_audio.dart` - Audio hook
  - `use_camera_controller.dart` - Camera controller hook
  - `use_interval.dart` - Interval hook
  - `use_network.dart` - Network hook
  - `use_network_video.dart` - Network video hook

- `extension/` - Extension methods
  - `next_focus_textfield.dart` - TextField focus extension

- `url_launcher/` - URL launching utilities
  - `app_urls_sender.dart` - URL launching implementation

### Validation (`app_validations/`)

- `adhar_validator.dart` - Aadhaar card validation
- `validation_mixin.dart` - Validation utility mixin

### Data Management

- `data_constant/` - Data constants
  - `app_path_provider.dart` - Path provider utilities
  - `data_constant.dart` - Application constants
  - `permission_popup.dart` - Permission request dialogs
  - `video_thumb_generator.dart` - Video thumbnail generation

- `secure_storage/` - Secure storage implementation
  - `secure_storage.dart` - Secure storage utilities

### Service Locator

- `service_locator/` - Dependency injection
  - `service_locator.dart` - Service locator implementation

### Location Services

- `location_service/` - Location service implementation
  - `location_service.dart` - Location service
  - `location_service_handler.dart` - Location service handler

- `use_geolocation/` - Geolocation hooks
  - `use_geo_location.dart` - Geolocation hook

### Contact and Communication

- `app_contact_picker/` - Contact selection
  - `contact_picker.dart` - Contact picker implementation

- `app_dynamic_links/` - Dynamic link handling
  - `app_dynamic_links.dart` - Dynamic links implementation

### Error Handling

- `app_error_widget/` - Error display components
  - `error_stack.dart` - Error stack implementation
  - `error_stack_widget.dart/` - Error stack widget

### Internet Connection

- `internet_connection/` - Network connectivity
  - `internet_connection.dart` - Internet connection monitoring

## Usage Guidelines

### Widgets

When creating new UI components, leverage the existing reusable widgets from `app_widgets/` to maintain consistency across the application. For example:

```dart
ReusableText(
  text: 'Hello World',
  style: AppFont.poppinsMedium.copyWith(
    color: AppColor.black,
    fontSize: 16,
  ),
)
```

### Styling

Always use the color and font constants defined in `app_color/` and `app_font/` to maintain a consistent look and feel:

```dart
color: AppColor.pinkButton,
fontFamily: AppFont.poppins,
```

### Navigation

Use the route names defined in `app_routes_name/` for navigation:

```dart
Navigator.pushNamed(context, AppRouteName.dashboard);
```

### Error Handling

Use the snackbar implementation for user notifications:

```dart
ReusableSnackbar.show(
  context: context,
  message: 'Operation completed successfully',
  type: SnackbarType.success,
);
```

## Best Practices

1. **Reuse Existing Components**: Before creating new widgets, check if a suitable component already exists in the `app/` directory.

2. **Maintain Styling Consistency**: Always use the predefined colors and fonts from `app_color/` and `app_font/`.

3. **Leverage Hooks**: Use the custom hooks in `custom_hook/` for state management where appropriate.

4. **Follow Validation Patterns**: Use the validation utilities in `app_validations/` for form validation.

5. **Handle Errors Gracefully**: Use the error handling components in `app_error_widget/` to display errors in a user-friendly manner.

6. **Secure Data**: Use the secure storage implementation in `secure_storage/` for sensitive data.