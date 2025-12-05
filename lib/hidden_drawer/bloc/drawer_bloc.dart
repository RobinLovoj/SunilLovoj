import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_state.dart';

enum OrderStatusEnum { loading, sucess, error, idle, incomplete }

class QuikcOrderStatusEnum {
  final String? orderNumber;
  final String message;
  final OrderStatusEnum status;

  QuikcOrderStatusEnum({this.orderNumber, required this.message, required this.status});
}

class DrawerCubit extends Cubit<DrawerOpenState> {
  bool isOpenDrawer;
  bool isHome;
  int currentIndex;
  ValueNotifier<QuikcOrderStatusEnum> loadingOrder =
      ValueNotifier(QuikcOrderStatusEnum(message: '', status: OrderStatusEnum.idle));

  DrawerCubit({
    required this.isOpenDrawer,
    this.isHome = true,
    this.currentIndex = 0,
  }) : super(DrawerOpenState(isOpenDrawer: false));

  openDrawerCubit() {
    emit(
      DrawerOpenState(
        isOpenDrawer: true,
        xOffset: 230.w,
        yOffset: 150.h,
        scaleFactor: 0.6,
        scaleFactorInner: 0.7,
      ),
    );
  }

  openDrawerHomeCubit() {
    emit(
      DrawerOpenState(
        isOpenDrawer: false,
        xOffset: 0,
        yOffset: 0,
        isHomeOpen: true,
        scaleFactor: 1,
        scaleFactorInner: 1,
      ),
    );
  }

  closeDrawerCubit() {
    emit(DrawerCloseState(xOffset: 0, yOffset: 0, scaleFactor: 1, scaleFactorInner: 1, isOpenDrawer: false));
  }

  closeHomeDrawerCubit() {
    emit(
      DrawerCloseState(
        xOffset: 0,
        yOffset: 0,
        scaleFactor: 1,
        isHomeOpen: false,
        scaleFactorInner: 1,
        isOpenDrawer: false,
      ),
    );
  }

  loadingOrderCubit(QuikcOrderStatusEnum status) {
    loadingOrder.value = status;
    loadingOrder.notifyListeners();
  }

  changepageCubit(index) {
    currentIndex = index;
    emit(
      DrawerCloseState(
        xOffset: 0,
        yOffset: 0,
        scaleFactor: 1,
        isHomeOpen: false,
        scaleFactorInner: 1,
        isOpenDrawer: false,
      ),
    );
  }
}
