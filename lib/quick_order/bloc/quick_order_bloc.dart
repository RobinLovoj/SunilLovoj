import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/customer/search_user_model.dart';
import 'package:lovoj/quick_order/model/order_search_response.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/quick_product/default_style_model.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_instruction_response.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/quick_order/repo/quick_order_repo.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order_setup/model/button/get_orwn_button_holes.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button.dart';
import 'package:lovoj/quick_order_setup/model/button/get_own_button_threads.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_embroidery_font.dart';
import 'package:lovoj/quick_order_setup/model/emroidery/own_emroidery_thread.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class QuickOrderBloc extends Bloc<QuickOrderEvent, QuickOrderState> {
  final QuickOrderRepo qkCustomerRepo;

  QuickOrderBloc({required this.qkCustomerRepo}) : super(QuickOrderState()) {
    on<QuickOrderCustomerEvent>(_quickOrderCreateCustomer);
    on<QuickOrderSearchUserEvent>(_searchUser);
    on<QuickOrderProductFabricSearchEvent>(_searchFabric);
    on<QuickOrderGetAllProductEvent>(_allProducts);
    on<QuickOrderProductSearchEvent>(_searchPeoducts);
    on<QuickOrderDefaultStyleEvent>(_defaultStyles);
    on<QuickOrderSubProductSearchEvent>(_subSearch);
    on<QuickOrderCheckOrderNumberEvent>(_checkOrderNumber);
    on<QuickOrderGetMeasurmentEvent>(_getMeasuments);
    on<QuickOrderCustomerAddProductEvent>(_addProductCustomer);
    on<CustomMeasurementAdditemEvent>(_addCustomMeasurement);
    on<QuickOrderUploadImageEvent>(_upload);
    on<QuickOrderGetCustomerProductEvent>(_cutomerProducts);
    on<QuickOrderCustomerAllMeasurementEvent>(_customerMeasurments);
    on<QuickOrderUploadNotesEvent>(_uploadInstruction);
    on<QuickOrderAddSpecialNotesEvent>(_saveInstruction);
    on<QuickOrderContrastGetEvent>(_getContrasts);
    on<QuickOrderUploadContrastImageEvent>(_contrastImageUpload);
    on<QuickOrderContrastSaveEvent>(_contrastSave);
    on<QuickOrderReadymadeSearchEvent>(_searchreadyMde);
    on<QuickOrderAccessoriesSearchEvent>(_searchaccessories);
    on<CustomerMeasurementCustomEvent>(_addCustomerMeasurementCustom);
    on<GetAllMeasurementsEvent>(_getAllMeasurements);
    on<QuickOrderStatusMarkEvent>(_markStatus);
    on<QuickOrderSearchOrderEvent>(_searchOrder);
    on<QuickOrderDiscardEvent>(_disCard);
    on<QuickOrderSaveReadyMadeProductEvent>(_readyMadeProduct);
    on<QuickOrdersaveReadyMadeAccessoriesEvent>(_readyMadeAccessories);
    on<QuickOrderLoadReadyMadeEvent>(_loadReadymade);
    on<QuickOrderLoadAccessoriesEvent>(_loadAccessory);
    on<QuickOrderSaveBillEvent>(_saveBill);
    on<QuickOrderCusotmerDeleteProductEvent>(_deleteCustomerProduct);
    on<AlterationProductEvent>(_onAlterationProductEvent);
    on<QuickOrderDeleteReadyMadeProductEvent>(_deleteReadyMadeProduct);
    on<QuickOrderDeleteReadyMadeAccessoriesEvent>(_deleteReadyMadeAccessories);
    on<QuickOrderDeleteAlteration>(_deleteAlterationProduct);
    on<QuickOrderFetchPdfEvent>(_fetchQuickOrderPdf);
    on<QuickOrderProductQrEvent>(_createProductQr);
  }

  Future<void> _quickOrderCreateCustomer(QuickOrderCustomerEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.createQuickOrderCustomer(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) async {
        emit.isDone;
        emit(QuickOrderState());
        ReusableSnackbar(message: data!.message.toString(), isDefault: false).showSnackMessage();

        QuickOrderFormState().addCustomer(
          OrderCustomer(
            address: data.customer!.address,
            alternateNumber: data.customer!.alternatePhoneNumber,
            country: data.customer!.country,
            dateOfbirth: data.customer!.dateOfBirth != null && data.customer!.dateOfBirth.toString().isNotEmpty
                ? data.customer!.dateOfBirth
                : "",
            email: data.customer!.email,
            gender: data.customer!.gender,
            id: data.customer!.id,
            measurementImage1: data.customer!.customerSide,
            measurementImage2: data.customer!.customerBack,
            profileImage: data.customer!.customerFront,
            mobileNumber: data.customer!.phoneNumber,
            name: data.customer!.customerName,
          ),
        );

        event.callback();
        if (event.context.canPop() && event.goBack) {
          GoRouter.maybeOf(event.context)?.pop();
        }
      },
    );
  }

  FutureOr<void> _searchUser(QuickOrderSearchUserEvent event, Emitter<QuickOrderState> emit) async {
    final result = await qkCustomerRepo.search(event.query);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;

        emit(QuickOrderSearchUserState(
            user: QucikOrderSearchUserModel(success: false, message: NetworkExceptions.getErrorMessage(error))));
        emit.isDone;
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSearchUserState(user: data!));
        emit.isDone;
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _searchFabric(QuickOrderProductFabricSearchEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderImageUploadingState());
    final result = await qkCustomerRepo.searchFabric(event.fabDashNumber, event.storeNumber, event.category ?? '');
    result?.whenOrNull(
      failure: (error) {},
      success: (data) {
        if (data!.fabrics!.isEmpty) {
          ReusableSnackbar(
            message: "No Fabric Available with this Dash Number",
            isDefault: false,
            isError: true,
          ).showSnackMessage();
        }

        emit(QuickOrderProductFabricSearchState(qOSearchFabric: data));
      },
    );
  }

  FutureOr<void> _allProducts(QuickOrderGetAllProductEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.allProducts(event.storeId ?? '');
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error)).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderAllProductState(products: data!));
      },
    );
  }

  FutureOr<void> _defaultStyles(QuickOrderDefaultStyleEvent event, Emitter<QuickOrderState> emit) async {
    final result = await qkCustomerRepo.defaultTextStyleTransition(event.id);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        emit(QuickOrderDefaultStyleState(
            styles: DefaultStyleList(message: NetworkExceptions.getErrorMessage(error), data: null)));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderDefaultStyleState(styles: data!));
      },
    );
  }

  FutureOr<void> _searchPeoducts(QuickOrderProductSearchEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.searchProducts(query: event.query!, storeId: event.storeid!);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error)).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderProductSearchState(products: data!));
      },
    );
  }

  FutureOr<void> _subSearch(QuickOrderSubProductSearchEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.searchSubProducts(
        storeId: event.storeId ?? '',
        query: event.query ?? '',
        category: event.category ?? '',
        gender: event.gender ?? '');

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error)).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderSubProductSearchState(subProducts: data!));
      },
    );
  }

  FutureOr<void> _checkOrderNumber(QuickOrderCheckOrderNumberEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.checkOrderNumber(event.orderId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;

        emit(QuickOrderCheckOrderNumberState(isAvailable: true));
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderCheckOrderNumberState(isAvailable: data));
      },
    );
  }

  FutureOr<void> _getMeasuments(QuickOrderGetMeasurmentEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.getMeasurementList(
        cat: event.category, gender: event.gender, ownFlag: event.own, storeId: event.storeId);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error)).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderGetMeasumentState(itemList: data!));
      },
    );
  }

  FutureOr<void> _addProductCustomer(QuickOrderCustomerAddProductEvent event, Emitter<QuickOrderState> emit) async {
    debugPrint("Product Add Web Service");

    emit(QuickOrderProductSavingState(isSaving: true));
    final result = await qkCustomerRepo.addProductsCustomer(event);

    result?.whenOrNull(
      failure: (error) {
        emit(QuickOrderState());
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderProductSavingState(isSaving: false));
      },
      success: (data) {
        emit(QuickOrderState());
        ReusableSnackbar(message: data.message!, isDefault: false).showSnackMessage();

        // Save Order Document once when first product is saved
        if (data.orderStatus != null && data.orderStatus!.id != null) {
          QuickOrderFormState().order.value.id = data.orderStatus?.id;
          QuickOrderFormState().order.value.orderNumber = data.orderStatus?.orderNumber;

          QuickOrderFormState().order.value.productID = data.orderStatus?.productId;
        }
        // Save Product Data;
        if (data.updatedCustomerProduct!.product != null && data.updatedCustomerProduct!.product!.isNotEmpty) {
          for (var item in data.updatedCustomerProduct!.product!) {
            debugPrint("${QuickOrderFormState().order.value.orderProduct?.indexWhere((e) {
              debugPrint("${e.id} $item.id");
              return e.id == item.id;
            })}");
            int _existing = QuickOrderFormState().order.value.orderProduct?.indexWhere((e) => e.id == item.id) ?? -1;
            if (_existing == -1) {
              QuickOrderFormState().order.value.orderProduct = [
                ...(QuickOrderFormState().order.value.orderProduct ?? []),
                OrderProduct(
                  productName: item.name,
                  category: item.name,
                  id: item.id,
                  fabDashNUmber: item.fabDashNumber ?? '',
                  fabricImage: item.customerOwnFabricImage == null ? item.fabricImage : '',
                  fabricMaterial: item.fabricMaterial,
                  fabricName: item.fabricName,
                  isSelf: item.customerOwnFabricImage == null,
                  customerfabricName: item.fabricImage == null ? item.fabricName : '',
                  customerfabricMaterial: item.fabricImage == null ? item.fabricMaterial : '',
                  customerfabricQuantiy: item.fabricImage == null ? item.fabricQuantity.toString() : '',
                  customerOwnFabricImage: item.customerOwnFabricImage ?? '',
                  quanityType: item.quantityType,
                  gender: item.gender,
                  fabricQuantiy: item.fabricQuantity.toString(),
                  orderProductStyles: item.categories
                          ?.map((_s) => OrderProductStyle(
                                styleCategory: _s.name,
                                styleImage: _s.styles![0].styleImage,
                                styleName: _s.styles![0].styleName,
                              ))
                          .toList() ??
                      [],
                ),
              ];
            }
          }

          QuickOrderFormState().order.notifyListeners();
        }
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        emit(QuickOrderState());
      },
    );
  }

  //

  FutureOr<void> _addCustomMeasurement(CustomMeasurementAdditemEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderSubLoadingState());
    final result = await qkCustomerRepo.addCustomMeasurement(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(message: data.message!, isDefault: false).showSnackMessage();
        if (data.savedCustomerMesurment != null &&
            data.savedCustomerMesurment!.products != null &&
            data.savedCustomerMesurment!.products!.isNotEmpty) {
          for (var items in data.savedCustomerMesurment!.products!) {
            if (event.type == 'product') {
              var _pIndex = QuickOrderFormState().order.value.orderProduct!.indexWhere((e) => e.id == items.productId);
              if (_pIndex != -1) {
                QuickOrderFormState().order.value.orderProduct![_pIndex].orderProductMeasuremnet =
                    OrderProductMeasuremnet(
                  voiceNote: items.measurmentVoiceRecording ?? null,
                  readymade: items.measurmentSizePreference ?? null,
                  custom: items.mesurments!
                      .map(
                        (e) => Custom(
                          alt1: e.alt1,
                          alt2: e.alt2,
                          size: e.size,
                          mesaurementImage: e.mesurmentImage ?? e.customerOwnMeasurmentImage,
                          mesaurementName: e.mesurmentName,
                        ),
                      )
                      .toList(),
                );

                QuickOrderFormState().order.notifyListeners();
              }
            } else {
              debugPrint("Saving Alteration Measurement");
              var _pIndex =
                  QuickOrderFormState().order.value.orderAlteration!.indexWhere((e) => e.id == items.productId);
              if (_pIndex != -1) {
                QuickOrderFormState().order.value.orderAlteration![_pIndex].alterProductMeasuremnet =
                    OrderProductMeasuremnet(
                  voiceNote: items.measurmentVoiceRecording ?? null,
                  readymade: items.measurmentSizePreference ?? null,
                  custom: items.mesurments!
                      .map(
                        (e) => Custom(
                          alt1: e.alt1,
                          alt2: e.alt2,
                          size: e.size,
                          mesaurementImage: e.mesurmentImage ?? e.customerOwnMeasurmentImage,
                          mesaurementName: e.mesurmentName,
                        ),
                      )
                      .toList(),
                );

                QuickOrderFormState().order.notifyListeners();
              }
            }
          }
        } else if (data.data != null &&
            data.data!.productsMeasurementUpdatedCount != null &&
            data.data!.productsMeasurementUpdatedCount == 1) {
          if (event.type == 'product') {
            var _pIndex = QuickOrderFormState()
                .order
                .value
                .orderProduct!
                .indexWhere((e) => e.id == event.customMeasurementAdd.products![0].productId);
            if (_pIndex != -1) {
              debugPrint("Updated Meaurement Preference");
              QuickOrderFormState().order.value.orderProduct![_pIndex].orderProductMeasuremnet =
                  OrderProductMeasuremnet(
                voiceNote: event.customMeasurementAdd.products![_pIndex].measurmentVoiceRecording ?? null,
                readymade: event.customMeasurementAdd.products![_pIndex].measurmentSizePreference ?? null,
                custom: event.customMeasurementAdd.products![_pIndex].mesurments!
                    .map(
                      (e) => Custom(
                        alt1: e.alt1,
                        alt2: e.alt2,
                        size: e.size,
                        mesaurementImage: e.mesurmentImage ?? e.customerOwnMeasurmentImage,
                        mesaurementName: e.mesurmentName,
                      ),
                    )
                    .toList(),
              );
              QuickOrderFormState().order.notifyListeners();
            } else {
              var _pIndex = QuickOrderFormState()
                  .order
                  .value
                  .orderAlteration!
                  .indexWhere((e) => e.id == event.customMeasurementAdd.products![0].productId);
              if (_pIndex != -1) {
                debugPrint("Updated Meaurement Preference");
                QuickOrderFormState().order.value.orderAlteration![_pIndex].alterProductMeasuremnet =
                    OrderProductMeasuremnet(
                  voiceNote: event.customMeasurementAdd.products![_pIndex].measurmentVoiceRecording ?? null,
                  readymade: event.customMeasurementAdd.products![_pIndex].measurmentSizePreference ?? null,
                  custom: event.customMeasurementAdd.products![_pIndex].mesurments!
                      .map(
                        (e) => Custom(
                          alt1: e.alt1,
                          alt2: e.alt2,
                          size: e.size,
                          mesaurementImage: e.mesurmentImage ?? e.customerOwnMeasurmentImage,
                          mesaurementName: e.mesurmentName,
                        ),
                      )
                      .toList(),
                );
                QuickOrderFormState().order.notifyListeners();
              }
            }
          }
        }
        // Back to Top
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }

        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _upload(QuickOrderUploadImageEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderImageUploadingState());
    final result = await qkCustomerRepo.uploadtImage(file: event.file, isProduct: event.isProduct);

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderUploadedImageState(imageUrl: data));
      },
    );
  }

  FutureOr<void> _cutomerProducts(QuickOrderGetCustomerProductEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderProductLoadingState());

    final result = await qkCustomerRepo.getAllProduct(event.customerId, event.orderId);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(
          QuickOrderGetCustomerProductState(products: data),
        );
      },
    );
  }

  FutureOr<void> _customerMeasurments(
      QuickOrderCustomerAllMeasurementEvent event, Emitter<QuickOrderState> emit) async {
    final result = await qkCustomerRepo.customermeasurments(category: event.category, cutomerId: event.customerId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(
          QuickOrderCustomerAllMeasurementSate(measurements: data),
        );
      },
    );
  }

  FutureOr<void> _uploadInstruction(QuickOrderUploadNotesEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderVoiceNodeUploading());

    final result = await qkCustomerRepo.uploadtNote(isNote: event.isNotes, isVoice: event.isVoice, file: event.file);

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;

        emit(QuickOrderVoiceNodeUploadState(imageUrl: data));
      },
    );
  }

  FutureOr<void> _saveInstruction(QuickOrderAddSpecialNotesEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());

    final result = await qkCustomerRepo.addInstruction(event.instructions, type: event.type);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderInstructionSavingState(isSaving: false));
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(message: "Instructions added Successfully", isDefault: false).showSnackMessage();
        debugPrint("Special Instruction Product ${data.products} ${event.type}");
        if (data.products != null && data.products!.length > 0) {
          UpdatedProduct el = data.products!.firstOrNull ?? UpdatedProduct();
          // for (var el in data.existingCustomerInstruction!.products!) {
          if (event.type == 'product') {
            var _pIndex = QuickOrderFormState().order.value.orderProduct!.indexWhere((e) => e.id == el.productId);

            if (_pIndex != -1) {
              QuickOrderFormState().order.value.orderProduct![_pIndex].ordereProductSpeacialInstruction =
                  el.specialInstructions != null && el.specialInstructions!.isNotEmpty
                      ? el.specialInstructions!
                          .map((e) => OrdereProductSpeacialInstruction(
                                drawings: e.instructionNotes as List<String>,
                                notes: e.instructionHandNotes as List<String>,
                                pictures: e.instructionPhoto as List<String>,
                                voiceNotes: e.instructionVoice as List<String>,
                              ))
                          .toList()
                      : [];

              QuickOrderFormState().order.notifyListeners();
            }
          } else {
            var _pIndex = QuickOrderFormState().order.value.orderAlteration!.indexWhere((e) => e.id == el.productId);

            if (_pIndex != -1) {
              QuickOrderFormState().order.value.orderAlteration![_pIndex].alterProductSpeacialInstruction =
                  el.specialInstructions != null && el.specialInstructions!.isNotEmpty
                      ? el.specialInstructions!
                          .map((e) => OrdereProductSpeacialInstruction(
                                drawings: e.instructionNotes as List<String>,
                                notes: e.instructionHandNotes as List<String>,
                                pictures: e.instructionPhoto as List<String>,
                                voiceNotes: e.instructionVoice as List<String>,
                              ))
                          .toList()
                      : [];

              QuickOrderFormState().order.notifyListeners();
            }
          }
          // }
        }
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        // event.context.pop();

        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _getContrasts(QuickOrderContrastGetEvent event, Emitter<QuickOrderState> emit) async {
    QuickOrderSetupOwnButtonThread colors = QuickOrderSetupOwnButtonThread();
    EmbroideryThreadOwn threadColors = EmbroideryThreadOwn();
    QuickOrderSetupOwnButtons buttonList = QuickOrderSetupOwnButtons();
    QuickOrderSetupOwnButtonHoles buttonHoleList = QuickOrderSetupOwnButtonHoles();
    EmbroideryOwnFont fontList = EmbroideryOwnFont();
    emit(QuickOrderLoadingState());
    final rColors = await qkCustomerRepo.getAllColors(event.storeId);
    final rThreads = await qkCustomerRepo.getAllThreadColors(event.storeId);
    final rButtons = await qkCustomerRepo.getAllButtons(event.storeId);
    final rButtonHoles = await qkCustomerRepo.getAllButtonHoles(event.storeId);
    final rFonts = await qkCustomerRepo.getAllFonts(event.storeId);
    await rColors?.whenOrNull(
      success: (data) => colors = data,
    );
    await rThreads?.whenOrNull(success: (data) => threadColors = data);
    rButtons?.whenOrNull(
      success: (data) => buttonList = data!,
    );
    await rButtonHoles?.whenOrNull(
      success: (data) => buttonHoleList = data!,
    );
    await rFonts?.whenOrNull(
      success: (data) => fontList = data!,
    );

    emit(
      QuickOrderContrastState(
        colors: colors,
        threadColors: threadColors,
        buttonList: buttonList,
        buttonHoleList: buttonHoleList,
        fontList: fontList,
      ),
    );
  }

  FutureOr<void> _contrastImageUpload(QuickOrderUploadContrastImageEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderImageUploadingState());
    final result = await qkCustomerRepo.uploadContrastImage(file: event.file);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderUploadContrastImageState(imageUrl: data));
      },
    );
  }

  FutureOr<void> _contrastSave(QuickOrderContrastSaveEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.contrastSave(event.contrast);

    result?.whenOrNull(
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: 'Product Contrast Added Successfully',
          isDefault: false,
        ).showSnackMessage();
        if (data.existingCustomerContrast != null &&
            data.existingCustomerContrast!.products != null &&
            data.existingCustomerContrast!.products!.isNotEmpty) {
          for (var items in data.existingCustomerContrast!.products!) {
            var _pIndex =
                QuickOrderFormState().order.value.orderProduct!.indexWhere((element) => element.id == items.productId);
            if (_pIndex != -1) {
              QuickOrderFormState().order.value.orderProduct![_pIndex].orderProductContrast = OrderProductContrast(
                styleContrast: items.categories
                    ?.map(
                      (e) => StyleContrast(
                        fabricImage: e.styles![0].styleFabricImage,
                        stylePostion: e.styles![0].stylePosition ?? "Default",
                        styleCategory: e.styles![0].styleName,
                        styleName: e.styles![0].styleName,
                        styleImage: e.styles![0].styleImage,
                      ),
                    )
                    .toList(),
              );

              QuickOrderFormState().order.value.orderProduct![_pIndex].buttons = Buttons(
                buttonsDefault: items.defaultButton,
                buttonHole: items.buttonHoles,
                buttonthread: items.buttonThreads,
                button: items.customButton,
                buttonType: items.allContrast == true
                    ? 'All'
                    : items.onlyCuffsContrast == true
                        ? 'Only Cuff'
                        : 'Default',
              );
              QuickOrderFormState().order.value.orderProduct![_pIndex].embroidery = Embroidery(
                font: items.embroideryFonts,
                postion: items.embroideryThreadPosition,
                text: items.embroideryText,
                threadColor: items.embroideryThreadColor,
              );

              QuickOrderFormState().order.notifyListeners();
            }
          }
        }
        emit(QuickOrderState());
      },
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _searchreadyMde(QuickOrderReadymadeSearchEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderProductLoadingState());
    final result = await qkCustomerRepo.searchReadyMade(event.storeId, query: event.query);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderReadyMadeSearchState(searchList: data));
      },
    );
  }

  FutureOr<void> _searchaccessories(QuickOrderAccessoriesSearchEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderProductLoadingState());
    final result = await qkCustomerRepo.searchAccessories(event.storeId, query: event.query);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderAccessoriesSearchState(searchList: data));
      },
    );
  }

  FutureOr<void> _addCustomerMeasurementCustom(
      CustomerMeasurementCustomEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.addCustomerMeasurementCustom(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        ReusableSnackbar(
          message: data,
          isDefault: false,
        ).showSnackMessage();
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _markStatus(QuickOrderStatusMarkEvent event, Emitter<QuickOrderState> emit) async {
    BlocProvider.of<DrawerCubit>(event.context)
        .loadingOrderCubit(QuikcOrderStatusEnum(status: OrderStatusEnum.loading, message: ''));
    emit(QuickOrderStatusMarkingState(isComplete: event.status));
    final result = await qkCustomerRepo.orderStatusMark(customerId: event.customerId, status: event.status);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        BlocProvider.of<DrawerCubit>(event.context).loadingOrderCubit(
            QuikcOrderStatusEnum(status: OrderStatusEnum.error, message: NetworkExceptions.getErrorMessage(error)));

        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        if (data.quickorderStatus != null && data.quickorderStatus!.orderNumber != null) {
          QuickOrderFormState().order.value.isMarked = true;
          QuickOrderFormState().order.notifyListeners();
          QuickOrderFormState().clearALl();
          QuickOrderFormState().order.notifyListeners();
          clearBillForm();
          if (event.is3d == true && event.onSuccess != null) {
            event.onSuccess!.call();
          }
          BlocProvider.of<DrawerCubit>(event.context).loadingOrderCubit(QuikcOrderStatusEnum(
            status: event.status ? OrderStatusEnum.sucess : OrderStatusEnum.incomplete,
            message: data.message ?? '',
            orderNumber: data.quickorderStatus!.orderNumber,
          ));
        } else {
          BlocProvider.of<DrawerCubit>(event.context).loadingOrderCubit(QuikcOrderStatusEnum(
              status: OrderStatusEnum.error, message: 'Oopse! Something went wrong while placing Order.'));
        }

        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _searchOrder(QuickOrderSearchOrderEvent event, Emitter<QuickOrderState> emit) async {
    debugPrint("Ready made id api calling");

    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.searchOrder(event.orderNumber, isOrder: event.isOrder);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        if (event.isOrder) {
          ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
              .showSnackMessage();
        }
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;

        var customerDetails = data.customerDetails != null && data.customerDetails!.isNotEmpty
            ? data.customerDetails!.firstWhereOrNull((element) => element.quickOrderStatus!.status == false)
            : null;

        if (customerDetails == null) {
          if (event.isOrder) {
            QuickOrderFormState().clearALl();
            ReusableSnackbar(message: "No Order Found for this order id ${event.orderNumber}").showSnackMessage();
          } else {
            QuickOrderFormState().order.value.orderProduct = [];
            QuickOrderFormState().order.value.orderAlteration = [];
            QuickOrderFormState().order.value.orderReadyMade = [];
            QuickOrderFormState().order.value.orderAccessories = [];
            QuickOrderFormState().order.value.bill = null;
            QuickOrderFormState().order.value.isBill = null;
            QuickOrderFormState().order.notifyListeners();
          }
        } else {
          QuickOrderFormState().order.value.id = customerDetails.id ?? null;
          QuickOrderFormState().order.value.productID = customerDetails.quickOrderStatus?.productID ?? null;
          QuickOrderFormState().order.value.productAlterationID =
              customerDetails.quickOrderStatus?.ProductAlterationID ?? null;
          QuickOrderFormState().order.value.readyMadeAccessoriesID =
              customerDetails.quickOrderStatus?.readyMadeAccessoriesID ?? null;
          QuickOrderFormState().order.value.readymadeID = customerDetails.quickOrderStatus?.readyMadeProductID ?? null;
          QuickOrderFormState().order.value.orderNumber = customerDetails.quickOrderStatus?.orderNumber ?? '';

          if (customerDetails.quickOrderStatus != null &&
              customerDetails.quickOrderStatus!.markedStatus == "Incomplete") {
            QuickOrderFormState().order.value.isMarked = true;
          }

          if (customerDetails.customerData != null && customerDetails.customerData!.isNotEmpty) {
            CustomerDatum cd = customerDetails.customerData![0];
            QuickOrderFormState().order.value.orderCustomer = OrderCustomer(
              id: cd.id,
              address: cd.address,
              alternateNumber: cd.alternatePhoneNumber,
              country: cd.country,
              dateOfbirth: cd.dateOfBirth,
              email: cd.email,
              gender: cd.gender,
              profileImage: cd.customerFront,
              measurementImage1: cd.customerSide,
              measurementImage2: cd.customerBack,
              mobileNumber: cd.phoneNumber,
              name: cd.customerName,
            );
          }

          if (customerDetails.productData != null &&
              customerDetails.productData!.isNotEmpty &&
              customerDetails.productData!.first.product != null &&
              customerDetails.productData!.first.product!.isNotEmpty) {
            customerDetails.productData![0].product!.forEach((subP) {
              QuickOrderFormState().order.value.orderProduct = customerDetails.productData![0].product!
                  .map((e) => OrderProduct(
                      productName: e.name,
                      category: e.name,
                      id: e.id,
                      fabDashNUmber: e.fabDashNumber ?? '',
                      fabricImage: e.fabricImage ?? '',
                      fabricMaterial: e.fabricMaterial,
                      fabricName: e.fabricName,
                      isSelf: e.fabricImage != null,
                      customerfabricName: e.fabricImage == null ? e.fabricName : '',
                      customerfabricMaterial: e.fabricImage == null ? e.fabricMaterial : '',
                      customerfabricQuantiy: e.fabricImage == null ? e.fabricQuantity.toString() : '',
                      customerOwnFabricImage: e.customerOwnFabricImage ?? '',
                      quanityType: e.quantityType,
                      fabricQuantiy: e.fabricQuantity.toString(),
                      orderProductStyles: e.categories != null
                          ? e.categories!
                              .map((_s) => _s.styles != null
                                  ? OrderProductStyle(
                                      styleCategory: _s.name,
                                      styleImage: _s.styles![0].styleImage,
                                      styleName: _s.styles![0].styleType,
                                    )
                                  : OrderProductStyle())
                              .toList()
                          : []))
                  .toList();
            });
          }

          if (customerDetails.readymadeProductData != null &&
              customerDetails.readymadeProductData!.isNotEmpty &&
              customerDetails.readymadeProductData!.first.products != null &&
              customerDetails.readymadeProductData!.first.products!.isNotEmpty) {
            customerDetails.readymadeProductData![0].products!.forEach((subP) {
              QuickOrderFormState().order.value.orderReadyMade = customerDetails.readymadeProductData![0].products!.map(
                (e) {
                  return OrderReadymadeProduct(
                    productName: e.productName,
                    productImage: e.productImage,
                    productNumber: e.productNumber,
                    productID: e.id,
                    productPrice: e.productPrice.toString(),
                    productSize: e.size?.toJson(),
                    gender: e.gender,
                    id: e.id,
                  );
                },
              ).toList();
            });
          }

          if (customerDetails.readymadeAccessoriesData != null &&
              customerDetails.readymadeAccessoriesData!.isNotEmpty &&
              customerDetails.readymadeAccessoriesData!.first.accessories != null &&
              customerDetails.readymadeAccessoriesData!.first.accessories!.isNotEmpty) {
            customerDetails.readymadeAccessoriesData![0].accessories!.forEach((subP) {
              QuickOrderFormState().order.value.orderAccessories =
                  customerDetails.readymadeAccessoriesData!.first.accessories!
                      .map(
                        (e) => OrderAccessoriesProduct(
                          accessoriesName: e.accessoriesName,
                          productImage: e.accessoriesImage,
                          accessoriesNumber: e.accessoriesNumber,
                          accessoriesPrice: e.accessoriesPrice,
                          quantity: e.quantity.toString(),
                          gender: e.gender,
                          id: e.id,
                        ),
                      )
                      .toList();
            });
          }

          if (customerDetails.measurementData != null &&
              customerDetails.measurementData!.isNotEmpty &&
              customerDetails.measurementData![0].products != null &&
              customerDetails.measurementData![0].products!.isNotEmpty) {
            customerDetails.measurementData![0].products!.forEach((subM) {
              var _i = QuickOrderFormState().order.value.orderProduct!.indexWhere((e) => e.id == subM.productId);
              if (_i != -1) {
                QuickOrderFormState().order.value.orderProduct![_i].orderProductMeasuremnet = OrderProductMeasuremnet(
                  voiceNote: subM.measurmentVoiceRecording,
                  readymade: subM.measurmentSizePreference,
                  custom: subM.mesurments
                          ?.map((eM) => Custom(
                                alt1: eM.alt1 ?? '',
                                alt2: eM.alt2 ?? '',
                                size: eM.size ?? '',
                                mesaurementImage: eM.mesurmentImage,
                                mesaurementName: eM.mesurmentName,
                              ))
                          .toList() ??
                      [],
                );
              }
            });
          }
          if (customerDetails.specialInstructionData != null &&
              customerDetails.specialInstructionData!.isNotEmpty &&
              customerDetails.specialInstructionData![0].products != null &&
              customerDetails.specialInstructionData![0].products!.isNotEmpty) {
            customerDetails.specialInstructionData![0].products!.forEach((subS) {
              var _i = QuickOrderFormState().order.value.orderProduct!.indexWhere((e) => e.id == subS.productId);
              if (_i != -1) {
                QuickOrderFormState().order.value.orderProduct![_i].ordereProductSpeacialInstruction =
                    subS.specialInstructions != null && subS.specialInstructions!.isNotEmpty
                        ? subS.specialInstructions!
                            .map((e) => OrdereProductSpeacialInstruction(
                                  drawings: e.instructionNotes ?? [],
                                  notes: e.instructionHandNotes ?? [],
                                  pictures: e.instructionPhoto ?? [],
                                  voiceNotes: e.instructionVoice ?? [],
                                ))
                            .toList()
                        : [];
              }
            });
          }
          if (customerDetails.contrastData != null &&
              customerDetails.contrastData!.isNotEmpty &&
              customerDetails.contrastData![0].products != null &&
              customerDetails.contrastData![0].products!.isNotEmpty) {
            customerDetails.contrastData![0].products!.forEach((subC) {
              var _i = QuickOrderFormState().order.value.orderProduct!.indexWhere((e) => e.id == subC.productId);
              if (_i != -1) {
                QuickOrderFormState().order.value.orderProduct![_i].orderProductContrast = OrderProductContrast(
                    styleContrast: subC.categories![0].styles
                            ?.map(
                              (eC) => StyleContrast(
                                fabricImage: eC.styleFabricImage ?? "No",
                                styleCategory: eC.styleName,
                                styleName: eC.styleName,
                                styleImage: eC.styleImage,
                                stylePostion: eC.stylePosition,
                              ),
                            )
                            .toList() ??
                        []);

                QuickOrderFormState().order.value.orderProduct![_i].buttons = Buttons(
                  buttonsDefault: subC.defaultButton,
                  buttonHole: subC.buttonHoles,
                  buttonthread: subC.buttonHoles,
                  button: subC.customButton,
                  buttonType: subC.allContrast == true
                      ? 'All'
                      : subC.onlyCuffsContrast == true
                          ? 'Only Cuff'
                          : 'Default',
                );
                QuickOrderFormState().order.value.orderProduct![_i].embroidery = Embroidery(
                  font: subC.embroideryFonts,
                  postion: subC.embroideryThreadPosition,
                  text: subC.embroideryText,
                  threadColor: subC.embroideryThreadColor,
                );
              }
            });
          }
        }

        QuickOrderFormState().order.notifyListeners();
        emit(QuickOrderSearchOrderState(result: data));
      },
    );
  }

  FutureOr<void> _disCard(QuickOrderDiscardEvent event, Emitter<QuickOrderState> emit) async {
    final result = await qkCustomerRepo.discardOrder(event.customerId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
        ).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        if (event.showMessage) {
          ReusableSnackbar(message: data, isDefault: false).showSnackMessage();
        }

        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _getAllMeasurements(GetAllMeasurementsEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result =
        await qkCustomerRepo.getAllMeasurements(event.customerId, name: event.name, productId: event.productId);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        debugPrint(NetworkExceptions.getErrorMessage(error));
        // ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
        //     .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(GetAllMeasurementsState(getAllMeasurements: data!));
      },
    );
  }

  FutureOr<void> _readyMadeProduct(QuickOrderSaveReadyMadeProductEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.saveReadyMadeProduct(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();

        QuickOrderFormState().order.value.readymadeID = data.orderStatus?.readyMadeProductId ?? null;
        QuickOrderFormState().order.value.orderReadyMade = (data.savedCustomerReadymadeProduct != null &&
                (data.savedCustomerReadymadeProduct!.products?.length ?? 0) > 0)
            ? data.savedCustomerReadymadeProduct!.products!.map((e) {
                return OrderReadymadeProduct(
                  gender: e.gender,
                  id: e.id,
                  productID: e.id,
                  productImage: e.readymadeProductImage,
                  productName: e.productName,
                  productNumber: e.productNumber,
                  productPrice: e.productPrice,
                  productSize: e.size?.toJson(),
                );
              }).toList()
            : [];
        QuickOrderFormState().order.notifyListeners();
        emit(QuickOrderState());
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
      },
    );
  }

  FutureOr<void> _readyMadeAccessories(
      QuickOrdersaveReadyMadeAccessoriesEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.saveReadyMadeAccessories(event);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message!,
          isDefault: false,
        ).showSnackMessage();

        QuickOrderFormState().order.value.readyMadeAccessoriesID = data.orderStatus?.readyMadeAccessoriesId ?? null;
        QuickOrderFormState().order.value.orderAccessories = (data.savedCustomerReadymadeAccessories != null &&
                (data.savedCustomerReadymadeAccessories!.accessories?.length ?? 0) > 0)
            ? data.savedCustomerReadymadeAccessories!.accessories!.map((e) {
                return OrderAccessoriesProduct(
                  gender: e.gender,
                  id: e.id ?? 'new',
                  accessoriesName: e.accessoriesName,
                  productImage: e.readymadeAccessoriesImage,
                  accessoriesNumber: e.accessoriesNumber,
                  accessoriesPrice: e.accessoriesPrice,
                  quantity: e.quantity.toString(),
                );
              }).toList()
            : [];
        QuickOrderFormState().order.notifyListeners();
        emit(QuickOrderState());
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
      },
    );
  }

  FutureOr<void> _loadAccessory(QuickOrderLoadAccessoriesEvent event, Emitter<QuickOrderState> emit) async {
    final result = await qkCustomerRepo.getAccessories();

    result?.whenOrNull(
      failure: (error) {
        debugPrint("no Product found");
        emit.isDone;
        emit(QuickOrderState());
      },
      success: (data) {
        emit(QuickOrderLoadAccessoriesState(accessories: data));
        emit.isDone;
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _loadReadymade(QuickOrderLoadReadyMadeEvent event, Emitter<QuickOrderState> emit) async {
    final result = await qkCustomerRepo.getReadyMades();
    result?.whenOrNull(
      failure: (error) {
        debugPrint("no Product found");
        emit.isDone;
        emit(QuickOrderState());
      },
      success: (data) {
        emit(QuickOrderLoadReadyMadeState(readyMade: data));
        emit.isDone;
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _saveBill(QuickOrderSaveBillEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.saveInvoice(event.request);
    result?.whenOrNull(
      failure: (error) {
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit.isDone;
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message ?? "Operation successful",
          // fallback message here
          isDefault: false,
        ).showSnackMessage();

        QuickOrderFormState().order.value.isBill = true;
        QuickOrderFormState().order.notifyListeners();
        if (event.context.canPop() && event.is3d == false) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        if (event.is3d == true && event.onSuccess != null) {
          event.onSuccess!.call();
        }
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _deleteCustomerProduct(
      QuickOrderCusotmerDeleteProductEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderProductDeletingState());
    final result = await qkCustomerRepo.deleteCustomerProduct(event.orderId, event.productId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        if (data) {
          event.callback();
        }
        emit(QuickOrderState());
      },
    );
  }

  FutureOr<void> _onAlterationProductEvent(AlterationProductEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderAlterationSavingState());
    final result = await qkCustomerRepo.alterationProduct(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        if (data.savedCustomerProduct!.product != null && data.savedCustomerProduct!.product!.isNotEmpty) {
          for (var item in data.savedCustomerProduct!.product!) {
            int _existing = QuickOrderFormState().order.value.orderAlteration?.indexWhere((e) => e.id == item.id) ?? -1;
            if (_existing == -1) {
              QuickOrderFormState().order.value.orderAlteration = [
                ...(QuickOrderFormState().order.value.orderAlteration ?? []),
                OrderAlterationProduct(
                  id: item.id,
                  alterProductName: item.name,
                  alterbackImages: item.categories != null &&
                          item.categories!.isNotEmpty &&
                          item.categories![0].alteration != null &&
                          item.categories![0].alteration!.isNotEmpty
                      ? item.categories![0].alteration![0].alterationBackImage
                      : [],
                  alterfrontImages: item.categories != null &&
                          item.categories!.isNotEmpty &&
                          item.categories![0].alteration != null &&
                          item.categories![0].alteration!.isNotEmpty
                      ? item.categories![0].alteration![0].alterationFrontImage
                      : [],
                )
              ];
            }
          }

          QuickOrderFormState().order.notifyListeners();
        }
        if (event.context.canPop()) {
          GoRouter.maybeOf(event.context)?.pop();
        }
        emit(AlterationProductState(alteration: data));
        emit.isDone;
        emit(QuickOrderState());
      },
    );
  }

  Future<void> _deleteReadyMadeProduct(
    QuickOrderDeleteReadyMadeProductEvent event,
    Emitter<QuickOrderState> emit,
  ) async {
    emit(QuickOrderLoadingState());

    final result = await qkCustomerRepo.deleteReadyMadeProduct(
      event.documentId,
      event.productId,
    );

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        QuickOrderFormState().order.value.orderReadyMade = data.updatedProducts
                ?.map((e) => OrderReadymadeProduct(
                    gender: e.gender,
                    id: e.id,
                    productName: e.productName,
                    productID: e.id,
                    productImage: e.readymadeProductImage,
                    productNumber: e.productNumber,
                    productPrice: e.productPrice,
                    productSize: e.size != null ? e.size!.toJson().map((key, value) => MapEntry(key, value)) : null))
                .toList() ??
            [];
        QuickOrderFormState().order.notifyListeners();
        event.onSucess.call();
        emit(QuickOrderReadymadeDeletedState(result: data));
      },
    );
  }

  Future<void> _deleteReadyMadeAccessories(
    QuickOrderDeleteReadyMadeAccessoriesEvent event,
    Emitter<QuickOrderState> emit,
  ) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.deleteReadyMadeAccessories(
      event.documentId,
      event.accessoryId,
    );

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        QuickOrderFormState().order.value.orderAccessories = data.updatedAccessories
                ?.map((e) => OrderAccessoriesProduct(
                      gender: e.gender,
                      id: e.id,
                      accessoriesName: e.accessoriesName,
                      productID: e.id,
                      productImage: e.readymadeAccessoriesImage,
                      accessoriesNumber: e.accessoriesNumber,
                      accessoriesPrice: e.accessoriesPrice,
                      quantity: (e.quantity ?? 1).toString(),
                    ))
                .toList() ??
            [];
        QuickOrderFormState().order.notifyListeners();
        event.callback.call();
        emit(QuickOrderAccessoriesDeletedState(result: data));
      },
    );
  }

  FutureOr<void> _deleteAlterationProduct(QuickOrderDeleteAlteration event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderLoadingState());
    final result = await qkCustomerRepo.deletAlteration(event.documentId, event.alterationId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(QuickOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(QuickOrderState());
      },
    );
  }

// fetch pdf api
  Future<void> _fetchQuickOrderPdf(QuickOrderFetchPdfEvent event, Emitter<QuickOrderState> emit) async {
    emit(QuickOrderPdfLoadingState());
    final pdfPath = await qkCustomerRepo.fetchQuickOrderPdf(orderNumber: event.orderNumber);
    if (pdfPath != null) {
      emit(QuickOrderPdfSuccessState(pdfPath: pdfPath));
    } else {
      emit(QuickOrderPdfErrorState(message: 'Failed to download PDF.'));
    }
  }

  Future<void> _createProductQr(QuickOrderProductQrEvent event, Emitter<QuickOrderState> emit) async {
    try {
      emit(QuickOrderLoadingState());
      // Only CREATE QR (POST /quick/product_qr) when called from cutter flow.
      // For all other flows, just FETCH existing QR (GET /quick/product_qr/:productId).
      final result = event.fromCutter
          ? await qkCustomerRepo.createProductQr(
              orderNumber: event.orderNumber,
              orderId: event.orderId,
              productId: event.productId,
              fabricImage: event.fabricImage,
              productName: event.productName,
              fabricName: event.fabricName,
              fabricMaterial: event.fabricMaterial,
              unit: event.unit,
              pId: event.pId,
              quantity: event.quantity,
              qrflag: event.qrflag,
              createdTime: event.createdTime,
              deliveryDate: event.deliveryDate,
            )
          : await qkCustomerRepo.fetchProductQr(
              productId: event.productId,
            );
      result?.whenOrNull(
        failure: (error) {
          emit.isDone;
          // ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
          //     .showSnackMessage();
          emit(QuickOrderState());
        },
        success: (data) {
          emit.isDone;
         
          emit(QuickOrderQrGeneratedState(mTQrCodeResponseModel: data));
        },
      );
    } catch (e) {
      ReusableSnackbar(message: e.toString(), isDefault: false, isError: true).showSnackMessage();
      emit(QuickOrderState());
    }
  }
}
