import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';
import 'package:lovoj/quick_order_setup/model/measurment/measurment_list.dart';
import 'package:lovoj/quick_order_setup/repo/quick_order_setup_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:go_router/go_router.dart';

class QuickOrderSetupBloc extends Bloc<QuickOrderSetupEvent, QuickOrderSetupState> {
  final QuickOrderSetupRepo? qkcRepo;
  QuickOrderSetupBloc({this.qkcRepo}) : super(QuickOrderSetupState()) {
    on<QuickOrderSetupStylesEvent>(_styles);
    on<QuickOrderSetupAllLibraryProductEvent>(_libraryProducts);
    on<QuickOrderSetupButtonListEvent>(_buttons);
    on<QuickOrderSetupButtonHoleListEvent>(_holes);
    on<QuickOrderSetupFontListEvent>(_fonts);
    on<QuickOrderSetupMeasurementListEvent>(_measurments);
    on<QuickOrderSetupColorListEvent>(_colors);
    on<QuickOrderSetupThreadColorListEvent>(_threadColors);
    on<QuickOrderSetupAddProductEvent>(_addProduct);
    on<QuickOrderSetupImageUploadEvent>(_upload);
    on<QuickOrderSetupGetProductEvent>(_getProduct);
    on<QuickOrderSetupAllOwnProductEvent>(_ownPorducts);
    on<QuickOrderSetupGetMeasurementEvent>(_getMeasurement);
    on<QuickOrderSetupDeleteProductEvent>(_deleteProduct);
    on<QuickOrderSetupAddMeasurementEvent>(_addMeasurements);
    on<QuickOrderSetupMeasurementImageEvent>(_measurementImage);
    on<QuickOrderSetupButtonImageEvent>(_buttonImage);
    on<QuickOrderSetupAddButtonEvent>(_addButton);
    on<QuickOrderSetupAddButtonHoleEvent>(_addButtonHole);
    on<QuickOrderSetupAddButtonThreadEvent>(_addButtonThread);
    on<EmbroideryThreadColorEvent>(_addEmbroideryThreadColor);
    on<EmbroideryFontEvent>(_addEmbroideryFontColor);
    on<QuickOrderSetupGetOwnButtonsEvent>(_ownButtons);
    on<QuickOrderSetupGetOwnButtonHolesEvent>(_ownButtonHoles);
    on<QuickOrderSetupGetOwnButtonThreadsEvent>(_ownButtonThreads);
    on<QuickOrderSetupGetOwnFontsEvent>(_ownFonts);
    on<QuickOrderSetupGetOwnEmbroideryThreadEvent>(_ownThreads);
  }

  FutureOr<void> _styles(QuickOrderSetupStylesEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.styles(event.gender, event.category);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupStylesState(styles: data!));
      },
    );
  }

  FutureOr<void> _buttons(QuickOrderSetupButtonListEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getAllButtons(event.category);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupButtonListState(list: data!));
      },
    );
  }

  FutureOr<void> _holes(QuickOrderSetupButtonHoleListEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getAllButtonHoles(event.category);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupButtonHoleListState(list: data!));
      },
    );
  }

  FutureOr<void> _fonts(QuickOrderSetupFontListEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getAllFonts();
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupFontListState(list: data!));
      },
    );
  }

  FutureOr<void> _measurments(QuickOrderSetupMeasurementListEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getAllMeasurments(event.category, event.gender);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupMeasurementState(list: QuickOrderSetupMeasurmentList()));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupMeasurementState(list: data));
      },
    );
  }

  FutureOr<void> _colors(QuickOrderSetupColorListEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getAllColors();

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupColorListState(data));
      },
    );
  }

  FutureOr<void> _threadColors(QuickOrderSetupThreadColorListEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getAllThreadColors();

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupThreadColorListState(data));
      },
    );
  }

  FutureOr<void> _addProduct(QuickOrderSetupAddProductEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addAdminProduct(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        if (data != null) {
          ReusableSnackbar(
            message: data.message!,
            isDefault: false,
          ).showSnackMessage();
        } else {
          debugPrint("${data?.toJson()}");
        }
        if (event.context != null && event.context!.canPop()) {
          event.context?.pop();
        }

        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _upload(QuickOrderSetupImageUploadEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupImageUploadingState());

    final result = await qkcRepo?.uploadImage(isProduct: event.isProduct, isSubProduct: event.isSubProduct, file: event.file, isFront: event.isFront ?? false);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;

        emit(QuickOrderSetupImageUploadedState(imageUrl: data['imageUrl'], isProductImage: data['isProduct'], isSubproduct: data['isSubProduct'], isFront: event.isFront));
      },
    );
  }

  FutureOr<void> _getProduct(QuickOrderSetupGetProductEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getProduct(
      storeId: event.storeId,
      gender: event.genderName,
      cat: event.categoryName,
      style: event.subCategoryName,
      ownFlag: event.own,
    );
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        if (event.showMessage) {
          debugPrint(NetworkExceptions.getErrorMessage(error));
          // ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
          //     .showSnackMessage();
        }
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetProductState(products: data));
      },
    );
  }

  FutureOr<void> _deleteProduct(QuickOrderSetupDeleteProductEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.deleteProduct(id: event.productId);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: "Product Deleted Successfully",
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _addMeasurements(QuickOrderSetupAddMeasurementEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addAdminMeasurements(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data!.message!,
          isDefault: false,
        ).showSnackMessage();
        event.context.pop();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _measurementImage(QuickOrderSetupMeasurementImageEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupImageUploadingState());
    final result = await qkcRepo?.uploadMeasurementImage(event.file);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupImageUploadedState(imageUrl: data, isProductImage: false, isSubproduct: false));
      },
    );
  }

  FutureOr<void> _buttonImage(QuickOrderSetupButtonImageEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupImageUploadingState());

    final result = await qkcRepo?.uploadButtonImage(isButton: event.isButton, isButtonHole: event.isButtonHole, file: event.file);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupImageUploadedState(imageUrl: data['imageUrl'], isProductImage: data['isButton'], isSubproduct: data['isButtonHole']));
      },
    );
  }

  FutureOr<void> _getMeasurement(QuickOrderSetupGetMeasurementEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.getMeasurements(
      storeId: event.storeId,
      gender: event.genderName,
      cat: event.categoryName,
      ownFlag: event.own,
    );
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        if (event.showMessage) {
          ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        }
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetMeasurementState(measurement: data!));
      },
    );
  }

  FutureOr<void> _addButton(QuickOrderSetupAddButtonEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addAdminButton(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data!.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _addButtonHole(QuickOrderSetupAddButtonHoleEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addAdminButtonHole(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data!.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _addButtonThread(QuickOrderSetupAddButtonThreadEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addAdminButtonThread(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data!.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _addEmbroideryThreadColor(EmbroideryThreadColorEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addEmbroideryThreadColor(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data!.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _addEmbroideryFontColor(EmbroideryFontEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupLoadingState());
    final result = await qkcRepo?.addEmbroideryFont(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data!.message!,
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
    );
  }

  FutureOr<void> _ownButtons(QuickOrderSetupGetOwnButtonsEvent event, Emitter<QuickOrderSetupState> emit) async {
    final result = await qkcRepo?.getButtons(event.storeId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupGetOwnButtonsState(buttons: QuickOrderSetupOwnButtons()));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetOwnButtonsState(buttons: data!));
      },
    );
  }

  FutureOr<void> _ownButtonHoles(QuickOrderSetupGetOwnButtonHolesEvent event, Emitter<QuickOrderSetupState> emit) async {
    final result = await qkcRepo?.getButtonHoles(event.storeId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupGetOwnButtonHolesState(holes: QuickOrderSetupOwnButtonHoles()));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetOwnButtonHolesState(holes: data!));
      },
    );
  }

  FutureOr<void> _ownButtonThreads(QuickOrderSetupGetOwnButtonThreadsEvent event, Emitter<QuickOrderSetupState> emit) async {
    final result = await qkcRepo?.getButtonThreads(event.storeId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupGetOwnButtonThreadsState(threads: QuickOrderSetupOwnButtonThread()));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetOwnButtonThreadsState(threads: data!));
      },
    );
  }

  FutureOr<void> _ownFonts(QuickOrderSetupGetOwnFontsEvent event, Emitter<QuickOrderSetupState> emit) async {
    final result = await qkcRepo?.getFonts(event.storeId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetOwnFontsState(fonts: data!));
      },
    );
  }

  FutureOr<void> _ownThreads(QuickOrderSetupGetOwnEmbroideryThreadEvent event, Emitter<QuickOrderSetupState> emit) async {
    final result = await qkcRepo?.getFontThreadColors(event.storeId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupGetOwnEmbroideryState(threads: EmbroideryThreadOwn()));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetOwnEmbroideryState(threads: data!));
      },
    );
  }

  FutureOr<void> _libraryProducts(QuickOrderSetupAllLibraryProductEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());
    final result = await qkcRepo?.libraryproducts();

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupLibraryProductState(library: data!));
      },
    );
  }

  FutureOr<void> _ownPorducts(QuickOrderSetupAllOwnProductEvent event, Emitter<QuickOrderSetupState> emit) async {
    emit(QuickOrderSetupProductLoadingState());

    final result = await qkcRepo?.getAllOwnProduct(event.storeId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QuickOrderSetupState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSetupGetProductState(products: data));
      },
    );
  }
}
