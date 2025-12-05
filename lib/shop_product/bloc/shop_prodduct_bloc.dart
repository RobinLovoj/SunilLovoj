import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/shop_product/bloc/shop_prodduct_event.dart';
import 'package:lovoj/shop_product/model/product_role_model.dart';
import 'package:lovoj/shop_product/model/shop_product_model.dart';
import 'package:lovoj/shop_product/repo/shop_product_repo.dart';

part 'shop_prodduct_state.dart';

class ShopProductBloc extends Bloc<ShopProductEvent, ShopProductState> {
  final ShopProductRepo productRepo;
  ShopProductBloc({
    required this.productRepo,
  }) : super(ShopProductState()) {
    on<ShopProductDetailsEvent>(_storeDetails);
    on<ShopProductGetRollComboEvent>(_getCombo);
  }

  FutureOr<void> _storeDetails(ShopProductDetailsEvent event, Emitter<ShopProductState> emit) async {
    emit(ShopProductLoadingState());
    final shopDetails = await productRepo.shopProduct(
      id: event.id,
    );
    shopDetails?.whenOrNull(
        noInterNet: () => emit(ShopProductDataNoInternetState()),
        failure: (error) {
          emit.isDone;
          ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
          emit(ShopProductState());
        },
        success: (data) {
          emit.isDone;
          emit(ShopProductdetailsState(
            shopProductModel: data,
          ));
        });
  }

  FutureOr<void> _getCombo(ShopProductGetRollComboEvent event, Emitter<ShopProductState> emit) async {
    emit(ShopProductRoleLoadingState());
    final result = await productRepo.roles(targetNumber: event.target, id: event.id);
    result?.whenOrNull(
      noInterNet: () => emit(ShopProductDataNoInternetState()),
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(ShopProductState());
      },
      success: (data) {
        emit.isDone;
        emit(ShopProductGetRollComboState(
          finalLength: event.target,
          productRoleModel: data,
        ));
      },
    );
  }
}
