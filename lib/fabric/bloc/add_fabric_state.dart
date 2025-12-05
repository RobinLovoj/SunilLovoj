// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'add_fabric_bloc.dart';

class GetFabricState extends Equatable {
  const GetFabricState();

  @override
  List<Object> get props => [];

  GetFabricState copyWith() {
    return GetFabricState();
  }
}

class GetFabricLoading extends GetFabricState {}

class GetFabricDetailsLoading extends GetFabricState {}

class GetFabricDropDownState extends GetFabricState {
  final GetFabricModel dropdowns;

  GetFabricDropDownState({required this.dropdowns});

  GetFabricDropDownState copyWith({
    GetFabricModel? dropdowns,
  }) {
    return GetFabricDropDownState(
      dropdowns: dropdowns ?? this.dropdowns,
    );
  }
}

class DashNumberState extends GetFabricState {
  const DashNumberState({this.apiStatusEnum, this.checkFabDashNumberModel});

  final CheckFabDashNumberModel? checkFabDashNumberModel;
  final ApiStatusEnum? apiStatusEnum;
  @override
  List<Object> get props => [];

  DashNumberState copyWith({
    CheckFabDashNumberModel? checkFabDashNumberModel,
    ApiStatusEnum? apiStatusEnum,
  }) {
    return DashNumberState(
      checkFabDashNumberModel: checkFabDashNumberModel ?? this.checkFabDashNumberModel,
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
    );
  }
}

class FabricGallaryState extends GetFabricState {
  final FabricGalleryResponseModel gallary;

  FabricGallaryState({
    required this.gallary,
  });
}

class FabricGallaryDetilState extends GetFabricState {
  final FabricGalleryDetailResponseModel? fabricGallaryDetail;

  FabricGallaryDetilState({required this.fabricGallaryDetail});
}

class GetFabricQrState extends GetFabricState {
  final String qr;

  GetFabricQrState({required this.qr});
}


