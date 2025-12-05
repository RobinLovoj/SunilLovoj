// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:lovoj/quick_order_setup/model/button/button_hole_list.dart';
import 'package:lovoj/quick_order_setup/model/button/button_list.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/embroidery_color.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_embroidery_font.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/thread_colors.dart';
import 'package:lovoj/quick_order_setup/model/font/font_list.dart';
import 'package:lovoj/quick_order_setup/model/measurment/get_measurement_response.dart';
import 'package:lovoj/quick_order_setup/model/measurment/measurment_list.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_response.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/quick_order_setup/model/product/subProduct_add_response.dart';
import 'package:lovoj/quick_order_setup/model/sub_styles_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class QuickOrderSetupState extends Equatable {
  @override
  List<Object?> get props => [];

  QuickOrderSetupState copyWith() {
    return QuickOrderSetupState();
  }
}

// Loading State
class QuickOrderSetupLoadingState extends QuickOrderSetupState {}

class QuickOrderSetupAddState extends QuickOrderSetupState {
  final ApiStatusEnum? apiStatusEnum;
  QuickOrderSetupAddState({this.apiStatusEnum});

  QuickOrderSetupAddState copyWith({ApiStatusEnum? apiStatusEnum}) {
    return QuickOrderSetupAddState(
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum);
  }
}

class QuickOrderSetupAddSubState extends QuickOrderSetupState {
  final ApiStatusEnum? apiStatusEnum;

  QuickOrderSetupAddSubState({required this.apiStatusEnum});
  QuickOrderSetupAddSubState copyWith({ApiStatusEnum? apiStatusEnum}) {
    return QuickOrderSetupAddSubState(
        apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum);
  }
}

class QuickOrderSetupProductLoadingState extends QuickOrderSetupState {}

class QuickOrderSetupStylesState extends QuickOrderSetupState {
  final QuickOrderSetupGetProductResponse styles;

  QuickOrderSetupStylesState({required this.styles});

  QuickOrderSetupStylesState copyWith({
    QuickOrderSetupGetProductResponse? styles,
  }) {
    return QuickOrderSetupStylesState(
      styles: styles ?? this.styles,
    );
  }
}

class QuickOrderSetupLibraryProductState extends QuickOrderSetupState {
  final QuickOrderSetupGetProductResponse library;

  QuickOrderSetupLibraryProductState({required this.library});

  QuickOrderSetupLibraryProductState copyWith({
    QuickOrderSetupGetProductResponse? library,
  }) {
    return QuickOrderSetupLibraryProductState(
      library: library ?? this.library,
    );
  }
}

class QuickOrderSetupButtonListState extends QuickOrderSetupState {
  final QuickOrderSetupButtonList list;

  QuickOrderSetupButtonListState({required this.list});

  QuickOrderSetupButtonListState copyWith({
    QuickOrderSetupButtonList? list,
  }) {
    return QuickOrderSetupButtonListState(
      list: list ?? this.list,
    );
  }
}

class QuickOrderSetupButtonHoleListState extends QuickOrderSetupState {
  final QuickOrderSetupButtonHoleList list;

  QuickOrderSetupButtonHoleListState({required this.list});

  QuickOrderSetupButtonHoleListState copyWith({
    QuickOrderSetupButtonHoleList? list,
  }) {
    return QuickOrderSetupButtonHoleListState(
      list: list ?? this.list,
    );
  }
}

class QuickOrderSetupFontListState extends QuickOrderSetupState {
  final QuickOrderSetupFonts list;

  QuickOrderSetupFontListState({required this.list});

  QuickOrderSetupFontListState copyWith({
    QuickOrderSetupFonts? list,
  }) {
    return QuickOrderSetupFontListState(
      list: list ?? this.list,
    );
  }
}

class QuickOrderSetupMeasurementState extends QuickOrderSetupState {
  final QuickOrderSetupMeasurmentList list;

  QuickOrderSetupMeasurementState({required this.list});

  QuickOrderSetupMeasurementState copyWith({
    QuickOrderSetupMeasurmentList? list,
  }) {
    return QuickOrderSetupMeasurementState(
      list: list ?? this.list,
    );
  }
}

class QuickOrderSetupColorListState extends QuickOrderSetupState {
  final QuickOrderSetupButtonThreads list;
  QuickOrderSetupColorListState(
    this.list,
  );

  QuickOrderSetupColorListState copyWith({
    QuickOrderSetupButtonThreads? list,
  }) {
    return QuickOrderSetupColorListState(
      list ?? this.list,
    );
  }
}

class QuickOrderSetupThreadColorListState extends QuickOrderSetupState {
  final QuickOrderSetupColors list;
  QuickOrderSetupThreadColorListState(
    this.list,
  );

  QuickOrderSetupThreadColorListState copyWith({
    QuickOrderSetupColors? list,
  }) {
    return QuickOrderSetupThreadColorListState(
      list ?? this.list,
    );
  }
}

class QuickOrderSetupAddProductState extends QuickOrderSetupState {
  final QuickOrderSetupProductAddResponse productList;

  QuickOrderSetupAddProductState({required this.productList});

  QuickOrderSetupAddProductState copyWith({
    QuickOrderSetupProductAddResponse? productList,
  }) {
    return QuickOrderSetupAddProductState(
      productList: productList ?? this.productList,
    );
  }
}

class QuickOrderSetupImageUploadingState extends QuickOrderSetupState {}

class QuickOrderSetupImageUploadedState extends QuickOrderSetupState {
  final bool isProductImage;
  final bool isSubproduct;
  final String imageUrl;
  final bool? isFront;

  QuickOrderSetupImageUploadedState({
    required this.isProductImage,
    required this.isSubproduct,
    required this.imageUrl,
    this.isFront,
  });

  QuickOrderSetupImageUploadedState copyWith({
    bool? isProductImage,
    bool? isSubproduct,
    String? imageUrl,
    bool? isFront,
  }) {
    return QuickOrderSetupImageUploadedState(
      isProductImage: isProductImage ?? this.isProductImage,
      isSubproduct: isSubproduct ?? this.isSubproduct,
      imageUrl: imageUrl ?? this.imageUrl,
          isFront: isFront ?? this.isFront,
    );
  }
}

class QuickOrderSetupGetProductState extends QuickOrderSetupState {
  final QuickOrderSetupGetProductResponse products;

  QuickOrderSetupGetProductState({required this.products});

  QuickOrderSetupGetProductState copyWith({
    QuickOrderSetupGetProductResponse? products,
  }) {
    return QuickOrderSetupGetProductState(
      products: products ?? this.products,
    );
  }
}

class QuickOrderSetupGetMeasurementState extends QuickOrderSetupState {
  final QuickOrderSetupGetMeasurement measurement;

  QuickOrderSetupGetMeasurementState({required this.measurement});

  QuickOrderSetupGetMeasurementState copyWith({
    QuickOrderSetupGetMeasurement? measurement,
  }) {
    return QuickOrderSetupGetMeasurementState(
      measurement: measurement ?? this.measurement,
    );
  }
}

class QuickOrderSetupGetOwnButtonsState extends QuickOrderSetupState {
  final QuickOrderSetupOwnButtons buttons;

  QuickOrderSetupGetOwnButtonsState({required this.buttons});

  QuickOrderSetupGetOwnButtonsState copyWith({
    QuickOrderSetupOwnButtons? buttons,
  }) {
    return QuickOrderSetupGetOwnButtonsState(
      buttons: buttons ?? this.buttons,
    );
  }
}

class QuickOrderSetupGetOwnButtonHolesState extends QuickOrderSetupState {
  final QuickOrderSetupOwnButtonHoles holes;

  QuickOrderSetupGetOwnButtonHolesState({required this.holes});

  QuickOrderSetupGetOwnButtonHolesState copyWith({
    QuickOrderSetupOwnButtonHoles? holes,
  }) {
    return QuickOrderSetupGetOwnButtonHolesState(
      holes: holes ?? this.holes,
    );
  }
}

class QuickOrderSetupGetOwnButtonThreadsState extends QuickOrderSetupState {
  final QuickOrderSetupOwnButtonThread threads;

  QuickOrderSetupGetOwnButtonThreadsState({required this.threads});

  QuickOrderSetupGetOwnButtonThreadsState copyWith({
    QuickOrderSetupOwnButtonThread? threads,
  }) {
    return QuickOrderSetupGetOwnButtonThreadsState(
      threads: threads ?? this.threads,
    );
  }
}

class QuickOrderSetupGetOwnFontsState extends QuickOrderSetupState {
  final EmbroideryOwnFont fonts;

  QuickOrderSetupGetOwnFontsState({required this.fonts});

  QuickOrderSetupGetOwnFontsState copyWith({
    EmbroideryOwnFont? fonts,
  }) {
    return QuickOrderSetupGetOwnFontsState(
      fonts: fonts ?? this.fonts,
    );
  }
}

class QuickOrderSetupGetOwnEmbroideryState extends QuickOrderSetupState {
  final EmbroideryThreadOwn threads;

  QuickOrderSetupGetOwnEmbroideryState({required this.threads});

  QuickOrderSetupGetOwnEmbroideryState copyWith({
    EmbroideryThreadOwn? threads,
  }) {
    return QuickOrderSetupGetOwnEmbroideryState(
      threads: threads ?? this.threads,
    );
  }
}

class SubStylesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SubStylesLoadingState extends SubStylesState {}

class SubStylesToggleState extends SubStylesState {}

class SubStylesGetState extends SubStylesState {
  final SubStylesModel subStyles;

  SubStylesGetState({required this.subStyles});

  SubStylesGetState copyWith({
    SubStylesModel? subStyles,
  }) {
    return SubStylesGetState(
      subStyles: subStyles ?? this.subStyles,
    );
  }
}

class SubStyleAddStyleState extends SubStylesState {
  final QuickOrderSetupSubProductAddResponse subProductList;

  SubStyleAddStyleState({required this.subProductList});

  SubStyleAddStyleState copyWith({
    QuickOrderSetupSubProductAddResponse? subProductList,
  }) {
    return SubStyleAddStyleState(
      subProductList: subProductList ?? this.subProductList,
    );
  }
}
