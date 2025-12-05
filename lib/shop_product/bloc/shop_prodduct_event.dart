// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ShopProductEvent extends Equatable {
  const ShopProductEvent();
  @override
  List<Object?> get props => [];
}

class ShopProductDetailsEvent extends ShopProductEvent {
  final String id;

  ShopProductDetailsEvent({required this.id});

  ShopProductDetailsEvent copyWith({
    String? id,
  }) {
    return ShopProductDetailsEvent(
      id: id ?? this.id,
    );
  }
}

class ShopProductGetRollComboEvent extends ShopProductEvent {
  final String id;
  final num target;

  ShopProductGetRollComboEvent({required this.id, required this.target});

  ShopProductGetRollComboEvent copyWith({
    String? id,
    num? target,
  }) {
    return ShopProductGetRollComboEvent(
      id: id ?? this.id,
      target: target ?? this.target,
    );
  }
}
