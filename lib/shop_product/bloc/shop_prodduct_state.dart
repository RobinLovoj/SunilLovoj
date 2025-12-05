// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'shop_prodduct_bloc.dart';

class ShopProductState extends Equatable {
  ShopProductState();
  @override
  List<Object?> get props => [];
}

// Loadin Events
class ShopProductLoadingState extends ShopProductState {}

class ShopProductRoleLoadingState extends ShopProductState {}

// Trigger Events
class ShopProductdetailsState extends ShopProductState {
  final ShopProductModel? shopProductModel;

  ShopProductdetailsState({
    this.shopProductModel,
  });

  ShopProductdetailsState copyWith({
    ShopProductModel? shopProductModel,
  }) {
    return ShopProductdetailsState(
      shopProductModel: shopProductModel ?? this.shopProductModel,
    );
  }
}

class ShopProductGetRollComboState extends ShopProductState {
  final num finalLength;
  final ProductRoleModel? productRoleModel;
  ShopProductGetRollComboState(
      {required this.finalLength, required this.productRoleModel});
  ShopProductGetRollComboState copyWith({
    int? finalLength,
    ProductRoleModel? productRoleModel,
  }) {
    return ShopProductGetRollComboState(
      finalLength: finalLength ?? this.finalLength,
      productRoleModel: productRoleModel ?? this.productRoleModel,
    );
  }
}

class ShopProductDataNoInternetState extends ShopProductState {}
