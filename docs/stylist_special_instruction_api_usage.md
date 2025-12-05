# Stylist Special Instruction API Usage

## Overview
This document explains how to use the new `StylistAlterationSpecialInstructionAddEvent` to save special instructions for alteration products.

## API Endpoint
```
POST /api/v1/stylist/order/splInstructionsAltreation
```

## Request Body Format
```json
{
  "customerId": "67c7ee73ad125d2ec59c37e0",
  "orderId": "68a9566800b365805a96df05",
  "products": [
    {
      "productId": "68abdbdbc523bbc2e6a47556",
      "name": "Product 1.1",
      "specialInstructions": [
        {
          "instructionPhoto": [
            "http://dummy-image-url1.jpg",
            "http://dummy-image-url2.jpg",
            "http://dummy-image-url3.jpg"
          ],
          "instructionNotes": [
            "http://dummy-image-url1.jpg",
            "http://dummy-image-url2.jpg",
            "http://dummy-image-url3.jpg"
          ],
          "instructionHandNotes": [
            "ms1",
            "ms2",
            "ms3",
            "ms4"
          ],
          "instructionVoice": [
            "http://dummy-image-url1.jpg",
            "http://dummy-image-url2.jpg",
            "http://dummy-image-url3.jpg"
          ]
        }
      ]
    }
  ]
}
```

## Usage Example

### 1. Import Required Classes
```dart
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
```

### 2. Create Products Data
```dart
final products = [
  {
    "productId": "68abdbdbc523bbc2e6a47556",
    "name": "Product 1.1",
    "specialInstructions": [
      {
        "instructionPhoto": [
          "http://dummy-image-url1.jpg",
          "http://dummy-image-url2.jpg",
        ],
        "instructionNotes": [
          "http://dummy-image-url1.jpg",
          "http://dummy-image-url2.jpg",
        ],
        "instructionHandNotes": [
          "ms1",
          "ms2",
          "ms3",
        ],
        "instructionVoice": [
          "http://dummy-voice-url1.mp3",
          "http://dummy-voice-url2.mp3",
        ]
      }
    ]
  }
];
```

### 3. Dispatch Event
```dart
BlocProvider.of<StylistBloc>(context).add(
  StylistAlterationSpecialInstructionAddEvent(
    customerId: "67c7ee73ad125d2ec59c37e0",
    orderId: "68a9566800b365805a96df05",
    products: List<Map<String, dynamic>>.from(products),
    onSuccess: () {
      // Handle success
      print("Special instructions saved successfully!");
      context.pop(); // Navigate back
    },
  ),
);
```

### 4. Handle States in UI
```dart
BlocConsumer<StylistBloc, StylistState>(
  listener: (context, state) {
    if (state is StylistAlterationSpecialInstructionSavedState) {
      // Special instructions saved successfully
      print("Special instructions saved!");
    }
  },
  builder: (context, state) {
    return ReusableButton(
      text: 'Save Special Instructions',
      isLoading: state is StylistAlterationSpecialInstructionAddingState,
      onPressed: () {
        // Dispatch event here
      },
    );
  },
);
```

## States Available

- `StylistAlterationSpecialInstructionAddingState`: When API call is in progress
- `StylistAlterationSpecialInstructionSavedState`: When API call is successful

## Error Handling
The API automatically handles errors and shows appropriate snackbar messages for:
- Network errors
- Server errors
- Validation errors

## Notes
- All URLs in `instructionPhoto`, `instructionNotes`, and `instructionVoice` should be valid image/audio URLs
- `instructionHandNotes` should contain text instructions
- The API returns a success/error response that is automatically handled by the bloc
