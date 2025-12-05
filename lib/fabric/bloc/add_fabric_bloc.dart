// ignore_for_file: unnecessary_null_comparison

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/model/dash_number_model.dart';
import 'package:lovoj/fabric/model/fabric_gallery_detail_model.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/fabric/repo/add_fabric_repo.dart';
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

part 'add_fabric_event.dart';
part 'add_fabric_state.dart';

class AddFabricBloc extends Bloc<AddFabricEvent, GetFabricState> {
  final AddFabricRepo addFabricRepo;

  AddFabricBloc({required this.addFabricRepo}) : super(GetFabricState()) {
    on<GetFabricEvent>(_getFabric);
    on<FabricGallaryEvent>(_fabricGallary);
    on<FabricGallaryDetailsEvent>(_fabricGallaryDetail);
    on<GetFabricQREvent>(_getQrCode);
    on<GetFabricDetailsEvent>(_getDetails);
    on<FabricDeleteEvent>(_delete);
  }

  FutureOr<void> _getFabric(GetFabricEvent event, Emitter<GetFabricState> emit) async {
    emit(GetFabricLoading());
    final getFabric = await addFabricRepo.addFabricApi();
    getFabric?.whenOrNull(
      success: (data) {
        emit.isDone;
        emit(GetFabricDropDownState(dropdowns: data));
      },
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
        emit(GetFabricState());
      },
    );
  }

  Future<String> generateDashNumber(
    DashNumberEvent event,
  ) async {
    final getFabric = await addFabricRepo.checkDashNumberApi(
      dashNumber: event.dashNumber.toString(),
    );
    String _dashno = "";
    getFabric?.whenOrNull(
      failure: (error) {
        print(error);
        _dashno = "";
      },
      success: (data) {
        print(data);
        _dashno = event.dashNumber.toString();
      },
    );
    return _dashno;
  }

  Future<Map<String, dynamic>> addFabricRoll(AddFabricRequestModal addRequest, {String id = ''}) async {
    try {
      final result = await addFabricRepo.addFabricRoll(addRequest, id: id);

      var res;
      result.whenOrNull(
        success: (data) {
          res = {
            'success': data['success'],
            'message': data['message'] ?? 'Fabric added successfully',
            'qr': addRequest.isCopy ? data['fabric']['qrCodeURL'] : data['qrCodeURL']
          };
        },
        failure: (error) {
          res = {'success': false, 'message': NetworkExceptions.getErrorMessage(error)};
        },
      );

      return res;
    } catch (e) {
      debugPrint("Error $e");
      return {'success': false, 'message': "Something Went Wrong While adding Fabric. Please try again later."};
    }
  }

  FutureOr<void> _fabricGallary(FabricGallaryEvent event, Emitter<GetFabricState> emit) async {
    emit(GetFabricLoading());
    final result = await addFabricRepo.getFabricGallery(event.storeNumber!);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(GetFabricState());
      },
      success: (data) {
        emit.isDone;
        emit(FabricGallaryState(gallary: data));
      },
    );
  }

  FutureOr<void> _fabricGallaryDetail(FabricGallaryDetailsEvent event, Emitter<GetFabricState> emit) async {
    emit(GetFabricLoading());
    final result = await addFabricRepo.getFabricDetailGallery(event.fabDashNumber, event.storeNumber);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(GetFabricState());
      },
      success: (data) {
        emit.isDone;
        emit(FabricGallaryDetilState(fabricGallaryDetail: data));
      },
    );
  }

  FutureOr<void> _getQrCode(GetFabricQREvent event, Emitter<GetFabricState> emit) async {
    emit(GetFabricLoading());
    final result = await addFabricRepo.getQr(event.dashNumber);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        emit(GetFabricQrState(qr: ''));
      },
      success: (data) {
        emit.isDone;
        emit(GetFabricQrState(qr: data.fabric?.qrCodeUrl ?? ''));
      },
    );
  }

  FutureOr<void> _getDetails(GetFabricDetailsEvent event, Emitter<GetFabricState> emit) async {
    emit(GetFabricDetailsLoading());
    final result = await addFabricRepo.searchFabric(event.fabDashNumber, event.storenumber);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(GetFabricState());
      },
      success: (data) {
        emit.isDone;
        event.callBack(data!);
        emit(GetFabricState());
      },
    );
  }

  FutureOr<void> _delete(FabricDeleteEvent event, Emitter<GetFabricState> emit) async {
    final result = await addFabricRepo.deleteFabric(event.id);
    result.whenOrNull(
      failure: (error) {
        event.onDelete();
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        event.onDelete();
        ReusableSnackbar(message: data, isDefault: false).showSnackMessage();
      },
    );
  }
}
