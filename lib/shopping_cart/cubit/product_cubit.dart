import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/shopping_cart/model/cart_product_model.dart';

part 'product_state.dart';
part 'product_cubit.freezed.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductState.initial());
  List<CartProduct>? _data = [];
  adddd({required CartProduct? cartProduct}) {
    _data?.add(cartProduct!);
    log(_data!.length.toString());
    emit(ProductState.add(cartProduct: _data));
  }

  remove({required int cartProduct}) {
    emit(ProductState.add(
        cartProduct: _data, apiStatusEnum: ApiStatusEnum.loading));

    _data?.removeAt(cartProduct);
    log(_data?.length.toString() ?? 'null');
    emit(ProductState.add(
        cartProduct: _data, apiStatusEnum: ApiStatusEnum.success));
  }
}
