import 'package:equatable/equatable.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/stylist/model/old/stylist_appointments_orders.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/model/stylist_fabric_combo.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_model.dart';
import 'package:lovoj/stylist/model/stylist_product_search_model.dart';
import 'package:lovoj/stylist/model/stylist_store_search_model.dart';

class StylistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StylistLoadingState extends StylistState {}

class StylistStartingJourneygState extends StylistState {}

class StylistverifyingState extends StylistState {}

class StylistMeasurementLoadingState extends StylistState {}

class StylistProductSearchingState extends StylistState {}

class StylistProductDeletingState extends StylistState {}

class StylistFabricSearchingState extends StylistState {}

class StylistProductAddingState extends StylistState {}

class StylistProductStoreSearchingState extends StylistState {}

class StylistProductMeasurementLoadingState extends StylistState {}

class StylistProductMeasurementAddingState extends StylistState {}

class StylistProductInstructionAddingState extends StylistState {}

class StylistOrderVoiceNodeUploading extends StylistState {}

class StylistBillSavingState extends StylistState {}

class StylistOrderComplettingState extends StylistState {}

class StylistFabricCombogettingState extends StylistState {}

class StylistAlterationSavingState extends StylistState {}
class StylistAlterationSavedState extends StylistState {}

class StylistAppointmentsOrdersState extends StylistState {
  final StylistAppointmentsOrders sAOrders;
  StylistAppointmentsOrdersState({required this.sAOrders});
}

class StylistAppointmentListState extends StylistState {
  final StylistAssignedAppointments? appointmtents;
  StylistAppointmentListState({
    required this.appointmtents,
  });
}

class StylistAppointemntJourneyStartedState extends StylistState {}

class StylistAppointemntJourneyEndedState extends StylistState {}

class StylistMeasurementOrderDetailsState extends StylistState {
  final StylistMeasurementOrderDetails cartData;
  StylistMeasurementOrderDetailsState({required this.cartData});
}

class StylistProductSearchedState extends StylistState {
  final StylsitProductSearchModel searchResult;
  StylistProductSearchedState({required this.searchResult});
}

class StylistProductFabricSearchedState extends StylistState {
  final FabImage? fabric;
  StylistProductFabricSearchedState({required this.fabric});
}

class StylistProductMeasurementGetState extends StylistState {
  final StylistProductMeasurementModel measurements;
  StylistProductMeasurementGetState({required this.measurements});
}

class StylistOrderVoiceNodeUploadState extends StylistState {
  final String imageUrl;

  StylistOrderVoiceNodeUploadState({required this.imageUrl});

  StylistOrderVoiceNodeUploadState copyWith({
    String? imageUrl,
  }) {
    return StylistOrderVoiceNodeUploadState(
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class StylistProductStoreSearchedState extends StylistState {
  final StylistStoreSearchResponse result;
  StylistProductStoreSearchedState({required this.result});
}

class StylistGetFabricRollComboState extends StylistState {
  final StylistFabricCombo data;

  StylistGetFabricRollComboState({required this.data});
}

class StylistAlterationSpecialInstructionAddingState extends StylistState {}
class StylistAlterationSpecialInstructionSavedState extends StylistState {}

