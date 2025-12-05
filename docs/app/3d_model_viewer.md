# 3D Model Viewer Documentation

## Overview

The 3D Model Viewer is a key feature of the Lovoj application that allows users to visualize clothing designs in three dimensions. This feature enables users to see how different fabrics would look on various garment types before placing an order, enhancing the shopping experience and reducing returns due to mismatched expectations.

## Key Components

### ThreeDModelViewer

The main widget that orchestrates the 3D model viewing experience. It's implemented as a `HookWidget` to efficiently manage state using Flutter Hooks.

**Key Features:**

- **Gender Selection**: Users can choose between Men's and Women's clothing categories
- **Product Category Selection**: Different garment types are available based on gender selection
- **Fabric Visualization**: Apply selected fabrics to 3D models in real-time
- **Image Upload**: Users can upload custom fabric images to visualize on garments
- **QR Code Scanning**: Scan fabric QR codes to quickly apply them to models
- **Image Sharing**: Share rendered 3D model images with others

### Model Types

The application supports various garment types for both men and women:

**Men's Clothing:**
- Shirts
- Suits
- Bandhgala Suits
- Half Jackets
- Trench Coats
- Abayas

**Women's Clothing:**
- Kurtis
- Shirts
- Suits
- Trench Coats
- One Piece Dresses
- Abayas
- Skirts

## Technical Implementation

### WebView Integration

The 3D model viewer uses `InAppWebView` to render 3D models through a web-based Three.js implementation. This approach provides several benefits:

1. **Cross-Platform Compatibility**: Works consistently across iOS and Android
2. **Performance Optimization**: Uses hardware acceleration for smooth rendering
3. **JavaScript Bridge**: Enables bidirectional communication between Flutter and the web-based 3D renderer

### State Management

The component uses Flutter Hooks for efficient state management:

```dart
// State management examples
final gender = useState<String>("Men");
final productCategory = useState<String>("");
final isLoading = useState<bool>(false);
final webViewUrl = useState<String>("");
final progress = useState<int>(0);
```

### JavaScript Communication

The application establishes JavaScript handlers to enable communication between the Flutter app and the web-based 3D renderer:

```dart
// Add JavaScript handlers
controller.addJavaScriptHandler(
    handlerName: "share",
    callback: (args) {
      if (args.isNotEmpty) {
        shareImageText(args.first.toString());
      }
      return true;
    });

controller.addJavaScriptHandler(
    handlerName: "scanFabric",
    callback: (args) {
      debugPrint("Scan Fabric");
      scanFabric.call();
      return true;
    });
```

### Image Upload and Sharing

The 3D Model Viewer allows users to:

1. **Upload Custom Fabrics**: Users can upload images of fabrics to visualize on garments
2. **Scan Fabric QR Codes**: Quickly apply fabrics by scanning their QR codes
3. **Share Rendered Images**: Share the final 3D model visualization with others

## User Flow

1. **Launch 3D Model Viewer**: User navigates to the 3D Model Viewer screen
2. **Select Gender**: User chooses between Men's or Women's clothing
3. **Select Product Category**: User selects a specific garment type (e.g., Shirt, Suit)
4. **View 3D Model**: The application loads a 3D model of the selected garment
5. **Apply Fabric**: User can select from available fabrics, upload a custom fabric image, or scan a fabric QR code
6. **Customize View**: User can rotate and zoom the 3D model to view it from different angles
7. **Share Image**: User can share a rendered image of the customized 3D model

## Integration with Other App Features

The 3D Model Viewer integrates with several other features of the Lovoj application:

- **Fabric Management**: Connects with the fabric database to apply selected fabrics to models
- **Order Creation**: Allows users to visualize products before placing orders
- **Authentication**: Uses user credentials to access personalized features and save preferences

## Best Practices for Development

1. **Performance Optimization**: 
   - Use headless WebView for initial loading to improve perceived performance
   - Implement loading indicators with progress tracking

2. **Error Handling**:
   - Handle network connectivity issues gracefully
   - Provide fallback options when 3D rendering fails

3. **User Experience**:
   - Ensure intuitive navigation between gender and product selection
   - Provide clear visual feedback during loading and processing operations

## Future Enhancements

1. **Offline Mode**: Cache commonly used 3D models for offline viewing
2. **AR Integration**: Add augmented reality features to visualize garments in real-world contexts
3. **Customization Options**: Allow users to adjust measurements and see how garments would fit
4. **Performance Improvements**: Optimize 3D model loading and rendering for faster performance

## Troubleshooting

### Common Issues

1. **Slow Loading**: 
   - Check network connectivity
   - Verify that the WebView cache is properly configured

2. **Rendering Problems**:
   - Ensure device supports hardware acceleration
   - Check for WebView version compatibility

3. **Image Upload Failures**:
   - Verify file size and format restrictions
   - Check server connectivity for image processing