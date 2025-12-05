import 'package:equatable/equatable.dart';

class FindFabricEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FindFabricHomeEvent extends FindFabricEvent {
  final String? filterQuery;
  FindFabricHomeEvent({this.filterQuery});

  FindFabricHomeEvent copyWith(
    String? filterQuery,
  ) =>
      FindFabricHomeEvent(filterQuery: filterQuery ?? this.filterQuery);

  @override
  List<Object> get props => [];

  @override
  bool? get stringify => true;
}

class FindFabricStoreDetailsevent extends FindFabricEvent {
  final String storeNumber;

  FindFabricStoreDetailsevent({
    required this.storeNumber,
  });
}

class FindFabricSeatchORFilterEvent extends FindFabricEvent {
  final String? dashNumber;
  final String? filterItem;
  final int page;

  FindFabricSeatchORFilterEvent({required this.dashNumber, required this.filterItem, required this.page});
}
