// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';

class DashboardState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DashboardLoadingState extends DashboardState {}

class DashBoardGetDataState extends DashboardState {
  final double? totalSale;
  final double? totalExpenses;
  final int? totalOrders;
  final int? totalCusotmers;
  final MyOrderListModel? myOrders;

  DashBoardGetDataState({
    this.totalSale,
    this.totalExpenses,
    this.totalOrders,
    this.totalCusotmers,
    this.myOrders,
  });

  DashBoardGetDataState copyWith({
    double? totalSale,
    double? totalExpenses,
    int? totalOrders,
    int? totalCusotmers,
    MyOrderListModel? myOrders,
  }) {
    return DashBoardGetDataState(
      totalSale: totalSale ?? this.totalSale,
      totalExpenses: totalExpenses ?? this.totalExpenses,
      totalOrders: totalOrders ?? this.totalOrders,
      totalCusotmers: totalCusotmers ?? this.totalCusotmers,
      myOrders: myOrders ?? this.myOrders,
    );
  }
}
