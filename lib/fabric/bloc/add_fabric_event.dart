// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'add_fabric_bloc.dart';

class AddFabricEvent extends Equatable {
  const AddFabricEvent();

  @override
  List<Object> get props => [];

  AddFabricEvent copyWith() {
    return AddFabricEvent();
  }
}

class GetFabricEvent extends AddFabricEvent {
  const GetFabricEvent();

  @override
  List<Object> get props => [];

  GetFabricEvent copyWith() {
    return GetFabricEvent();
  }
}

class DashNumberEvent extends AddFabricEvent {
  const DashNumberEvent({
    this.dashNumber,
  });
  final String? dashNumber;

  @override
  List<Object> get props => [];

  DashNumberEvent copyWith({
    String? dashNumber,
  }) {
    return DashNumberEvent(
      dashNumber: dashNumber ?? this.dashNumber,
    );
  }
}

class AddFabricRollEvent extends AddFabricEvent {
  const AddFabricRollEvent({this.context, this.token, this.isForUpdate, this.fabName});
  final BuildContext? context;
  final String? token;
  final bool? isForUpdate;
  final String? fabName;

  @override
  List<Object> get props => [];

  AddFabricRollEvent copyWith({
    BuildContext? context,
    String? token,
    bool? isForUpdate,
    String? fabName,
  }) {
    return AddFabricRollEvent(
        context: context ?? this.context,
        token: token ?? this.token,
        isForUpdate: isForUpdate ?? this.isForUpdate,
        fabName: fabName ?? this.fabName);
  }
}

class FabricGallaryEvent extends AddFabricEvent {
  final String? storeNumber;
  final String? pageNumber;
  FabricGallaryEvent({required this.storeNumber, this.pageNumber});
}

class FabricGallaryDetailsEvent extends AddFabricEvent {
  final String fabDashNumber;
  final String storeNumber;

  FabricGallaryDetailsEvent({
    required this.fabDashNumber,
    required this.storeNumber,
  });

  FabricGallaryDetailsEvent copyWith({
    String? token,
    String? fabDashNumber,
    String? storeNumber,
    BuildContext? context,
  }) {
    return FabricGallaryDetailsEvent(
      fabDashNumber: fabDashNumber ?? this.fabDashNumber,
      storeNumber: storeNumber ?? this.storeNumber,
    );
  }
}

class GetFabricQREvent extends AddFabricEvent {
  final String dashNumber;
  final BuildContext? context;
  final String? token;

  GetFabricQREvent({
    required this.dashNumber,
    this.context,
    this.token,
  });

  GetFabricQREvent copyWith({
    String? dashNumber,
    BuildContext? context,
    String? token,
  }) {
    return GetFabricQREvent(
      dashNumber: dashNumber ?? this.dashNumber,
      context: context ?? this.context,
      token: token ?? this.token,
    );
  }
}

class GetFabricDetailsEvent extends AddFabricEvent {
  final String fabDashNumber;
  final String storenumber;
  final Function(FindFabricSearchProductModel data) callBack;

  GetFabricDetailsEvent({
    required this.fabDashNumber,
    required this.storenumber,
    required this.callBack,
  });

  GetFabricDetailsEvent copyWith({
    String? fabDashNumber,
    String? storenumber,
    Function(FindFabricSearchProductModel data)? callBack,
  }) {
    return GetFabricDetailsEvent(
      fabDashNumber: fabDashNumber ?? this.fabDashNumber,
      storenumber: storenumber ?? this.storenumber,
      callBack: callBack ?? this.callBack,
    );
  }
}

class FabricDeleteEvent extends AddFabricEvent {
  final String id;
  final VoidCallback onDelete;

  FabricDeleteEvent({
    required this.id,
    required this.onDelete,
  });

  FabricDeleteEvent copyWith({
    String? id,
    VoidCallback? onDelete,
  }) {
    return FabricDeleteEvent(
      id: id ?? this.id,
      onDelete: onDelete ?? this.onDelete,
    );
  }
}
