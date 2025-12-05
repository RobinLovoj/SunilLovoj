import 'dart:async';

// import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/fabric/model/fabric_gallery_model.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_measurement_order_details.dart';
// import 'package:lovoj/stylist/model/stylist_alteration_measurement_response.dart';
import 'package:lovoj/stylist/repo/stylist_repo.dart';
import 'package:lovoj/stylist/local/stylist_alteration_cache.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';

class StylistBloc extends Bloc<StylistEvent, StylistState> {
  final StylistRepo stylistRepo;
  
  // Store current stylist context for easy access in UI layers
  String? selectedCustomerId;
  String? selectedAppointmentId;
  StylistBloc({required this.stylistRepo}) : super(StylistState()) {
    on<StylistAppointmentListEvent>(_getAppointments);
    on<StylistAppointmentStartJourneyEvent>(_startJourney);
    on<StylistAppointmentEndJourneyEvent>(_endJourney);
    on<StylistMeasurementOrderDetailsEvent>(_measurementOrderDetails);
    on<StylistProductSearchEvent>(_searchProduct);
    on<StylistProductDeleteEvent>(_deleteProduct);
    on<StylistProductFabricSearchEvent>(_fabricSeachEvent);
    on<StylistProductAddorUpdateEvent>(_addOrUpdateProduct);
    on<StylistProductMeasurementGetEvent>(_getProductMeasurement);
    on<StylistProductAddMeasurementEvent>(_addProductMeasurement);
    on<StylistOrderUploadNotesEvent>(_uploadInstruction);
    on<StylistProductAddInstructionEvent>(_addProductInstruction);
    on<StylistGetProductStoresEvent>(_searchStores);
    on<StylistSaveBillandInvoiceEvent>(_savingBill);
    on<StylistCompleteOrderEvent>(_completeOrder);
    on<StylistGetFabricRollComboEvent>(_getFabricCombo);
    on<StylistAlterationAddEvent>(_addAlteration);
    on<StylistAlterationDeleteEvent>(_deleteAlteration);
    on<StylistAlterationMeasurementAddEvent>(_addAlterationMeasurement);
     on<StylistAlterationSpecialInstructionAddEvent>(_addAlterationSpecialInstruction);
    on<StylistAddSuperAdminProductEvent>(_addSuperAdminProduct);
  }

  FutureOr<void> _getAppointments(StylistAppointmentListEvent event, Emitter<StylistState> emit) async {
    emit(StylistLoadingState());
    final result = await stylistRepo.stylistAppointmentList();
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        emit(StylistAppointmentListState(appointmtents: data));
      },
    );
  }

  Future<void> _addSuperAdminProduct(
      StylistAddSuperAdminProductEvent event, Emitter<StylistState> emit) async {
    emit(StylistLoadingState());
    final result = await stylistRepo.addSuperAdminProduct(name: event.name);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        final msg = NetworkExceptions.getErrorMessage(error);
        ReusableSnackbar(message: msg, isDefault: false, isError: true).showSnackMessage();
        emit(StylistState());
        event.onFailure?.call(msg);
      },
      success: (data) {
        emit.isDone;
        // keep state simple; callback carries data to UI
        event.onSuccess(data);
        emit(StylistState());
      },
    );
  }

  Future<void> _startJourney(StylistAppointmentStartJourneyEvent event, Emitter<StylistState> emit) async {
    emit(StylistStartingJourneygState());
    final result = await stylistRepo.stylistStatrtJourney(event.appointmentId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        emit(
          StylistAppointemntJourneyStartedState(),
        );
      },
    );
  }

  Future<void> _endJourney(StylistAppointmentEndJourneyEvent event, Emitter<StylistState> emit) async {
    emit(StylistverifyingState());
    final result = await stylistRepo.stylistEndJourney(event.appointmentId, event.otp);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        emit(
          StylistAppointemntJourneyEndedState(),
        );
      },
    );
  }

  Future<void> _measurementOrderDetails(StylistMeasurementOrderDetailsEvent event, Emitter<StylistState> emit) async {
    // Capture stylist context for downstream pages (e.g., alteration page)
    selectedCustomerId = event.customerId;
    selectedAppointmentId = event.appointmentId;
    emit(StylistMeasurementLoadingState());



    final result = await stylistRepo.stylistGetMeasurementOrderDetails(event.appointmentId, event.customerId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) async {
        emit.isDone;
        QuickOrderFormState().order.value.orderProduct = null;
        if ((data.cart?.length ?? 0) > 0) {
          QuickOrderFormState().order.value.orderProduct = data.cart!.map((e) {
            int index = data.cart!.indexOf(e);
            bool isSelfFabric =
                e.product != null && e.product!.fabricImage != null && e.product!.fabricImage!.trim().isNotEmpty;
            return e.product != null
                ? OrderProduct(
                    productName: e.product!.category,
                    productImage: e.product!.productImageUrl?.firstOrNull?.url ?? '',
                    isSelf: isSelfFabric,
                    fabric: e.product!.fabricId != null ? FabImage.fromJson(e.product!.fabricId!.toJson()) : null,
                    storeData: e.product!.storeId != null ? StoreId.fromJson(e.product!.storeId!.toJson()) : null,
                    gender: e.product!.gender,
                    category: e.product!.category,
                    categoryId: e.product!.categoryId?.id,
                    quanityType: (e.product!.unit ?? 'mtr').toTitleCase(),
                    fabricQuantiy: e.product!.fabricQuantity,
                    customerfabricName: !isSelfFabric ? e.product!.fabricName : '',
                    customerfabricMaterial: !isSelfFabric ? e.product!.fabricMaterial : '',
                    customerfabricQuantiy: !isSelfFabric ? e.product!.fabricQuantity.toString() : '',
                    customerfabDashNUmber: !isSelfFabric ? e.product!.customNumber : '',
                    fabricName: e.product!.fabricId?.fabName ?? e.product!.fabricName ?? '',
                    fabricMaterial: e.product!.fabricId?.fabricMaterial?.firstOrNull ?? e.product!.fabricMaterial ?? '',
                    fabricImage: e.product!.fabricId?.fabImage ?? e.product!.fabricImage ?? '',
                    fabDashNUmber: e.product!.fabricId?.fabDashNumber ?? e.product!.fabDashNumber ?? '',
                    price: double.parse(e.product!.price ?? '0'),
                    customerOwnFabricImage: e.product!.customerOwnFabricImage ?? '',
                    id: e.product!.id,
                    productNumber: index.toString(),
                    orderProductStyles: e.styles!.map((s) {
                      return OrderProductStyle(
                        styleCategory: s.name,
                        styleName: s.type,
                        styleImage: s.image,
                        id: s.id,
                      );
                    }).toList(),
                    productImageUrl: e.product!.productImageUrl,
                    buttons: Buttons(),
                    embroidery: Embroidery(),
                    ordereProductSpeacialInstruction: (e.specialInstructions?.length ?? 0) > 0
                        ? e.specialInstructions!
                            .map(
                              (s) => OrdereProductSpeacialInstruction(
                                drawings: s.notes,
                                notes: s.handNotes,
                                pictures: s.photo,
                                voiceNotes: s.voice,
                              ),
                            )
                            .toList()
                        : null,
                    orderProductMeasuremnet: (e.measurement?.length ?? 0) > 0
                        ? OrderProductMeasuremnet(
                            // voiceNote: [],
                            // readymade: ,
                            custom: e.measurement!
                                .map(
                                  (m) => Custom(
                                    alt1: m.alt1,
                                    alt2: m.alt2,
                                    size: m.value,
                                    mesaurementImage: m.imageUrl,
                                    mesaurementName: m.type,
                                  ),
                                )
                                .toList())
                        : null,
                    appointmentContrast: (e.contrasts?.length ?? 0) > 0
                        ? e.contrasts!
                            .map(
                              (c) => ApointmentContrast.fromJson(
                                c.toJson(),
                              ),
                            )
                            .toList()
                        : [])
                : OrderProduct();
          }).toList();
        }
        QuickOrderFormState().order.notifyListeners();

        emit(StylistMeasurementOrderDetailsState(cartData: data));

        // Merge cached alteration items for this order if any, after emit to avoid async emit violations
        Future.microtask(() async {
          final orderId = QuickOrderFormState().order.value.id ?? '';
          if (orderId.isNotEmpty) {
            final cached = await StylistAlterationCache.loadAlterations(orderId: orderId);
            if (cached.isNotEmpty) {
              final existing = QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[];
              QuickOrderFormState().order.value.orderAlteration = [
                ...existing,
                ...cached,
              ];
              QuickOrderFormState().order.notifyListeners();
            }
          }
        });
      },
    );
  }

  Future<void> _searchProduct(StylistProductSearchEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductSearchingState());
    final result = await stylistRepo.setylistSearchProduct(event.query, event.gender);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        emit(StylistProductSearchedState(searchResult: data));
      },
    );
  }

  Future<void> _getProductMeasurement(StylistProductMeasurementGetEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductMeasurementLoadingState());
    final result = await stylistRepo.getProductMeasurement(event.category, event.gender);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        emit(StylistProductMeasurementGetState(measurements: data));
      },
    );
  }

  Future<void> _deleteProduct(StylistProductDeleteEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductDeletingState());
    final result = await stylistRepo.deleteProduct(event.productId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        event.callback();
        emit(StylistState());
      },
    );
  }

  Future<void> _fabricSeachEvent(StylistProductFabricSearchEvent event, Emitter<StylistState> emit) async {
    emit(StylistFabricSearchingState());
    final result = await stylistRepo.productFabricSearch(event.dashNumber);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        emit(StylistProductFabricSearchedState(fabric: data));
      },
    );
  }

  Future<void> _addOrUpdateProduct(StylistProductAddorUpdateEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductAddingState());
    final result = await stylistRepo.addOrUpdateProduct(event.newProduct, event.updateProduct);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: 'Products Updated',
          isDefault: false,
          isError: false,
        ).showSnackMessage();
        event.onSucess(data);
        emit(StylistState());
      },
    );
  }

  Future<void> _addProductMeasurement(StylistProductAddMeasurementEvent event, Emitter<StylistState> emit) async {
    print("🔍 DEBUG: Calling product measurement API: ${ApiUrls.stylistproductMeasurementOrContrast}${event.productId}");
    emit(StylistProductMeasurementAddingState());
    final result = await stylistRepo.addProductMeasurement(
        event.productId, event.measurements, event.voiceNotes, event.readyMadeMeasurement);
    result.whenOrNull(failure: (error) {
      emit.isDone;
      ReusableSnackbar(
        message: NetworkExceptions.getErrorMessage(error),
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      emit(StylistState());
    }, success: (data) {
      emit.isDone;
      ReusableSnackbar(
        message: 'Product Measurement Updated',
        isDefault: false,
        isError: false,
      ).showSnackMessage();
      event.onMeasurementAdded();
      emit(StylistState());
    });
  }

  FutureOr<void> _uploadInstruction(StylistOrderUploadNotesEvent event, Emitter<StylistState> emit) async {
    emit(StylistOrderVoiceNodeUploading());

    final result = await stylistRepo.uploadNote(isNote: event.isNotes, isVoice: event.isVoice, file: event.file);

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true);
        emit(StylistState());
      },
      success: (data) {
        emit.isDone;

        emit(StylistOrderVoiceNodeUploadState(imageUrl: data));
      },
    );
  }

  Future<void> _addProductInstruction(StylistProductAddInstructionEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductInstructionAddingState());
    final result = await stylistRepo.addProductInstruction(event.productId, event.intruction);
    result.whenOrNull(failure: (error) {
      emit.isDone;
      ReusableSnackbar(
        message: NetworkExceptions.getErrorMessage(error),
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      emit(StylistState());
    }, success: (data) {
      emit.isDone;
      ReusableSnackbar(
        message: 'Product Measurement Updated',
        isDefault: false,
        isError: false,
      ).showSnackMessage();
      event.onInstructionAdded();
      emit(StylistState());
    });
  }

  Future<void> _searchStores(StylistGetProductStoresEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductStoreSearchingState());
    final result = await stylistRepo.seachStores(
      isSearching: event.isSearching,
      category: event.category,
      name: event.name,
      storeNumber: event.storeNumber,
      page: event.page,
    );
    result.whenOrNull(failure: (error) {
      emit.isDone;
      ReusableSnackbar(
        message: NetworkExceptions.getErrorMessage(error),
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      emit(StylistState());
    }, success: (data) {
      emit.isDone;
      emit(StylistProductStoreSearchedState(result: data));
    });
  }

  Future<void> _savingBill(StylistSaveBillandInvoiceEvent event, Emitter<StylistState> emit) async {
    emit(StylistBillSavingState());
    final result = await stylistRepo.savingBill(event.order_id, event.expected_delivery, event.productBill, event.alterationProducts);
    result.whenOrNull(failure: (error) {
      emit.isDone;
      ReusableSnackbar(
        message: NetworkExceptions.getErrorMessage(error),
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      emit(StylistState());
    }, success: (data) {
      emit.isDone;
      if (data) {
        ReusableSnackbar(
          message: 'Bill Saved',
          isDefault: false,
          isError: false,
        ).showSnackMessage();
        event.onBillSaved();
      }
      emit(StylistState());
    });
  }

  Future<void> _completeOrder(StylistCompleteOrderEvent event, Emitter<StylistState> emit) async {
    BlocProvider.of<DrawerCubit>(event.context)
        .loadingOrderCubit(QuikcOrderStatusEnum(status: OrderStatusEnum.loading, message: ''));
    emit(StylistOrderComplettingState());
    final result = await stylistRepo.completeOrder(
        event.appointment, event.expectedDate, event.tax, event.advance_payment, event.txnId);
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        BlocProvider.of<DrawerCubit>(event.context).loadingOrderCubit(
            QuikcOrderStatusEnum(status: OrderStatusEnum.error, message: NetworkExceptions.getErrorMessage(error)));

        emit(StylistState());
      },
      success: (data) {
        emit.isDone;
        if (data.success == true) {
          QuickOrderFormState().order.value.isMarked = true;
          QuickOrderFormState().order.notifyListeners();
          QuickOrderFormState().clearALl();
          QuickOrderFormState().order.notifyListeners();
          BlocProvider.of<DrawerCubit>(event.context).loadingOrderCubit(
            QuikcOrderStatusEnum(
              status: OrderStatusEnum.sucess,
              message: data.message ?? 'Order Placed Successfully..',
              orderNumber: data.data?.orderNumber ?? '',
            ),
          );
        } else {
          BlocProvider.of<DrawerCubit>(event.context).loadingOrderCubit(
            QuikcOrderStatusEnum(
                status: OrderStatusEnum.error,
                message: data.message ?? 'Oopse! Something went wrong while placing Order.'),
          );
        }
        emit(StylistState());
      },
    );
  }

  Future<void> _getFabricCombo(StylistGetFabricRollComboEvent event, Emitter<StylistState> emit) async {
    emit(StylistFabricCombogettingState());
    final result = await stylistRepo.getFabricRollCombo(
        requieredFabric: event.requiredFabric, fabricId: event.fabricId, stockLocation: event.stockLocation);
    result.whenOrNull(
      success: (data) {
        emit.isDone;
        emit(StylistGetFabricRollComboState(data: data));
      },
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
    );
  }

  Future<void> _addAlteration(StylistAlterationAddEvent event, Emitter<StylistState> emit) async {
    emit(StylistAlterationSavingState());
    final result = await stylistRepo.addAlterationProduct(
      customerId: event.customerId,
      orderId: event.orderId,
      products: event.products,
    );
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (response) {
        emit.isDone;
                         if (response['success'] == true) {
          // Get real product IDs from the response
          final savedCustomerProduct = response['savedCustomerProduct'] as Map<String, dynamic>?;
          final products = savedCustomerProduct?['product'] as List<dynamic>?;
          
          // Create a map of product names to their IDs for proper matching
          final Map<String, String> productNameToId = <String, String>{};
          if (products != null) {
            for (final product in products) {
              final productName = product['name'] as String?;
              final productId = product['_id'] as String?;
              if (productName != null && productId != null) {
                productNameToId[productName] = productId;
              }
            }
          }
          
          // Merge newly saved alteration products into global order state so UI updates and tick shows
          final List<OrderAlterationProduct> newlySaved = event.products.map((p) {
            final String? name = p['name'] as String?;
            final List<dynamic>? categories = p['categories'] as List<dynamic>?;
            final Map<String, dynamic>? firstCat = (categories != null && categories.isNotEmpty)
                ? categories.first as Map<String, dynamic>
                : null;
            final List<dynamic>? alteration = firstCat != null ? firstCat['alteration'] as List<dynamic>? : null;
            final Map<String, dynamic>? firstAlt = (alteration != null && alteration.isNotEmpty)
                ? alteration.first as Map<String, dynamic>
                : null;
            final List<String> front = firstAlt != null && firstAlt['alterationFrontImage'] != null
                ? List<String>.from(firstAlt['alterationFrontImage'] as List)
                : <String>[];
            final List<String> back = firstAlt != null && firstAlt['alterationBackImage'] != null
                ? List<String>.from(firstAlt['alterationBackImage'] as List)
                : <String>[];
            
            // Get the correct product ID for this specific product
            final String? productId = name != null ? productNameToId[name] : null;
            
            return OrderAlterationProduct(
              id: productId ?? 'new', // Use real ID from response
              alterProductName: name,
              alterfrontImages: front,
              alterbackImages: back,
            );
          }).toList();

          // Note: We no longer need to update productAlterationID since each alteration product now has its own ID
          // The measurement pages will use the specific product ID directly from orderAlteration[index].id

          final existing = QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[];
          QuickOrderFormState().order.value.orderAlteration = [
            ...existing,
            ...newlySaved,
          ];
          QuickOrderFormState().order.notifyListeners();

          // Persist to local cache by order id so it survives restart (do not await here)
          final orderId = QuickOrderFormState().order.value.id ?? '';
          if (orderId.isNotEmpty) {
            Future.microtask(() async {
              await StylistAlterationCache.saveAlterations(
                orderId: orderId,
                items: QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[],
              );
            });
          }

          emit(StylistAlterationSavedState());
          event.onSuccess();
        } else {
          emit(StylistState());
        }
      },
    );
  }

  Future<void> _deleteAlteration(StylistAlterationDeleteEvent event, Emitter<StylistState> emit) async {
    emit(StylistProductDeletingState());
    
    try {
      // For now, we'll handle deletion locally since there's no backend endpoint
      // This avoids the admin privileges issue
      print("🔍 DEBUG: Alteration deletion requested for alterationId: ${event.alterationId}, orderId: ${event.orderId}");
      print("🔍 DEBUG: Since no dedicated endpoint exists, handling local deletion");
      
      // Remove from global state
      final existing = QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[];
      final updated = existing.where((a) => a.id != event.alterationId).toList();
      QuickOrderFormState().order.value.orderAlteration = updated;
      QuickOrderFormState().order.notifyListeners();
      
      // Update local cache
      final orderId = QuickOrderFormState().order.value.id ?? '';
      if (orderId.isNotEmpty) {
        Future.microtask(() async {
          await StylistAlterationCache.saveAlterations(
            orderId: orderId,
            items: updated,
          );
        });
      }
      
      emit.isDone;
      event.callback();
      emit(StylistState());
      
    } catch (e) {
      emit.isDone;
      print("🔍 DEBUG: Error in _deleteAlteration: $e");
      ReusableSnackbar(
        message: 'Failed to delete alteration: $e',
        isDefault: false,
        isError: true,
      ).showSnackMessage();
      emit(StylistState());
    }
  }

  Future<void> _addAlterationMeasurement(
      StylistAlterationMeasurementAddEvent event, Emitter<StylistState> emit) async {
    print("🔍 DEBUG: Calling alteration measurement API: ${ApiUrls.stylistAlterationMeasurement}");
    emit(StylistProductMeasurementAddingState());
    final result = await stylistRepo.addAlterationMeasurement(
      customerId: event.customerId,
      orderId: event.orderId,
      products: event.products,
    );
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
      success: (response) {
        emit.isDone;
        if (response.success == true) {
          ReusableSnackbar(
            message: response.message ?? 'Alteration measurement saved successfully', 
            isDefault: false, 
            isError: false
          ).showSnackMessage();
          
          // Update only the specific product that was measured
          // Don't update all products from API response as it may contain other products
          if (event.products.isNotEmpty) {
            final productToUpdate = event.products.first;
            final productId = productToUpdate['productId'] as String?;
            
            if (productId != null) {
              final existing = QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[];
              final productIndex = existing.indexWhere((p) => p.id == productId);
              
              if (productIndex >= 0) {
                // Update only the specific product's measurement
                final existingProduct = existing[productIndex];
                
                // Get measurement data from the request (not from API response)
                final voiceNotes = productToUpdate['MeasurmentVoiceRecording'] as List<String>? ?? [];
                final readymade = productToUpdate['MeasurmentSizePreference'] as String? ?? '';
                final measurements = productToUpdate['mesurments'] as List<dynamic>? ?? [];
                
                existingProduct.alterProductMeasuremnet = OrderProductMeasuremnet(
                  voiceNote: voiceNotes,
                  readymade: readymade,
                  custom: measurements.map((m) => Custom(
                    alt1: m['alt1'] ?? '',
                    alt2: m['alt2'] ?? '',
                    size: m['size'] ?? '',
                    mesaurementImage: m['mesurmentImage'],
                    mesaurementName: m['mesurmentName'] ?? '',
                  )).toList(),
                );
                
                existing[productIndex] = existingProduct;
                QuickOrderFormState().order.value.orderAlteration = existing;
                QuickOrderFormState().order.notifyListeners();
                
                // Persist to local cache by order id so it survives restart
                final orderId = QuickOrderFormState().order.value.id ?? '';
                if (orderId.isNotEmpty) {
                  Future.microtask(() async {
                    await StylistAlterationCache.saveAlterations(
                      orderId: orderId,
                      items: QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[],
                    );
                  });
                }
              }
            }
          }
          
          event.onSuccess();
        } else {
          ReusableSnackbar(
            message: response.message ?? 'Failed to save alteration measurement', 
            isDefault: false, 
            isError: true
          ).showSnackMessage();
        }
                 emit(StylistState());
       },
     );
   }

  Future<void> _addAlterationSpecialInstruction(
      StylistAlterationSpecialInstructionAddEvent event, Emitter<StylistState> emit) async {
    print("🔍 DEBUG: Calling alteration special instruction API: ${ApiUrls.stylistAlterationSpecialInstruction}");
    emit(StylistAlterationSpecialInstructionAddingState());
    final result = await stylistRepo.addAlterationSpecialInstruction(
      customerId: event.customerId,
      orderId: event.orderId,
      products: event.products,
    );
    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(
          message: NetworkExceptions.getErrorMessage(error),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        emit(StylistState());
      },
                      success: (response) {
          emit.isDone;
          // Check if the response has a success message
          if (response['message'] != null && response['message'].toString().toLowerCase().contains('successfully')) {
            // Show single success snackbar from bloc (UI listener removed)
            ReusableSnackbar(
              message: "✅ Special instructions saved successfully!",
              isDefault: false,
              isError: false,
            ).showSnackMessage();
            emit(StylistAlterationSpecialInstructionSavedState());
            event.onSuccess();
          } else {
            ReusableSnackbar(
              message: response['message'] ?? 'Failed to save special instructions', 
              isDefault: false, 
              isError: true
            ).showSnackMessage();
          }
          emit(StylistState());
        },
    );
  }
}


