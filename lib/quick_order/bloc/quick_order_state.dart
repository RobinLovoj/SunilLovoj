import 'package:equatable/equatable.dart';

import 'package:lovoj/accessories_settings/model/accessories_search.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';
import 'package:lovoj/customer/model/get_all_measurement_model.dart';
import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';
import 'package:lovoj/quick_order/model/alteration_product_response_model.dart';
import 'package:lovoj/quick_order/model/contrast/quick_order_search_fabric_response_model.dart';
import 'package:lovoj/quick_order/model/customer/customer_measurements.dart';
import 'package:lovoj/quick_order/model/customer/customer_product.dart';
import 'package:lovoj/quick_order/model/customer/search_user_model.dart';
import 'package:lovoj/quick_order/model/order_search_response.dart';
import 'package:lovoj/quick_order/model/quick_product/all_product_model.dart';
import 'package:lovoj/quick_order/model/quick_product/default_style_model.dart';
import 'package:lovoj/quick_order/model/ready_made/readymade_delete_response_model.dart';
import 'package:lovoj/quick_order/model/ready_made_accessories/acessories_delete_response.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_embroidery_font.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';
import 'package:lovoj/quick_order_setup/model/measurment/get_measurement_response.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/ready_made/model/ready_made_search.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class QuickOrderState extends Equatable {
  @override
  List<Object?> get props => [];

  QuickOrderState copyWith() {
    return QuickOrderState();
  }
}

class QuickOrderLoadingState extends QuickOrderState {}

class QuickOrderProductLoadingState extends QuickOrderState {}

class QuickOrderProductDeletingState extends QuickOrderState {}

class QuickOrderCreateCustomerState extends QuickOrderState {
  final ApiStatusEnum? apiStatusEnum;
  QuickOrderCreateCustomerState({this.apiStatusEnum});
  QuickOrderCreateCustomerState copyWith({ApiStatusEnum? apiStatusEnum}) {
    return QuickOrderCreateCustomerState(apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum);
  }
}

class QuickOrderSearchUserState extends QuickOrderState {
  final QucikOrderSearchUserModel user;

  QuickOrderSearchUserState({required this.user});

  QuickOrderSearchUserState copyWith({
    QucikOrderSearchUserModel? user,
  }) {
    return QuickOrderSearchUserState(
      user: user ?? this.user,
    );
  }
}

class QuickOrderProductFabricSearchState extends QuickOrderState {
  final QuickOrderSearchFabricResponseModel? qOSearchFabric;

  QuickOrderProductFabricSearchState({required this.qOSearchFabric});

  QuickOrderProductFabricSearchState copyWith({
    QuickOrderSearchFabricResponseModel? qOSearchFabric,
  }) {
    return QuickOrderProductFabricSearchState(
      qOSearchFabric: qOSearchFabric ?? this.qOSearchFabric,
    );
  }
}

class QuickOrderAllProductState extends QuickOrderState {
  final ProductListModel products;

  QuickOrderAllProductState({required this.products});

  QuickOrderAllProductState copyWith({
    ProductListModel? products,
  }) {
    return QuickOrderAllProductState(
      products: products ?? this.products,
    );
  }
}

class QuickOrderProductSearchState extends QuickOrderState {
  final ProductListModel products;

  QuickOrderProductSearchState({required this.products});

  QuickOrderProductSearchState copyWith({
    ProductListModel? products,
  }) {
    return QuickOrderProductSearchState(
      products: products ?? this.products,
    );
  }
}

class QuickOrderDefaultStyleState extends QuickOrderState {
  final DefaultStyleList styles;

  QuickOrderDefaultStyleState({required this.styles});

  QuickOrderDefaultStyleState copyWith({
    DefaultStyleList? styles,
  }) {
    return QuickOrderDefaultStyleState(
      styles: styles ?? this.styles,
    );
  }
}

class QuickOrderSubProductSearchState extends QuickOrderState {
  final ProductListModel subProducts;

  QuickOrderSubProductSearchState({required this.subProducts});

  QuickOrderSubProductSearchState copyWith({
    ProductListModel? subProducts,
  }) {
    return QuickOrderSubProductSearchState(
      subProducts: subProducts ?? this.subProducts,
    );
  }
}

class QuickOrderCheckOrderNumberState extends QuickOrderState {
  final bool isAvailable;

  QuickOrderCheckOrderNumberState({required this.isAvailable});

  QuickOrderCheckOrderNumberState copyWith({
    bool? isAvailable,
  }) {
    return QuickOrderCheckOrderNumberState(
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}

class QuickOrderGetMeasumentState extends QuickOrderState {
  final QuickOrderSetupGetMeasurement itemList;

  QuickOrderGetMeasumentState({required this.itemList});

  QuickOrderGetMeasumentState copyWith({
    QuickOrderSetupGetMeasurement? itemList,
  }) {
    return QuickOrderGetMeasumentState(
      itemList: itemList ?? this.itemList,
    );
  }
}

class QuickOrderProductSavingState extends QuickOrderState {
  final bool isSaving;

  QuickOrderProductSavingState({required this.isSaving});

  QuickOrderProductSavingState copyWith({
    bool? isSaving,
  }) {
    return QuickOrderProductSavingState(
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

class QuickOrderImageUploadingState extends QuickOrderState {}

class QuickOrderUploadedImageState extends QuickOrderState {
  final String imageUrl;
  QuickOrderUploadedImageState({required this.imageUrl});
  QuickOrderUploadedImageState copyWith({
    String? imageUrl,
  }) {
    print("Image UPloaded --->");
    return QuickOrderUploadedImageState(
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class QuickOrderUploadContrastImageState extends QuickOrderState {
  final String imageUrl;

  QuickOrderUploadContrastImageState({required this.imageUrl});

  QuickOrderUploadContrastImageState copyWith({
    String? imageUrl,
  }) {
    return QuickOrderUploadContrastImageState(
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class QuickOrderVoiceNodeUploading extends QuickOrderState {}

class QuickOrderVoiceNodeUploadState extends QuickOrderState {
  final String imageUrl;

  QuickOrderVoiceNodeUploadState({required this.imageUrl});

  QuickOrderVoiceNodeUploadState copyWith({
    String? imageUrl,
  }) {
    return QuickOrderVoiceNodeUploadState(
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class QuickOrderGetCustomerProductState extends QuickOrderState {
  final CustomerProducts products;

  QuickOrderGetCustomerProductState({required this.products});

  QuickOrderGetCustomerProductState copyWith({
    CustomerProducts? products,
  }) {
    return QuickOrderGetCustomerProductState(
      products: products ?? this.products,
    );
  }
}

class QuickOrderSubLoadingState extends QuickOrderState {}

class QuickOrderCustomerAllMeasurementSate extends QuickOrderState {
  final CustomerMeasurements measurements;

  QuickOrderCustomerAllMeasurementSate({required this.measurements});

  QuickOrderCustomerAllMeasurementSate copyWith({
    CustomerMeasurements? measurements,
  }) {
    return QuickOrderCustomerAllMeasurementSate(
      measurements: measurements ?? this.measurements,
    );
  }
}

class QuickOrderInstructionSavingState extends QuickOrderState {
  final bool isSaving;

  QuickOrderInstructionSavingState({required this.isSaving});

  QuickOrderInstructionSavingState copyWith({
    bool? isSaving,
  }) {
    return QuickOrderInstructionSavingState(
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

class QuickOrderContrastState extends QuickOrderState {
  final QuickOrderSetupOwnButtonThread colors;
  final EmbroideryThreadOwn threadColors;
  final QuickOrderSetupOwnButtons buttonList;
  final QuickOrderSetupOwnButtonHoles buttonHoleList;
  final EmbroideryOwnFont fontList;

  QuickOrderContrastState({
    required this.colors,
    required this.threadColors,
    required this.buttonList,
    required this.buttonHoleList,
    required this.fontList,
  });

  QuickOrderContrastState copyWith({
    QuickOrderSetupOwnButtonThread? colors,
    EmbroideryThreadOwn? threadColors,
    QuickOrderSetupOwnButtons? buttonList,
    QuickOrderSetupOwnButtonHoles? buttonHoleList,
    EmbroideryOwnFont? fontList,
  }) {
    return QuickOrderContrastState(
      colors: colors ?? this.colors,
      threadColors: threadColors ?? this.threadColors,
      buttonList: buttonList ?? this.buttonList,
      buttonHoleList: buttonHoleList ?? this.buttonHoleList,
      fontList: fontList ?? this.fontList,
    );
  }
}

class QuickOrderContrastSavingState extends QuickOrderState {
  final bool isSaving;

  QuickOrderContrastSavingState({required this.isSaving});

  QuickOrderContrastSavingState copyWith({
    bool? isSaving,
  }) {
    return QuickOrderContrastSavingState(
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

class QuickOrderReadyMadeSearchState extends QuickOrderState {
  final ReadyMadeSetupSearch searchList;

  QuickOrderReadyMadeSearchState({required this.searchList});

  QuickOrderReadyMadeSearchState copyWith({
    ReadyMadeSetupSearch? searchList,
  }) {
    return QuickOrderReadyMadeSearchState(
      searchList: searchList ?? this.searchList,
    );
  }
}

class QuickOrderAccessoriesSearchState extends QuickOrderState {
  final AccessoriesSetupSearch searchList;

  QuickOrderAccessoriesSearchState({required this.searchList});

  QuickOrderAccessoriesSearchState copyWith({
    AccessoriesSetupSearch? searchList,
  }) {
    return QuickOrderAccessoriesSearchState(
      searchList: searchList ?? this.searchList,
    );
  }
}

class GetAllMeasurementsState extends QuickOrderState {
  final GetAllMeasurementModel getAllMeasurements;

  GetAllMeasurementsState({required this.getAllMeasurements});
}

class QuickOrderSearchOrderState extends QuickOrderState {
  final QuickOrderSearchOrderResult result;

  QuickOrderSearchOrderState({required this.result});

  QuickOrderSearchOrderState copyWith({
    QuickOrderSearchOrderResult? result,
  }) {
    return QuickOrderSearchOrderState(
      result: result ?? this.result,
    );
  }
}

class QuickOrderStatusMarkingState extends QuickOrderState {
  final bool isComplete;

  QuickOrderStatusMarkingState({required this.isComplete});
}

class QuickOrderLoadReadyMadeState extends QuickOrderState {
  final ReadyMadeSetupGallary readyMade;

  QuickOrderLoadReadyMadeState({required this.readyMade});

  QuickOrderLoadReadyMadeState copyWith({
    ReadyMadeSetupGallary? readyMade,
  }) {
    return QuickOrderLoadReadyMadeState(
      readyMade: readyMade ?? this.readyMade,
    );
  }
}

class QuickOrderLoadAccessoriesState extends QuickOrderState {
  final AccessoriesSetupGallary accessories;

  QuickOrderLoadAccessoriesState({required this.accessories});

  QuickOrderLoadAccessoriesState copyWith({
    AccessoriesSetupGallary? accessories,
  }) {
    return QuickOrderLoadAccessoriesState(
      accessories: accessories ?? this.accessories,
    );
  }
}

class AlterationProductState extends QuickOrderState {
  final AlterationProductResponse alteration;

  AlterationProductState({
    required this.alteration,
  });

  AlterationProductState copyWith({
    AlterationProductResponse? alteration,
  }) {
    return AlterationProductState(
      alteration: alteration ?? this.alteration,
    );
  }
}

class QuickOrderAlterationSavingState extends QuickOrderState {}

class QuickOrderReadymadeDeletedState extends QuickOrderState {
  final ReadyMadeDeleteResponseModel result;

  QuickOrderReadymadeDeletedState({required this.result});
}

class QuickOrderAccessoriesDeletedState extends QuickOrderState {
  final AccessoryRemovalResponse result;

  QuickOrderAccessoriesDeletedState({required this.result});
}

class QuickOrderPdfLoadingState extends QuickOrderState {}

class QuickOrderPdfSuccessState extends QuickOrderState {
  final String pdfPath;
  QuickOrderPdfSuccessState({required this.pdfPath});
  @override
  List<Object?> get props => [pdfPath];
}

class QuickOrderPdfErrorState extends QuickOrderState {
  final String message;
  QuickOrderPdfErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

class QuickOrderQrGeneratedState extends QuickOrderState {
  final MasterTailorQrCodeResponseModel mTQrCodeResponseModel;
  QuickOrderQrGeneratedState({
    required this.mTQrCodeResponseModel,
  });
}
