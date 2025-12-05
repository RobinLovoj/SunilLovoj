// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:lovoj/quick_order_setup/model/button/add_button_hole_request.dart';
import 'package:lovoj/quick_order_setup/model/button/add_button_request.dart';
import 'package:lovoj/quick_order_setup/model/button/add_button_thread_request.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/embroidery_thread_color_request.dart';
import 'package:lovoj/quick_order_setup/model/font/embroidery_font_request.dart';
import 'package:lovoj/quick_order_setup/model/measurment/add_measurement_request.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_request.dart';

class QuickOrderSetupEvent extends Equatable {
  const QuickOrderSetupEvent();
  @override
  List<Object?> get props => [];
}

class QuickOrderSetupStylesEvent extends QuickOrderSetupEvent {
  final String gender;
  final String category;

  QuickOrderSetupStylesEvent({required this.gender, required this.category});

  QuickOrderSetupStylesEvent copyWith({
    String? gender,
    String? category,
  }) {
    return QuickOrderSetupStylesEvent(
      gender: gender ?? this.gender,
      category: category ?? this.category,
    );
  }
}

class QuickOrderSetupAllLibraryProductEvent extends QuickOrderSetupEvent {}

class QuickOrderSetupAllOwnProductEvent extends QuickOrderSetupEvent {
  final String storeId;

  QuickOrderSetupAllOwnProductEvent({required this.storeId});

  QuickOrderSetupAllOwnProductEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderSetupAllOwnProductEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}

class QuickOrderSetupButtonListEvent extends QuickOrderSetupEvent {
  final String category;

  QuickOrderSetupButtonListEvent({required this.category});

  QuickOrderSetupButtonListEvent copyWith({
    String? category,
  }) {
    return QuickOrderSetupButtonListEvent(
      category: category ?? this.category,
    );
  }
}

class QuickOrderSetupButtonHoleListEvent extends QuickOrderSetupEvent {
  final String category;

  QuickOrderSetupButtonHoleListEvent({required this.category});

  QuickOrderSetupButtonHoleListEvent copyWith({
    String? category,
  }) {
    return QuickOrderSetupButtonHoleListEvent(
      category: category ?? this.category,
    );
  }
}

class QuickOrderSetupMeasurementListEvent extends QuickOrderSetupEvent {
  final String category;
  final String gender;

  QuickOrderSetupMeasurementListEvent({
    required this.category,
    required this.gender,
  });

  QuickOrderSetupMeasurementListEvent copyWith({
    String? category,
    String? gender,
  }) {
    return QuickOrderSetupMeasurementListEvent(
      category: category ?? this.category,
      gender: gender ?? this.gender,
    );
  }
}

class QuickOrderSetupColorListEvent extends QuickOrderSetupEvent {
  QuickOrderSetupColorListEvent();

  QuickOrderSetupColorListEvent copyWith() {
    return QuickOrderSetupColorListEvent();
  }
}

class QuickOrderSetupThreadColorListEvent extends QuickOrderSetupEvent {
  QuickOrderSetupThreadColorListEvent();

  QuickOrderSetupThreadColorListEvent copyWith() {
    return QuickOrderSetupThreadColorListEvent();
  }
}

class QuickOrderSetupFontListEvent extends QuickOrderSetupEvent {
  QuickOrderSetupFontListEvent();

  QuickOrderSetupFontListEvent copyWith() {
    return QuickOrderSetupFontListEvent();
  }
}

class QuickOrderSetupAddProductEvent extends QuickOrderSetupEvent {
  final BuildContext? context;
  final QuickOrderSetupProductRequest request;

  QuickOrderSetupAddProductEvent({required this.request, this.context});

  QuickOrderSetupAddProductEvent copyWith({
    QuickOrderSetupProductRequest? request,
    BuildContext? context,
  }) {
    return QuickOrderSetupAddProductEvent(
      request: request ?? this.request,
      context: context ?? this.context,
    );
  }
}

class QuickOrderSetupAddMeasurementEvent extends QuickOrderSetupEvent {
  final BuildContext context;
  final QuickOrderSetupAddMeasurement request;

  QuickOrderSetupAddMeasurementEvent({required this.request, required this.context});

  QuickOrderSetupAddMeasurementEvent copyWith({
    BuildContext? context,
    QuickOrderSetupAddMeasurement? request,
  }) {
    return QuickOrderSetupAddMeasurementEvent(
      request: request ?? this.request,
      context: context ?? this.context,
    );
  }
}

class QuickOrderSetupAddButtonEvent extends QuickOrderSetupEvent {
  final QuickOrderSetupAddButtonRequest request;

  QuickOrderSetupAddButtonEvent({required this.request});

  QuickOrderSetupAddButtonEvent copyWith({
    QuickOrderSetupAddButtonRequest? request,
  }) {
    return QuickOrderSetupAddButtonEvent(
      request: request ?? this.request,
    );
  }
}

class QuickOrderSetupAddButtonHoleEvent extends QuickOrderSetupEvent {
  final QuickOrderSetupAddButtonHoleRequest request;

  QuickOrderSetupAddButtonHoleEvent({required this.request});

  QuickOrderSetupAddButtonHoleEvent copyWith({
    QuickOrderSetupAddButtonHoleRequest? request,
  }) {
    return QuickOrderSetupAddButtonHoleEvent(
      request: request ?? this.request,
    );
  }
}

class QuickOrderSetupAddButtonThreadEvent extends QuickOrderSetupEvent {
  final QuickOrderSetupAddButtonThreadRequest request;

  QuickOrderSetupAddButtonThreadEvent({required this.request});

  QuickOrderSetupAddButtonThreadEvent copyWith({
    QuickOrderSetupAddButtonThreadRequest? request,
  }) {
    return QuickOrderSetupAddButtonThreadEvent(
      request: request ?? this.request,
    );
  }
}

class EmbroideryThreadColorEvent extends QuickOrderSetupEvent {
  final EmbroideryThreadColorRequest request;

  EmbroideryThreadColorEvent({required this.request});

  EmbroideryThreadColorEvent copyWith({
    EmbroideryThreadColorRequest? request,
  }) {
    return EmbroideryThreadColorEvent(
      request: request ?? this.request,
    );
  }
}

class EmbroideryFontEvent extends QuickOrderSetupEvent {
  final EmbroideryFontRequest request;

  EmbroideryFontEvent({required this.request});

  EmbroideryFontEvent copyWith({
    EmbroideryFontRequest? request,
  }) {
    return EmbroideryFontEvent(
      request: request ?? this.request,
    );
  }
}

class QuickOrderSetupMeasurementImageEvent extends QuickOrderSetupEvent {
  final String file;

  QuickOrderSetupMeasurementImageEvent({required this.file});

  QuickOrderSetupMeasurementImageEvent copyWith({
    String? file,
  }) {
    return QuickOrderSetupMeasurementImageEvent(
      file: file ?? this.file,
    );
  }
}

class QuickOrderSetupButtonImageEvent extends QuickOrderSetupEvent {
  final String file;
  final bool isButton;
  final bool isButtonHole;

  QuickOrderSetupButtonImageEvent({required this.file, required this.isButton, required this.isButtonHole});

  QuickOrderSetupButtonImageEvent copyWith({
    String? file,
    bool? isProduct,
    bool? isSubProduct,
  }) {
    return QuickOrderSetupButtonImageEvent(
      file: file ?? this.file,
      isButton: isProduct ?? this.isButton,
      isButtonHole: isSubProduct ?? this.isButtonHole,
    );
  }
}

class QuickOrderSetupImageUploadEvent extends QuickOrderSetupEvent {
  final String file;
  final bool isProduct;
  final bool isSubProduct;
  final bool? isFront;

  QuickOrderSetupImageUploadEvent({
    required this.file,
    required this.isProduct,
    required this.isSubProduct,
    this.isFront,
  });

  QuickOrderSetupImageUploadEvent copyWith({
    String? file,
    bool? isProduct,
    bool? isSubProduct,
    bool? isFront,
  }) {
    return QuickOrderSetupImageUploadEvent(
      file: file ?? this.file,
      isProduct: isProduct ?? this.isProduct,
      isSubProduct: isSubProduct ?? this.isSubProduct,
      isFront: isFront ?? this.isFront,
    );
  }
}

class QuickOrderSetupGetProductEvent extends QuickOrderSetupEvent {
  final String storeId;
  final String genderName;
  final String categoryName;
  final String subCategoryName;
  final bool own;
  final bool showMessage;

  QuickOrderSetupGetProductEvent(
      {required this.storeId,
      this.genderName = '',
      this.categoryName = '',
      this.subCategoryName = '',
      this.own = false,
      this.showMessage = true});

  QuickOrderSetupGetProductEvent copyWith({
    String? storeId,
    String? genderName,
    String? categoryName,
    String? subCategoryName,
    bool? own,
    bool? showMessage,
  }) {
    return QuickOrderSetupGetProductEvent(
      storeId: storeId ?? this.storeId,
      genderName: genderName ?? this.genderName,
      categoryName: categoryName ?? this.categoryName,
      subCategoryName: subCategoryName ?? this.subCategoryName,
      own: own ?? this.own,
      showMessage: showMessage ?? this.showMessage,
    );
  }
}

class QuickOrderSetupGetMeasurementEvent extends QuickOrderSetupEvent {
  final String storeId;
  final String genderName;
  final String categoryName;
  final bool own;
  final bool showMessage;

  QuickOrderSetupGetMeasurementEvent({
    required this.storeId,
    this.genderName = '',
    this.categoryName = '',
    this.own = false,
    this.showMessage = false,
  });

  QuickOrderSetupGetMeasurementEvent copyWith({
    String? storeId,
    String? genderName,
    String? categoryName,
    bool? own,
    bool? showMessage,
  }) {
    return QuickOrderSetupGetMeasurementEvent(
      storeId: storeId ?? this.storeId,
      genderName: genderName ?? this.genderName,
      categoryName: categoryName ?? this.categoryName,
      own: own ?? this.own,
      showMessage: showMessage ?? this.showMessage,
    );
  }
}

class QuickOrderSetupDeleteProductEvent extends QuickOrderSetupEvent {
  final String productId;

  QuickOrderSetupDeleteProductEvent({required this.productId});

  QuickOrderSetupDeleteProductEvent copyWith({
    String? productId,
  }) {
    return QuickOrderSetupDeleteProductEvent(
      productId: productId ?? this.productId,
    );
  }
}

class QuickOrderSetupGetOwnButtonsEvent extends QuickOrderSetupEvent {
  final String storeId;

  QuickOrderSetupGetOwnButtonsEvent({required this.storeId});

  QuickOrderSetupGetOwnButtonsEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderSetupGetOwnButtonsEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}

class QuickOrderSetupGetOwnButtonHolesEvent extends QuickOrderSetupEvent {
  final String storeId;

  QuickOrderSetupGetOwnButtonHolesEvent({required this.storeId});

  QuickOrderSetupGetOwnButtonHolesEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderSetupGetOwnButtonHolesEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}

class QuickOrderSetupGetOwnButtonThreadsEvent extends QuickOrderSetupEvent {
  final String storeId;

  QuickOrderSetupGetOwnButtonThreadsEvent({required this.storeId});

  QuickOrderSetupGetOwnButtonThreadsEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderSetupGetOwnButtonThreadsEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}

class QuickOrderSetupGetOwnFontsEvent extends QuickOrderSetupEvent {
  final String storeId;

  QuickOrderSetupGetOwnFontsEvent({required this.storeId});

  QuickOrderSetupGetOwnFontsEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderSetupGetOwnFontsEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}

class QuickOrderSetupGetOwnEmbroideryThreadEvent extends QuickOrderSetupEvent {
  final String storeId;

  QuickOrderSetupGetOwnEmbroideryThreadEvent({required this.storeId});

  QuickOrderSetupGetOwnEmbroideryThreadEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderSetupGetOwnEmbroideryThreadEvent(
      storeId: storeId ?? this.storeId,
    );
  }
}
