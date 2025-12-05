import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/app/aap_widgets/app_animated_stepper/app_animated_stepper.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_state.dart';
import 'package:lovoj/my_order_screens/mock_data/order_methods.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_product_status_response.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/order_Status_stepper.dart';
import 'package:lovoj/my_order_screens/local/stepper_status_cache.dart';
import 'package:lovoj/my_order_screens/widget/show_worker_media_popup.dart';
import 'package:lovoj/my_order_screens/widget/show_contrast_popup.dart';
import 'package:lovoj/my_order_screens/widget/show_fabric_popup.dart';
import 'package:lovoj/my_order_screens/widget/show_measurement_poup.dart';
import 'package:lovoj/my_order_screens/widget/show_special_instruction_popup.dart';
import 'package:lovoj/my_order_screens/widget/show_style_popup.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'dart:convert';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';

/// Helper function to parse media URLs from various formats
List<String> parseMediaUrls(String? mediaString) {
  if (mediaString == null ||
      mediaString.trim().isEmpty ||
      mediaString.trim().toUpperCase() == 'NA' ||
      mediaString.trim().toUpperCase() == 'N/A' ||
      mediaString.trim().toLowerCase() == 'null' ||
      mediaString.trim() == '-') {
    return [];
  }

  List<String> urls = [];

  if (mediaString.startsWith('[')) {
    // Handle nested array format: [[url1], [url2]]
    try {
      // Parse the nested array structure
      final cleanMedia = mediaString.replaceAll('[', '').replaceAll(']', '');
      urls = cleanMedia.split(',').map((url) => url.trim()).where((url) => url.isNotEmpty).toList();
    } catch (e) {
      // Fallback to single URL
      urls = [mediaString];
    }
  } else {
    // Handle comma-separated format
    urls = mediaString.split(',').map((url) => url.trim()).where((url) => url.isNotEmpty).toList();
  }

  return urls;
}

class MyOrderProductCard extends HookWidget {
  MyOrderProductCard({
    required this.index,
    required this.orderType,
    this.products = const [],
    this.readyMade = const [],
    this.accesories = const [],
    this.alteration = const [],
    this.orderDate,
    this.orderId,
    this.orderNumber,
    this.orderStatus = const [],
    this.measurments = const [],
    this.specialInstruction = const [],
    this.measurmentsAlteration = const [],
    this.specialInstructionAlteration = const [],
    this.contrast = const [],
    this.deliveryDate,
    this.customerName,
    this.hideEdit = false,
    this.onStatusChange,
    this.billData,
    this.status,
  });

  final int index;
  final String orderType;
  final List<Product> products;
  final List<Datum> measurments;
  final List<Datum> specialInstruction;
  final List<Datum> measurmentsAlteration;
  final List<Datum> specialInstructionAlteration;
  final List<ContrastDatum> contrast;
  final List<ReadyMadetProducts> readyMade;
  final List<ProductAlteration> alteration;
  final List<Accessory> accesories;
  final String? orderDate;
  final String? orderId;
  final String? orderNumber;
  final List<int>? orderStatus;
  final String? deliveryDate;
  final String? customerName;
  final bool hideEdit;
  final Function(MyOrderAdminProductStatusResponse orderStatus)? onStatusChange;
  final BillingDatum? billData;
  final QuickOrderStatus? status;

  @override
  Widget build(BuildContext context) {
    var _orderStatus = useState<List<int>>([]);
    final orderBloc = useMemoized(() => sl<MyOrderBloc>());
    final tablet = useListenable(isTablet);

    // Initialize local status list size and hydrate from cache
    useEffect(() {
      final desiredLen = (products.length + alteration.length);
      if (_orderStatus.value.length != desiredLen) {
        _orderStatus.value = List<int>.filled(desiredLen, -1, growable: false);
      }
      () async {
        final login = context.read<GlobalDataCubit>().loginModel;
        final storeId = (login?.user?.storeId ?? login?.worker?.storeId) ?? '';
        final ordNum = orderNumber ?? '';
        for (int i = 0; i < products.length; i++) {
          final pid = products[i].id;
          if (pid != null) {
            final saved = await StepperStatusCache.getStep(storeId: storeId, orderNumber: ordNum, productId: pid);
            if (saved != null) {
              final copy = List<int>.from(_orderStatus.value);
              copy[i] = saved;
              _orderStatus.value = copy;
            }
          }
        }
        for (int a = 0; a < alteration.length; a++) {
          final pid = alteration[a].id;
          if (pid != null) {
            final saved = await StepperStatusCache.getStep(storeId: storeId, orderNumber: ordNum, productId: pid);
            if (saved != null) {
              final idx = products.length + a;
              if (idx < _orderStatus.value.length) {
                final copy = List<int>.from(_orderStatus.value);
                copy[idx] = saved;
                _orderStatus.value = copy;
              }
            }
          }
        }
      }();
      () async {
        // Debug: print initial server vs cache state for each product
        try {
          for (int i = 0; i < products.length; i++) {
            final pid = products[i].id;
            if (pid == null) continue;
            int server = -1;
            if (status?.cutterStatus?.any((e) => e.productId == pid && e.status == 'Completed') == true) server = 1;
            if (status?.masterStatus?.any((e) => e.productId == pid && e.status == 'Completed') == true) server = 2;
            if (status?.stichingStatus?.any((e) => e.productId == pid && e.status == 'Completed') == true) server = 3;
            if (status?.qcStatus?.any((e) => e.productId == pid && e.status == 'Completed') == true) server = 4;
            if (status?.deliveryStatus?.any((e) => e.productId == pid && e.status == 'Completed') == true) server = 5;
            final aligned = status?.aligned?.where((e) => e.productId == pid).firstOrNull;
            final alignedTo = aligned?.alignedTo;
            final alignedStatus = aligned?.alignedStatus == true;
            final local = (i < _orderStatus.value.length) ? _orderStatus.value[i] : -1;
            final effective = local > server ? local : server;
            debugPrint(
                '[STEPPER][INIT] productId=$pid cache=$local server=$server alignedTo=$alignedTo alignedStatus=$alignedStatus effective=$effective');
          }
        } catch (e) {
          debugPrint('[STEPPER][INIT] debug error: $e');
        }
      }();
      return null;
    }, [products.length, alteration.length]);

    // Live status holder: keep socket-updated QuickOrderStatus for immediate media refresh
    final liveStatus = useState<QuickOrderStatus?>(status);

    useEffect(() {
      liveStatus.value = status;
      return null;
    }, [status]);

    // Socket: update only stepper on designer_order_update, and also refresh liveStatus for media
    final socket = useMemoized(() => LovojSocket(baseUrl: ApiUrls.serverUrl), []);
    final socketStream = useStream(useMemoized(() => socket.listen('designer_order_update'), [socket]));
    final lastQos = useState<Map<String, dynamic>?>(null);

    Map<String, dynamic> statusToQos() {
      final s = status;
      if (s == null) return {};
      List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
        return (list ?? [])
            .map((e) => {
                  'productId': (e as dynamic).productId,
                  'status': (e as dynamic).status,
                })
            .toList();
      }

      return {
        'aligned': (s.aligned ?? [])
            .map((e) => {
                  'productId': e.productId,
                  'alignedTo': e.alignedTo,
                  'alignedStatus': e.alignedStatus,
                })
            .toList(),
        'cutterStatus': mapStatus(s.cutterStatus),
        'mastertailorStatus': mapStatus(s.masterStatus),
        'stitchingStatus': mapStatus(s.stichingStatus),
        'QCStatus': mapStatus(s.qcStatus),
        'deliveryStatus': mapStatus(s.deliveryStatus),
      };
    }

    useEffect(() {
      debugPrint('[SOCKET] Attempting connect: channel=designer_order_update, orderId=$orderId, orderType=$orderType');
      if (!socket.isConnected()) socket.connect();
      // Prime qos from API status so blink works even before first socket payload
      try {
        if (lastQos.value == null && status != null) {
          lastQos.value = statusToQos();
        }
      } catch (_) {}
      // onAny debug
      socket.onAny((event, data) {
        debugPrint('[SOCKET][ANY] $event');
        if (event == 'designer_order_update') {
          try {
            final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
            debugPrint('[SOCKET] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}');
            if (payload['quickOrderStatus'] is Map<String, dynamic>) {
              lastQos.value = (payload['quickOrderStatus'] as Map<String, dynamic>);
              final qos = payload['quickOrderStatus'] as Map<String, dynamic>;
              // Update liveStatus so media lists reflect latest socket data instantly
              try {
                liveStatus.value = QuickOrderStatus.fromJson(qos);
              } catch (e) {
                debugPrint('[SOCKET] Failed to parse quickOrderStatus into model: $e');
              }
              final updated = List<int>.from(_orderStatus.value);
              final stepFor = (String pid) {
                int s = -1;
                bool completed(List<dynamic>? arr) => (arr ?? []).any(
                      (e) => e is Map && e['productId'] == pid && (e['status'] == 'Completed'),
                    );
                // Only progress on Completed status for each stage
                if (completed(qos['cutterStatus'])) s = 1;
                if (completed(qos['mastertailorStatus'])) s = s < 2 ? 2 : s;
                if (completed(qos['stitchingStatus'])) s = s < 3 ? 3 : s;
                if (completed(qos['QCStatus'])) s = s < 4 ? 4 : s;
                if (completed(qos['deliveryStatus'])) s = s < 5 ? 5 : s;
                return s;
              };

              for (int i = 0; i < products.length; i++) {
                final pid = products[i].id;
                if (pid != null) {
                  final step = stepFor(pid);
                  if (step >= 0) updated[i] = step;
                }
              }
              for (int a = 0; a < alteration.length; a++) {
                final pid = alteration[a].id;
                if (pid != null) {
                  final step = stepFor(pid);
                  final idx = products.length + a;
                  if (idx >= 0 && idx < updated.length && step >= 0) updated[idx] = step;
                }
              }
              // Persist to cache per product
              final login = context.read<GlobalDataCubit>().loginModel;
              final storeId = (login?.user?.storeId ?? login?.worker?.storeId) ?? '';
              final ordNum = orderNumber ?? '';
              for (int i = 0; i < products.length; i++) {
                final pid = products[i].id;
                if (pid != null && updated[i] >= 0) {
                  StepperStatusCache.saveStep(storeId: storeId, orderNumber: ordNum, productId: pid, step: updated[i]);
                }
              }
              for (int a = 0; a < alteration.length; a++) {
                final pid = alteration[a].id;
                final idx = products.length + a;
                if (pid != null && idx < updated.length && updated[idx] >= 0) {
                  StepperStatusCache.saveStep(storeId: storeId, orderNumber: ordNum, productId: pid, step: updated[idx]);
                }
              }
              _orderStatus.value = List<int>.from(updated);
              debugPrint('[SOCKET] updated local stepper indices (onAny): ${_orderStatus.value}');
            }
          } catch (e) {
            debugPrint('[SOCKET] onAny parse error: $e');
          }
        }
      });
      final login = context.read<GlobalDataCubit>().loginModel;
      final storeId = login?.user?.storeId ?? login?.worker?.storeId;
      final role = login?.user?.role ?? login?.worker?.role;
      socket.onConnect(() {
        debugPrint('[SOCKET] onConnect OK');
        if (storeId != null && role != null) {
          socket.emit('join-store', {
            'storeId': storeId,
            'role': role,
          });
          debugPrint('[SOCKET] emit join-store: storeId=$storeId role=$role');
        }
      });
      socket.onConnectError((err) {
        debugPrint('[SOCKET] onConnectError: $err');
      });
      return () => socket.dispose();
    }, [socket, orderNumber]);

    int computeStepFor(Map<String, dynamic> qos, String productId) {
      int s = -1;
      bool hasFor(List<dynamic>? arr) => (arr ?? []).any((e) => e is Map && e['productId'] == productId);
      // Progress if entry exists (InProgress or Completed). Higher steps override lower.
      if (hasFor(qos['cutterStatus'])) s = 1;
      if (hasFor(qos['mastertailorStatus'])) s = 2;
      if (hasFor(qos['stitchingStatus'])) s = 3;
      if (hasFor(qos['QCStatus'])) s = 4;
      if (hasFor(qos['deliveryStatus'])) s = 5;
      return s;
    }

    useEffect(() {
      final data = socketStream.data;
      if (data == null) return null;
      try {
        debugPrint('[SOCKET] designer_order_update received');
        final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
        debugPrint('[SOCKET] payload keys: ${payload.keys}');
        if (payload['quickOrderStatus'] is Map<String, dynamic>) {
          final qos = payload['quickOrderStatus'] as Map<String, dynamic>;
          // Update liveStatus so media lists reflect latest socket data instantly
          try {
            liveStatus.value = QuickOrderStatus.fromJson(qos);
          } catch (e) {
            debugPrint('[SOCKET] Failed to parse quickOrderStatus into model: $e');
          }
          debugPrint('[SOCKET] quickOrderStatus keys: ${qos.keys}');
          final updated = List<int>.from(_orderStatus.value);
          for (int i = 0; i < products.length; i++) {
            final pid = products[i].id;
            if (pid != null) {
              final step = computeStepFor(qos, pid);
              debugPrint('[SOCKET] productId=$pid computedStep=$step');
              if (step >= 0) updated[i] = step;
            }
          }
          for (int a = 0; a < alteration.length; a++) {
            final pid = alteration[a].id;
            if (pid != null) {
              final step = computeStepFor(qos, pid);
              final idx = products.length + a;
              if (idx >= 0 && idx < updated.length && step >= 0) updated[idx] = step;
            }
          }
          _orderStatus.value = updated;
          debugPrint('[SOCKET] updated local stepper indices: ${_orderStatus.value}');
        } else {
          debugPrint('[SOCKET] quickOrderStatus missing or invalid');
        }
      } catch (e) {
        debugPrint('[SOCKET] designer_order_update parse error: $e');
      }
      return null;
    }, [socketStream.data, products]);

    int currentStatus(String productId, int pIndex) {
      final local = _orderStatus.value.isEmpty ? -1 : _orderStatus.value[pIndex];
      int server = -1;
      if (status != null &&
          status!.cutterStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
        server = 1;
      }
      if (status != null &&
          status!.masterStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
        server = 2;
      }
      if (status != null &&
          status!.stichingStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
        server = 3;
      }
      if (status != null && status!.qcStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
        server = 4;
      }
      if (status != null &&
          status!.deliveryStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
        server = 5;
      }
      // Also reflect socket quickOrderStatus completions for this product
      try {
        final qos = lastQos.value;
        if (qos != null) {
          bool isCompletedIn(String key) {
            final arr = qos[key] as List?;
            if (arr == null) return false;
            return arr.any((e) => e is Map && e['productId'] == productId && e['status'] == 'Completed');
          }

          if (isCompletedIn('cutterStatus')) server = server < 1 ? 1 : server;
          if (isCompletedIn('mastertailorStatus')) server = server < 2 ? 2 : server;
          if (isCompletedIn('stitchingStatus')) server = server < 3 ? 3 : server;
          if (isCompletedIn('QCStatus')) server = server < 4 ? 4 : server;
          if (isCompletedIn('deliveryStatus')) server = server < 5 ? 5 : server;
        }
      } catch (_) {}
      // Do not auto-promote accepted (aligned) roles to completed; only Completed in status should advance
      // Prefer the higher of local (socket) vs server (API) so socket can advance immediately
      return local > server ? local : server;
    }

    int alterationcurrentStatus(String productId, int aIndex) {
      // map alteration indices after products
      final idx = products.length + aIndex;
      int _status =
          (_orderStatus.value.isEmpty || idx < 0 || idx >= _orderStatus.value.length) ? -1 : _orderStatus.value[idx];

      if (_status < 0 && status != null) {
        if (status!.masterStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
          _status = 1;
        }
        if (status!.stichingStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
          _status = 2;
        }
        if (status!.qcStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
          _status = 3;
        }
        if (status!.deliveryStatus?.any((e) => e.productId == productId && e.status == 'Completed') == true) {
          _status = 4;
        }
      }
      // Also reflect socket quickOrderStatus completions for alteration
      try {
        final qos = lastQos.value;
        if (qos != null) {
          bool isCompletedIn(String key) {
            final arr = qos[key] as List?;
            if (arr == null) return false;
            return arr.any((e) => e is Map && e['productId'] == productId && e['status'] == 'Completed');
          }

          if (isCompletedIn('mastertailorStatus')) _status = _status < 1 ? 1 : _status;
          if (isCompletedIn('stitchingStatus')) _status = _status < 2 ? 2 : _status;
          if (isCompletedIn('QCStatus')) _status = _status < 3 ? 3 : _status;
          if (isCompletedIn('deliveryStatus')) _status = _status < 4 ? 4 : _status;
        }
      } catch (_) {}
      // Do not auto-promote accepted (aligned) roles for alteration either
      // Ensure the first step (Order) appears green immediately after alteration order is created
      if (_status < 0) {
        _status = 0;
      }
      return _status;
    }

    String assignyName(String type, String productID, int currentStep) {
      final defaultWorker = context.read<GlobalDataCubit>().loginModel!.user!.name!;
      // Prefer live (socket) status, fallback to initial API status
      final eff = liveStatus.value ?? status;
      if (eff == null) return '...';

      switch (type) {
        case 'cutter':
          if (eff.cutterStatus != null && eff.cutterStatus!.isNotEmpty) {
            final name = eff.cutterStatus!.where((e) => e.productId == productID).firstOrNull?.workerName;
            if (name != null && name.isNotEmpty) return name;
          }
          // Fallback to aligned worker only if accepted (alignedStatus == true)
          final _aligned = eff.aligned
              ?.where((a) => a.productId == productID && (a.alignedTo?.toLowerCase() == 'cutter'))
              .firstOrNull;
          if ((_aligned?.alignedStatus ?? false) && (_aligned?.workerName?.isNotEmpty ?? false)) {
            return _aligned!.workerName!;
          }
          return currentStep > 1 ? defaultWorker : '...';
        case 'mastertailor':
          if (eff.masterStatus != null && eff.masterStatus!.isNotEmpty) {
            final entry = eff.masterStatus!.where((e) => e.productId == productID).firstOrNull;
            final s = (entry?.status ?? '').toString();
            if ((s == 'InProgress' || s == 'Completed') && (entry?.workerName?.isNotEmpty ?? false)) {
              return entry!.workerName!;
            }
          }
          final alignedMaster = eff.aligned
              ?.where((a) => a.productId == productID && (a.alignedTo?.toLowerCase() == 'mastertailor'))
              .firstOrNull;
          if ((alignedMaster?.alignedStatus ?? false) && (alignedMaster?.workerName?.isNotEmpty ?? false)) {
            return alignedMaster!.workerName!;
          }
          return currentStep > 2 ? defaultWorker : '...';
        case 'stiching':
        case 'stitching':
          if (eff.stichingStatus != null && eff.stichingStatus!.isNotEmpty) {
            final entry = eff.stichingStatus!.where((e) => e.productId == productID).firstOrNull;
            final s = (entry?.status ?? '').toString();
            if ((s == 'InProgress' || s == 'Completed') && (entry?.workerName?.isNotEmpty ?? false)) {
              return entry!.workerName!;
            }
          }
          final alignedStitch = eff.aligned
              ?.where((a) =>
                  a.productId == productID &&
                  ((a.alignedTo?.toLowerCase() == 'stiching') || (a.alignedTo?.toLowerCase() == 'stitching')))
              .firstOrNull;
          if ((alignedStitch?.alignedStatus ?? false) && (alignedStitch?.workerName?.isNotEmpty ?? false)) {
            return alignedStitch!.workerName!;
          }
          return currentStep > 3 ? defaultWorker : '...';
        case 'qc':
          return (eff.qcStatus != null && eff.qcStatus!.isNotEmpty)
              ? (eff.qcStatus!.where((e) => e.productId == productID).firstOrNull?.workerName ?? defaultWorker)
              : (currentStep > 4 ? defaultWorker : '...');
        case 'delivery':
          return (eff.deliveryStatus != null && eff.deliveryStatus!.isNotEmpty)
              ? (eff.deliveryStatus!.where((e) => e.productId == productID).firstOrNull?.workerName ?? defaultWorker)
              : (currentStep > 5 ? defaultWorker : '...');
        default:
          return '...';
      }
    }

    // Strict variant for alteration: do not use aligned fallback or default store name.
    String assignyNameStrict(String type, String productID) {
      final eff = liveStatus.value ?? status;
      if (eff == null) return '...';
      switch (type.toLowerCase()) {
        case 'mastertailor':
          if (eff.masterStatus != null && eff.masterStatus!.isNotEmpty) {
            final entry = eff.masterStatus!.where((e) => e.productId == productID).firstOrNull;
            final s = (entry?.status ?? '').toString();
            if ((s == 'InProgress' || s == 'Completed') && (entry?.workerName?.isNotEmpty ?? false)) {
              return entry!.workerName!;
            }
          }
          return '...';
        case 'stiching':
        case 'stitching':
          if (eff.stichingStatus != null && eff.stichingStatus!.isNotEmpty) {
            final entry = eff.stichingStatus!.where((e) => e.productId == productID).firstOrNull;
            final s = (entry?.status ?? '').toString();
            if ((s == 'InProgress' || s == 'Completed') && (entry?.workerName?.isNotEmpty ?? false)) {
              return entry!.workerName!;
            }
          }
          return '...';
        case 'qc':
          if (eff.qcStatus != null && eff.qcStatus!.isNotEmpty) {
            final entry = eff.qcStatus!.where((e) => e.productId == productID).firstOrNull;
            if (entry?.workerName?.isNotEmpty ?? false) return entry!.workerName!;
          }
          return '...';
        case 'delivery':
          if (eff.deliveryStatus != null && eff.deliveryStatus!.isNotEmpty) {
            final entry = eff.deliveryStatus!.where((e) => e.productId == productID).firstOrNull;
            if (entry?.workerName?.isNotEmpty ?? false) return entry!.workerName!;
          }
          return '...';
        default:
          return '...';
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Merge incoming orderStatus without clearing existing local progress
        if ((orderStatus?.isNotEmpty ?? false)) {
          final desiredLen = (products.length + alteration.length);
          if (_orderStatus.value.length != desiredLen) {
            _orderStatus.value = List<int>.filled(desiredLen, -1, growable: false);
          }
          final merged = List<int>.from(_orderStatus.value);
          for (int i = 0; i < desiredLen && i < (orderStatus?.length ?? 0); i++) {
            if (merged[i] < (orderStatus![i])) merged[i] = orderStatus![i];
          }
          _orderStatus.value = merged;
        }
      });
      return () {};
    }, [orderStatus, products.length, alteration.length]);

    // Resolve customer name reliably for steppers (handles alteration cases)
    final stepperCustomerName = billData?.customersSection?.firstOrNull?.customerName ?? (customerName ?? 'NA');

    return BlocConsumer<MyOrderBloc, MyOrderState>(
      bloc: orderBloc,
      listener: (context, state) {
        if (state is MyOrderPorductStatusChangedEvent && state.data.updatedOrder != null) {
          if (onStatusChange != null) {
            onStatusChange!(state.data);
          }
        }
      },
      builder: (context, state) {
        return HookBuilder(builder: (context) {
          return Container(
            width: double.infinity,
            alignment: Alignment.topLeft,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                products.isNotEmpty
                    ? AnimatedList(
                        initialItemCount: products.length,
                        padding: EdgeInsets.zero,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, i, animation) {
                          return SizeTransition(
                            axis: Axis.vertical,
                            sizeFactor: animation,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
                              margin: EdgeInsets.only(bottom: 20.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Color.fromARGB(246, 201, 3, 208), width: 0.5.w),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableImage(
                                        fullScreen: true,
                                        reusableImageType: ReusableImageType.Network,
                                        imageUrl: (products[i].fabricImage != null && products[i].fabricImage != 'null')
                                            ? (products[i].fabricImage ?? products[i].customerOwnFabricImage)
                                            : (products[i].customerOwnFabricImage ?? ''),
                                        height: tablet.value ? 120.h : 99.w,
                                        width: tablet.value ? 120.h : 99.w,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      SizedBox(
                                        width: tablet.value ? 20.w : 10.w,
                                      ),
                                      Expanded(
                                        flex: 7,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Color(0xffffab07),
                                                borderRadius: BorderRadius.circular(10.r),
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: tablet.value ? 16.w : 8.w,
                                                  vertical: tablet.value ? 8.h : 4.h),
                                              child: Center(
                                                child: ReusableText(
                                                  textAlign: TextAlign.center,
                                                  text: products[i].name,
                                                  fontSize: products[i].name!.length > 8
                                                      ? (tablet.value ? 16.sp : 12.sp)
                                                      : (tablet.value ? 17.sp : 13.sp),
                                                  color: Colors.white,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 9.h,
                                            ),
                                            ReusableText(
                                              textAlign: TextAlign.center,
                                              text: 'P ID: $orderNumber/${i + 1}',
                                              color: AppColor.black,
                                              fontSize: tablet.value ? 16.sp : 13.sp,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: AppFont.poppins,
                                              textDecoration: TextDecoration.underline,
                                              decorationColor: Color(0xff000000),
                                              decorationStyle: TextDecorationStyle.solid,
                                              decorationThickness: 1.5.w,
                                            ),
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                            ReusableText(
                                              text: 'Fabric Name: ${products[i].fabricName}',
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              maxLines: 2,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            ReusableText(
                                              text: 'Fabric Material: ${products[i].fabricMaterial}',
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              maxLines: 2,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                ReusableText(
                                                  text: "Fabric Quantity:",
                                                  maxLines: 1,
                                                  fontSize: tablet.value ? 16.sp : 12.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(width: 5.w),
                                                Expanded(
                                                  child: ReusableText(
                                                    text: "${products[i].fabricQuantity}/${products[i].quantityType}",
                                                    maxLines: 1,
                                                    fontSize: tablet.value ? 16.sp : 12.sp,
                                                    fontFamily: AppFont.poppins,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(width: 6.w),
                                                GestureDetector(
                                                  onTap: () {
                                                    final orderNum = orderNumber ?? '';
                                                    final uiPid = 'D${orderNum.split('/').firstOrNull ?? orderNum}/${products[i].fabDashNumber ?? '0F'}' '/${(i + 1)}';
                                                    final pid = products[i].id ?? '';
                                                    final customer = customerName ?? '';
                                                    // Fire-and-forget: create QR on server for audit/tracking
                                                    BlocProvider.of<QuickOrderBloc>(context)
                                                        .add(QuickOrderProductQrEvent(
                                                      orderNumber: orderNum,
                                                      productId: pid,
                                                      orderId: orderId ?? '',
                                                      productName: products[i].name,
                                                      quantity: products[i].fabricQuantity?.toString(),
                                                      fabricImage:
                                                          products[i].fabricImage ?? products[i].customerOwnFabricImage,
                                                      qrflag: 'admin',
                                                      createdTime: DateTime.now(),
                                                      fabricName: products[i].fabricName,
                                                      fabricMaterial: products[i].fabricMaterial,
                                                      unit: products[i].quantityType,
                                                      pId: '$orderNum/${i + 1}',
                                                      deliveryDate: billData?.coastSection?.firstOrNull?.deliveryDate,
                                                    ));
                                                    FixedQRCodeGenerator.showFixedOrderQRDialog(
                                                      context: context,
                                                      orderNumber: orderNum,
                                                      productId: pid,
                                                      customerName: customer,
                                                      orderId: orderNum,
                                                      pId: uiPid,
                                                      onDownloaded: () {
                                                        // Advance cutter to step 1 on download
                                                        try {
                                                          final login = context.read<GlobalDataCubit>().loginModel;
                                                          final storeId =
                                                              (login?.user?.storeId ?? login?.worker?.storeId) ?? '';
                                                          final cutterName =
                                                              login?.user?.name ?? login?.worker?.name ?? '';
                                                          final ordNum = orderNum;
                                                          // Update local stepper state
                                                          final idx = i;
                                                          final updated = List<int>.from(_orderStatus.value);
                                                          if (idx >= 0 && idx < updated.length && updated[idx] < 1) {
                                                            updated[idx] = 1;
                                                            _orderStatus.value = updated;
                                                          }
                                                          // Persist to cache
                                                          StepperStatusCache.saveStep(
                                                              storeId: storeId,
                                                              orderNumber: ordNum,
                                                              productId: pid,
                                                              step: 1);
                                                          // Trigger same flow as status edit by dispatching cutting done
                                                          orderBloc.add(MyOrderProductStatusChangeEvent(
                                                            productId: products[i].id,
                                                            isCuttingDone: true,
                                                            fabricDashNumber: products[i].fabDashNumber,
                                                            fabricQuantity: products[i].fabricQuantity,
                                                            id: orderId,
                                                            role: 'cutter',
                                                          ));
                                                          // Update name on stepper immediately for cutter
                                                          try {
                                                            // Add aligned entry locally to show name until socket confirms
                                                            lastQos.value = {
                                                              ...(lastQos.value ?? {}),
                                                              'aligned': [
                                                                ...(((lastQos.value ?? {})['aligned'] as List?) ?? []),
                                                                {
                                                                  'productId': pid,
                                                                  'alignedTo': 'cutter',
                                                                  'workerName': cutterName,
                                                                  'alignedStatus': true,
                                                                }
                                                              ]
                                                            };
                                                          } catch (_) {}
                                                        } catch (_) {}
                                                      },
                                                    );
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(width: 1.w, color: AppColor.pinkButton),
                                                      shape: BoxShape.circle,
                                                      color: Colors.white,
                                                    ),
                                                    width: tablet.value ? 26.w : 22.w,
                                                    height: tablet.value ? 26.w : 22.w,
                                                    alignment: Alignment.center,
                                                    child: Icon(
                                                      Icons.qr_code,
                                                      size: tablet.value ? 16.sp : 14.sp,
                                                      color: AppColor.pinkButton,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 8.h,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: "Order Date- ${orderDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff8C8C8C),
                                          ),
                                          ReusableText(
                                            text: "Delivery Date- ${deliveryDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xffC80404),
                                          ),
                                        ],
                                      ),
                                      !hideEdit
                                          ? ReusableButton(
                                              onPressed: () {
                                                editStatus(context, currentStatus(products[i].id!, i), (selectedStep) {
                                                  context.pop();
                                                  orderBloc.add(MyOrderProductStatusChangeEvent(
                                                    productId: products[i].id,
                                                    isCuttingDone: currentStatus(products[i].id!, i) >= 1,
                                                    fabricDashNumber: products[i].fabDashNumber,
                                                    fabricQuantity: products[i].fabricQuantity,
                                                    id: orderId,
                                                    role: selectedStep.toLowerCase().replaceAll(" ", "") != "qc"
                                                        ? selectedStep.toLowerCase().replaceAll(" ", "") == "delivered"
                                                            ? "delivery"
                                                            : (selectedStep.toLowerCase().replaceAll(" ", "") == 'cutting' ? 'cutter' : selectedStep.toLowerCase().replaceAll(" ", ""))
                                                        : "QC",
                                                  ));
                                                });
                                              },
                                              text: "Edit Status",
                                              fontSize: tablet.value ? 18.sp : 14.sp,
                                              isLoading: state is MyOrderPorductStatusChangingState,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                              textColor: Color(0xffF603D0),
                                              buttonBackgroundColor: Colors.white,
                                              borderSideColor: Color(0xffF603D0),
                                              hight: tablet.value ? 44.h : 34.h,
                                              width: tablet.value ? 129.w : 109.w,
                                              borderRadius: 12.r,
                                            )
                                          : SizedBox(
                                              height: tablet.value ? 44.h : 34.h,
                                              width: tablet.value ? 129.w : 109.w,
                                            ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Dash(
                                    dashColor: Color(0xffCBCBCB),
                                    dashLength: 4.w,
                                    dashThickness: 1.h,
                                    dashGap: 2.w,
                                    length: tablet.value ? 550.w : 290.w,
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  AnimatedStepper(
                                    width: double.maxFinite,
                                    lineWidth: 5.5.w,
                                    stepCompleteColor: Colors.green,
                                    currentStepColor: Color(0xffEEEDED),
                                    inactiveColor: Color(0xffEEEDED),
                                    key: ValueKey('myStepper_${i}_${products[i].id}'),
                                    curStep: currentStatus(products[i].id!, i),
                                    blinkIndexOverride: (() {
                                      // Blink for any role that has accepted (alignedStatus == true) but not yet completed
                                      final qos = lastQos.value ?? statusToQos();
                                      if (qos.isNotEmpty) {
                                        final aligned = (qos['aligned'] as List?)?.cast<dynamic>().firstWhere(
                                              (e) => (e is Map) && e['productId'] == products[i].id,
                                              orElse: () => null,
                                            ) as Map?;
                                        final alignedTo = aligned?['alignedTo']?.toString().toLowerCase();
                                        final alignedStatusTrue = aligned?['alignedStatus'] == true;
                                        final alignedStatusFalseOrNull =
                                            aligned?['alignedStatus'] == false || aligned?['alignedStatus'] == null;

                                        bool isCompletedIn(List<dynamic>? list) => (list ?? []).any(
                                              (e) =>
                                                  e is Map &&
                                                  e['productId'] == products[i].id &&
                                                  e['status'] == 'Completed',
                                            );

                                        int? stepForRole(String? role) {
                                          switch (role) {
                                            case 'cutter':
                                              return !isCompletedIn(qos['cutterStatus']) ? 1 : null;
                                            case 'mastertailor':
                                              return !isCompletedIn(qos['mastertailorStatus']) ? 2 : null;
                                            case 'stiching':
                                            case 'stitching':
                                              return !isCompletedIn(qos['stitchingStatus']) ? 3 : null;
                                            case 'trims':
                                              return 4; // Trims step index in this stepper sequence
                                            case 'qc':
                                              return !isCompletedIn(qos['QCStatus']) ? 4 : null;
                                            case 'delivery':
                                              return !isCompletedIn(qos['deliveryStatus']) ? 5 : null;
                                          }
                                          return null;
                                        }

                                        // Blink when accepted/pending before completion: treat false/null as waiting
                                        final bool shouldBlinkForRole = alignedStatusFalseOrNull || alignedStatusTrue;
                                        final idx = shouldBlinkForRole ? stepForRole(alignedTo) : null;
                                        debugPrint(
                                            '[SOCKET][BLINK] pid=${products[i].id} alignedTo=$alignedTo alignedStatusTrue=$alignedStatusTrue blinkIndex=$idx');
                                        if (idx != null) return idx;
                                      }
                                      return null;
                                    })(),
                                    stepList: [
                                      OrderStepModel(stepName: 'Order', stepAssignedto: '$stepperCustomerName'),
                                      OrderStepModel(
                                          stepName: 'Cutting',
                                          stepAssignedto: assignyName(
                                              'cutter', products[i].id!, currentStatus(products[i].id!, i))),
                                      OrderStepModel(
                                          stepName: 'Master',
                                          stepAssignedto: assignyName(
                                              'mastertailor', products[i].id!, currentStatus(products[i].id!, i))),
                                      OrderStepModel(
                                          stepName: 'Stitching',
                                          stepAssignedto: assignyName(
                                              'stiching', products[i].id!, currentStatus(products[i].id!, i))),
                                      OrderStepModel(
                                          stepName: 'QC',
                                          stepAssignedto:
                                              assignyName('qc', products[i].id!, currentStatus(products[i].id!, i))),
                                      OrderStepModel(
                                          stepName: 'Delivered',
                                          stepAssignedto: assignyName(
                                              'delivery', products[i].id!, currentStatus(products[i].id!, i))),
                                    ],
                                    onStepTap: (stepIndex, step) {
                                      // Prefer liveStatus (socket) if available, else fallback to initial status
                                      final effectiveStatus = liveStatus.value ?? status;
                                      if (step.stepName == 'Master') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        // Extract all media from master status entries for this product
                                        if (effectiveStatus?.masterStatus != null &&
                                            (effectiveStatus?.masterStatus?.isNotEmpty ?? false)) {
                                          final entries = effectiveStatus!.masterStatus!
                                              .where((e) => e.productId == products[i].id)
                                              .toList();

                                          for (final entry in entries) {
                                            final log = entry.workerLog;
                                            // Use allPhotos and allVideos if available, otherwise fallback to parseMediaUrls
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                              debugPrint("Master: Using allPhotos: ${log.allPhotos}");
                                            } else {
                                              final photoUrls = parseMediaUrls(log?.workPhoto);
                                              photos.addAll(photoUrls);
                                              debugPrint("Master: Using parseMediaUrls for photos: $photoUrls");
                                            }

                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                              debugPrint("Master: Using allVideos: ${log.allVideos}");
                                            } else {
                                              final videoUrls = parseMediaUrls(log?.workVideo);
                                              videos.addAll(videoUrls);
                                              debugPrint("Master: Using parseMediaUrls for videos: $videoUrls");
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          // Cross-role fallback: sometimes logs land under other roles
                                          final allArrays = [
                                            effectiveStatus?.cutterStatus ?? [],
                                            effectiveStatus?.stichingStatus ?? [],
                                            effectiveStatus?.qcStatus ?? [],
                                            effectiveStatus?.deliveryStatus ?? [],
                                          ];
                                          for (final arr in allArrays) {
                                            for (final entry in arr) {
                                              if (entry.productId == products[i].id) {
                                                final log = entry.workerLog;
                                                photos.addAll(log?.allPhotos ?? parseMediaUrls(log?.workPhoto));
                                                videos.addAll(log?.allVideos ?? parseMediaUrls(log?.workVideo));
                                              }
                                            }
                                          }
                                          if (photos.isEmpty && videos.isEmpty) {
                                            ReusableSnackbar(message: 'No media found', isDefault: false)
                                                .showSnackMessage();
                                            return;
                                          }
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Master Tailor Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      } else if (step.stepName == 'Cutting') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        // Extract all media from cutting status entries for this product
                                        if (effectiveStatus?.cutterStatus != null &&
                                            (effectiveStatus?.cutterStatus?.isNotEmpty ?? false)) {
                                          final entries = effectiveStatus!.cutterStatus!
                                              .where((e) => e.productId == products[i].id)
                                              .toList();

                                          for (final entry in entries) {
                                            final log = entry.workerLog;
                                            // Use allPhotos and allVideos if available, otherwise fallback to parseMediaUrls
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                              debugPrint("Cutting: Using allPhotos: ${log.allPhotos}");
                                            } else {
                                              final photoUrls = parseMediaUrls(log?.workPhoto);
                                              photos.addAll(photoUrls);
                                              debugPrint("Cutting: Using parseMediaUrls for photos: $photoUrls");
                                            }

                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                              debugPrint("Cutting: Using allVideos: ${log.allVideos}");
                                            } else {
                                              final videoUrls = parseMediaUrls(log?.workVideo);
                                              videos.addAll(videoUrls);
                                              debugPrint("Cutting: Using parseMediaUrls for videos: $videoUrls");
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          // Cross-role fallback: sometimes logs land under other roles
                                          final allArrays = [
                                            effectiveStatus?.cutterStatus ?? [],
                                            effectiveStatus?.masterStatus ?? [],
                                            effectiveStatus?.qcStatus ?? [],
                                            effectiveStatus?.deliveryStatus ?? [],
                                          ];
                                          for (final arr in allArrays) {
                                            for (final entry in arr) {
                                              if (entry.productId == products[i].id) {
                                                final log = entry.workerLog;
                                                photos.addAll(log?.allPhotos ?? parseMediaUrls(log?.workPhoto));
                                                videos.addAll(log?.allVideos ?? parseMediaUrls(log?.workVideo));
                                              }
                                            }
                                          }
                                          if (photos.isEmpty && videos.isEmpty) {
                                            ReusableSnackbar(message: 'No media found', isDefault: false)
                                                .showSnackMessage();
                                            return;
                                          }
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Cutting Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      } else if (step.stepName == 'Stitching') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        // Extract all media from stitching status entries for this product
                                        if (effectiveStatus?.stichingStatus != null &&
                                            (effectiveStatus?.stichingStatus?.isNotEmpty ?? false)) {
                                          final entries = effectiveStatus!.stichingStatus!
                                              .where((e) => e.productId == products[i].id)
                                              .toList();

                                          for (final entry in entries) {
                                            final log = entry.workerLog;
                                            // Use allPhotos and allVideos if available, otherwise fallback to parseMediaUrls
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                              debugPrint("Stitching: Using allPhotos: ${log.allPhotos}");
                                            } else {
                                              final photoUrls = parseMediaUrls(log?.workPhoto);
                                              photos.addAll(photoUrls);
                                              debugPrint("Stitching: Using parseMediaUrls for photos: $photoUrls");
                                            }

                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                              debugPrint("Stitching: Using allVideos: ${log.allVideos}");
                                            } else {
                                              final videoUrls = parseMediaUrls(log?.workVideo);
                                              videos.addAll(videoUrls);
                                              debugPrint("Stitching: Using parseMediaUrls for videos: $videoUrls");
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          // Cross-role fallback for alteration (media might be logged under other roles)
                                          final allArrays = [
                                            effectiveStatus?.cutterStatus ?? [],
                                            effectiveStatus?.stichingStatus ?? [],
                                            effectiveStatus?.qcStatus ?? [],
                                            effectiveStatus?.deliveryStatus ?? [],
                                          ];
                                          for (final arr in allArrays) {
                                            for (final entry in arr) {
                                              if (entry.productId == products[i].id) {
                                                final log = entry.workerLog;
                                                photos.addAll(log?.allPhotos ?? parseMediaUrls(log?.workPhoto));
                                                videos.addAll(log?.allVideos ?? parseMediaUrls(log?.workVideo));
                                              }
                                            }
                                          }
                                          if (photos.isEmpty && videos.isEmpty) {
                                            ReusableSnackbar(message: 'No media found', isDefault: false)
                                                .showSnackMessage();
                                            return;
                                          }
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Stitching Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      } else if (step.stepName == 'QC') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        // Extract all media from QC status entries for this product
                                        if (status?.qcStatus != null && status!.qcStatus!.isNotEmpty) {
                                          final entries =
                                              status!.qcStatus!.where((e) => e.productId == products[i].id).toList();

                                          for (final entry in entries) {
                                            final log = entry.workerLog;
                                            // Use allPhotos and allVideos if available, otherwise fallback to parseMediaUrls
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                              debugPrint("QC: Using allPhotos: ${log.allPhotos}");
                                            } else {
                                              final photoUrls = parseMediaUrls(log?.workPhoto);
                                              photos.addAll(photoUrls);
                                              debugPrint("QC: Using parseMediaUrls for photos: $photoUrls");
                                            }

                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                              debugPrint("QC: Using allVideos: ${log.allVideos}");
                                            } else {
                                              final videoUrls = parseMediaUrls(log?.workVideo);
                                              videos.addAll(videoUrls);
                                              debugPrint("QC: Using parseMediaUrls for videos: $videoUrls");
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          // Cross-role fallback for alteration
                                          final allArrays = [
                                            effectiveStatus?.cutterStatus ?? [],
                                            effectiveStatus?.masterStatus ?? [],
                                            effectiveStatus?.qcStatus ?? [],
                                            effectiveStatus?.deliveryStatus ?? [],
                                          ];
                                          for (final arr in allArrays) {
                                            for (final entry in arr) {
                                              if (entry.productId == products[i].id) {
                                                final log = entry.workerLog;
                                                photos.addAll(log?.allPhotos ?? parseMediaUrls(log?.workPhoto));
                                                videos.addAll(log?.allVideos ?? parseMediaUrls(log?.workVideo));
                                              }
                                            }
                                          }
                                          if (photos.isEmpty && videos.isEmpty) {
                                            ReusableSnackbar(message: 'No media found', isDefault: false)
                                                .showSnackMessage();
                                            return;
                                          }
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Quality Control Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      } else if (step.stepName == 'Delivered') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        // Extract all media from delivery status entries for this product
                                        if (status?.deliveryStatus != null && status!.deliveryStatus!.isNotEmpty) {
                                          final entries = status!.deliveryStatus!
                                              .where((e) => e.productId == products[i].id)
                                              .toList();

                                          for (final entry in entries) {
                                            final log = entry.workerLog;
                                            // Use allPhotos and allVideos if available, otherwise fallback to parseMediaUrls
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                              debugPrint("Delivery: Using allPhotos: ${log.allPhotos}");
                                            } else {
                                              final photoUrls = parseMediaUrls(log?.workPhoto);
                                              photos.addAll(photoUrls);
                                              debugPrint("Delivery: Using parseMediaUrls for photos: $photoUrls");
                                            }

                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                              debugPrint("Delivery: Using allVideos: ${log.allVideos}");
                                            } else {
                                              final videoUrls = parseMediaUrls(log?.workVideo);
                                              videos.addAll(videoUrls);
                                              debugPrint("Delivery: Using parseMediaUrls for videos: $videoUrls");
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          ReusableSnackbar(message: 'No media found', isDefault: false)
                                              .showSnackMessage();
                                          return;
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Delivery Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      }
                                    },
                                  ),
                                  SizedBox(
                                    height: tablet.value ? 20.h : 10.h,
                                  ),
                                  Wrap(
                                    crossAxisAlignment: WrapCrossAlignment.start,
                                    runAlignment: WrapAlignment.spaceEvenly,
                                    alignment: WrapAlignment.spaceBetween,
                                    direction: Axis.horizontal,
                                    verticalDirection: VerticalDirection.down,
                                    runSpacing: 10.w,
                                    spacing: 5.w,
                                    children: [
                                      ShrinkButton(
                                        onPressed: () {
                                          showFabricPopup(
                                            context,
                                            fabricImage: ((products[i].fabricImage != null &&
                                                        products[i].fabricImage != 'null')
                                                    ? (products[i].fabricImage ?? products[i].customerOwnFabricImage)
                                                    : (products[i].customerOwnFabricImage ?? '')) ??
                                                '',
                                            fabricMaterial: products[i].fabricMaterial ?? '',
                                            fabricName: products[i].fabricName ?? '',
                                          );
                                        },
                                        child: Container(
                                          width: orderType == 'Online' ? 90.w : 140.w,
                                          padding: EdgeInsets.all(11.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9.r),
                                            border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: "Fabric",
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ),
                                      ),
                                      ShrinkButton(
                                        onPressed: () {
                                          showStyleBottomSheet(context, styles: products[i].categories ?? []);
                                        },
                                        child: Container(
                                          width: orderType == 'Online'
                                              ? (tablet.value ? 120.w : 90.w)
                                              : (tablet.value ? 180.w : 140.w),
                                          padding: EdgeInsets.all(11.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9.r),
                                            border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: "Style",
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ),
                                      ),
                                      orderType == 'Online'
                                          ? ShrinkButton(
                                              onPressed: () {
                                                debugPrint('ContrastData->${contrast}');
                                                showContrastPopup(context,
                                                    contrast: contrast.isNotEmpty
                                                        ? (contrast
                                                                .where((e) => e.productId == products[i].id)
                                                                .firstOrNull
                                                                ?.onlineContrasts ??
                                                            [])
                                                        : []);
                                              },
                                              child: Container(
                                                width: tablet.value ? 120.w : 90.w,
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(9.r),
                                                  border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                                ),
                                                child: Center(
                                                  child: ReusableText(
                                                    text: "Contrast",
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColor.pinkButton,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : SizedBox.shrink(),
                                      ShrinkButton(
                                        onPressed: () {
                                          showMeasurementBottomSheet(
                                            context,
                                            measurements: measurments.isNotEmpty
                                                ? (measurments[0].products != null &&
                                                        measurments[0].products!.isNotEmpty
                                                    ? (measurments[0]
                                                            .products!
                                                            .where((e) => e.productId == products[i].id)
                                                            .firstOrNull
                                                            ?.mesurments ??
                                                        [])
                                                    : [])
                                                : [],
                                            readymadePref: measurments.isNotEmpty
                                                ? (measurments[0].products != null &&
                                                        measurments[0].products!.isNotEmpty
                                                    ? measurments[0]
                                                            .products!
                                                            .where((e) => e.productId == products[i].id)
                                                            .firstOrNull
                                                            ?.measurmentSizePreference ??
                                                        ''
                                                    : '')
                                                : '',
                                            voiceNote: measurments.isNotEmpty
                                                ? (measurments[0].products != null &&
                                                        measurments[0].products!.isNotEmpty
                                                    ? measurments[0]
                                                            .products!
                                                            .where((e) => e.productId == products[i].id)
                                                            .firstOrNull
                                                            ?.measurmentVoiceRecording ??
                                                        []
                                                    : [])
                                                : [],
                                          );
                                        },
                                        child: Container(
                                          width: tablet.value ? 190.w : 140.w,
                                          padding: EdgeInsets.all(11.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9.r),
                                            border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: "Measurement",
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ),
                                      ),
                                      ShrinkButton(
                                        onPressed: () {
                                          showSpecialInstructionsBottomSheet(context,
                                              specialInstructions: specialInstruction.isNotEmpty
                                                  ? (specialInstruction[0].products != null &&
                                                          specialInstruction[0].products!.isNotEmpty
                                                      ? (specialInstruction[0]
                                                              .products!
                                                              .where((e) => e.productId == products[i].id)
                                                              .firstOrNull
                                                              ?.specialInstructions ??
                                                          [])
                                                      : [])
                                                  : []);
                                        },
                                        child: Container(
                                          width: tablet.value ? 210.w : 160.w,
                                          padding: EdgeInsets.all(11.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9.r),
                                            border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: "Special Instruction",
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: alteration.isNotEmpty ? 10.h : 0,
                ),
                alteration.isNotEmpty
                    ? AnimatedList(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        initialItemCount: alteration.length,
                        itemBuilder: (context, aIndex, animation) {
                          ProductAlteration item = alteration[aIndex];
                          return SizeTransition(
                            axis: Axis.vertical,
                            sizeFactor: animation,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
                              margin: EdgeInsets.only(bottom: 20.h),
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Color.fromARGB(246, 201, 3, 208), width: 0.5.w),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: tablet.value ? 320.w : 220.w,
                                    height: 38.h,
                                    decoration: BoxDecoration(
                                        color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    child: Center(
                                      child: ReusableText(
                                        textAlign: TextAlign.center,
                                        text: "${item.name.toString().toTitleCase()}",
                                        maxLines: 1,
                                        fontSize: item.name!.length > 8
                                            ? (tablet.value ? 16.sp : 12.sp)
                                            : (tablet.value ? 17.sp : 13.sp),
                                        color: Colors.white,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      item.categories != null &&
                                              item.categories!.isNotEmpty &&
                                              item.categories!.first.alteration != null &&
                                              item.categories!.first.alteration!.isNotEmpty &&
                                              item.categories!.first.alteration!.firstOrNull!.alterationFrontImage !=
                                                  null &&
                                              item.categories!.first.alteration!.firstOrNull!.alterationFrontImage!
                                                  .isNotEmpty
                                          ? Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    ReusableText(
                                                      text: 'Front',
                                                      fontSize: tablet.value ? 20.sp : 16.sp,
                                                      textAlign: TextAlign.start,
                                                      fontFamily: AppFont.poppins,
                                                      fontWeight: FontWeight.w600,
                                                      maxLines: 1,
                                                    ),
                                                    SizedBox(
                                                      height: 5.h,
                                                    ),
                                                    ReusableImage(
                                                      imageUrl: item.categories!.first.alteration!.firstOrNull!
                                                          .alterationFrontImage![0],
                                                      boxFit: BoxFit.cover,
                                                      height: tablet.value ? 137.w : 97.w,
                                                      width: tablet.value ? 137.w : 97.w,
                                                      borderRadius: BorderRadius.circular(10.r),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.h,
                                                ),
                                                if (item.categories!.first.alteration!.firstOrNull!
                                                        .alterationFrontImage!.length >
                                                    1)
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        height: 27.h,
                                                      ),
                                                      ReusableImage(
                                                        imageUrl: item.categories!.first.alteration!.firstOrNull!
                                                            .alterationFrontImage![1],
                                                        boxFit: BoxFit.cover,
                                                        height: tablet.value ? 67.w : 47.w,
                                                        width: tablet.value ? 67.w : 47.w,
                                                        borderRadius: BorderRadius.circular(10.r),
                                                      ),
                                                      SizedBox(
                                                        width: 5.w,
                                                      ),
                                                      if (item.categories!.first.alteration!.firstOrNull!
                                                              .alterationFrontImage!.length >
                                                          2)
                                                        Stack(
                                                          children: [
                                                            ReusableImage(
                                                              imageUrl: item.categories!.first.alteration!.firstOrNull!
                                                                  .alterationFrontImage![2],
                                                              boxFit: BoxFit.cover,
                                                              height: tablet.value ? 67.w : 47.w,
                                                              width: tablet.value ? 67.w : 47.w,
                                                              borderRadius: BorderRadius.circular(10.r),
                                                            ),
                                                            if (item.categories!.first.alteration!.firstOrNull!
                                                                    .alterationFrontImage!.length >
                                                                3)
                                                              Container(
                                                                height: tablet.value ? 67.w : 47.w,
                                                                width: tablet.value ? 67.w : 47.w,
                                                                decoration: BoxDecoration(
                                                                  color: Colors.black.withValues(alpha: 0.5),
                                                                  borderRadius: BorderRadius.circular(10.r),
                                                                ),
                                                                child: Center(
                                                                  child: ReusableText(
                                                                    text:
                                                                        '+${item.categories!.first.alteration!.firstOrNull!.alterationFrontImage!.length - 3}',
                                                                    color: AppColor.white,
                                                                    fontWeight: FontWeight.w600,
                                                                    fontSize: tablet.value ? 20.sp : 16.sp,
                                                                  ),
                                                                ),
                                                              )
                                                          ],
                                                        ),
                                                    ],
                                                  ),
                                              ],
                                            )
                                          : SizedBox.shrink(),
                                      SizedBox(
                                        width: item.categories != null &&
                                                item.categories!.isNotEmpty &&
                                                item.categories!.first.alteration != null &&
                                                item.categories!.first.alteration!.isNotEmpty &&
                                                item.categories!.first.alteration!.firstOrNull!.alterationFrontImage !=
                                                    null &&
                                                item.categories!.first.alteration!.firstOrNull!.alterationFrontImage!
                                                    .isNotEmpty
                                            ? 10.w
                                            : 0,
                                      ),
                                      item.categories != null &&
                                              item.categories!.isNotEmpty &&
                                              item.categories!.first.alteration != null &&
                                              item.categories!.first.alteration!.isNotEmpty &&
                                              item.categories!.first.alteration!.firstOrNull!.alterationBackImage !=
                                                  null &&
                                              item.categories!.first.alteration!.firstOrNull!.alterationBackImage!
                                                  .isNotEmpty
                                          ? Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    ReusableText(
                                                      text: 'Back',
                                                      fontSize: tablet.value ? 20.sp : 16.sp,
                                                      textAlign: TextAlign.start,
                                                      fontFamily: AppFont.poppins,
                                                      fontWeight: FontWeight.w600,
                                                      maxLines: 1,
                                                    ),
                                                    SizedBox(
                                                      height: 5.h,
                                                    ),
                                                    ReusableImage(
                                                      imageUrl: item.categories!.first.alteration!.firstOrNull!
                                                          .alterationBackImage![0],
                                                      boxFit: BoxFit.cover,
                                                      height: tablet.value ? 137.w : 97.w,
                                                      width: tablet.value ? 137.w : 97.w,
                                                      borderRadius: BorderRadius.circular(10.r),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.h,
                                                ),
                                                if (item.categories!.first.alteration!.firstOrNull!.alterationBackImage!
                                                        .length >
                                                    1)
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        height: 27.h,
                                                      ),
                                                      ReusableImage(
                                                        imageUrl: item.categories!.first.alteration!.firstOrNull!
                                                            .alterationBackImage![1],
                                                        boxFit: BoxFit.cover,
                                                        height: tablet.value ? 67.w : 47.w,
                                                        width: tablet.value ? 67.w : 47.w,
                                                        borderRadius: BorderRadius.circular(10.r),
                                                      ),
                                                      SizedBox(
                                                        width: 5.w,
                                                      ),
                                                      if (item.categories!.first.alteration!.firstOrNull!
                                                              .alterationBackImage!.length >
                                                          2)
                                                        Stack(
                                                          children: [
                                                            ReusableImage(
                                                              imageUrl: item.categories!.first.alteration!.firstOrNull!
                                                                  .alterationBackImage![2],
                                                              boxFit: BoxFit.cover,
                                                              height: tablet.value ? 67.w : 47.w,
                                                              width: tablet.value ? 67.w : 47.w,
                                                              borderRadius: BorderRadius.circular(10.r),
                                                            ),
                                                            if (item.categories!.first.alteration!.firstOrNull!
                                                                    .alterationBackImage!.length >
                                                                3)
                                                              Container(
                                                                height: tablet.value ? 67.w : 47.w,
                                                                width: tablet.value ? 67.w : 47.w,
                                                                decoration: BoxDecoration(
                                                                  color: Colors.black.withValues(alpha: 0.5),
                                                                  borderRadius: BorderRadius.circular(10.r),
                                                                ),
                                                                child: Center(
                                                                  child: ReusableText(
                                                                    text:
                                                                        '+${item.categories!.first.alteration!.firstOrNull!.alterationBackImage!.length - 3}',
                                                                    color: AppColor.white,
                                                                    fontWeight: FontWeight.w600,
                                                                    fontSize: tablet.value ? 20.sp : 16.sp,
                                                                  ),
                                                                ),
                                                              )
                                                          ],
                                                        ),
                                                    ],
                                                  ),
                                              ],
                                            )
                                          : SizedBox.shrink(),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: "Order Date- ${orderDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff8C8C8C),
                                          ),
                                          ReusableText(
                                            text: "Delivery Date- ${deliveryDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xffC80404),
                                          ),
                                        ],
                                      ),
                                      !hideEdit
                                          ? ReusableButton(
                                              onPressed: () {
                                                editStatus(context, currentStatus(item.id!, aIndex), (selectedStep) {
                                                  context.pop();
                                                  orderBloc.add(MyOrderProductStatusChangeEvent(
                                                    productId: item.id,
                                                    id: orderId,
                                                    role: selectedStep.toLowerCase().replaceAll(" ", "") != "qc"
                                                        ? selectedStep.toLowerCase().replaceAll(" ", "") == "delivered"
                                                            ? "delivery"
                                                            : selectedStep.toLowerCase().replaceAll(" ", "")
                                                        : "QC",
                                                  ));
                                                });
                                              },
                                              text: "Edit Status",
                                              fontSize: tablet.value ? 18.sp : 14.sp,
                                              isLoading: state is MyOrderPorductStatusChangingState,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                              textColor: Color(0xffF603D0),
                                              buttonBackgroundColor: Colors.white,
                                              borderSideColor: Color(0xffF603D0),
                                              hight: 34.h,
                                              width: tablet.value ? 150.w : 109.w,
                                              borderRadius: 12.r,
                                            )
                                          : SizedBox(
                                              height: 34.h,
                                              width: tablet.value ? 150.w : 109.w,
                                            ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Dash(
                                    dashColor: Color(0xffCBCBCB),
                                    dashLength: 4.w,
                                    dashThickness: tablet.value ? 2.h : 1.h,
                                    dashGap: 2.w,
                                    length: tablet.value ? 550.w : 290.w,
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  AnimatedStepper(
                                    width: double.maxFinite,
                                    lineWidth: 5.5,
                                    stepCompleteColor: Colors.green,
                                    currentStepColor: Color(0xffEEEDED),
                                    inactiveColor: Color(0xffEEEDED),
                                    key: ValueKey('myStepper_alt_${aIndex}_${item.id}'),
                                    curStep: alterationcurrentStatus(item.id!, (products.length + aIndex)),
                                    blinkIndexOverride: (() {
                                      final qos = lastQos.value ?? statusToQos();
                                      if (qos.isNotEmpty) {
                                        final aligned = (qos['aligned'] as List?)?.cast<dynamic>().firstWhere(
                                              (e) => (e is Map) && e['productId'] == item.id,
                                              orElse: () => null,
                                            ) as Map?;
                                        final alignedTo = aligned?['alignedTo']?.toString().toLowerCase();
                                        final alignedStatusTrue = aligned?['alignedStatus'] == true;
                                        final alignedStatusFalseOrNull =
                                            aligned?['alignedStatus'] == false || aligned?['alignedStatus'] == null;

                                        bool isCompletedIn(List<dynamic>? list) => (list ?? []).any(
                                              (e) =>
                                                  e is Map && e['productId'] == item.id && e['status'] == 'Completed',
                                            );

                                        int? stepForRole(String? role) {
                                          switch (role) {
                                            case 'mastertailor':
                                              return !isCompletedIn(qos['mastertailorStatus']) ? 1 : null;
                                            case 'stiching':
                                            case 'stitching':
                                              return !isCompletedIn(qos['stitchingStatus']) ? 2 : null;
                                            case 'trims':
                                              return 3; // Trims step index in alteration stepper sequence
                                            case 'qc':
                                              return !isCompletedIn(qos['QCStatus']) ? 3 : null;
                                            case 'delivery':
                                              return !isCompletedIn(qos['deliveryStatus']) ? 4 : null;
                                          }
                                          return null;
                                        }

                                        final bool shouldBlinkForRole = alignedStatusFalseOrNull || alignedStatusTrue;
                                        final idx = shouldBlinkForRole ? stepForRole(alignedTo) : null;
                                        if (idx != null) return idx;
                                      }
                                      return null;
                                    })(),
                                    stepList: [
                                      OrderStepModel(stepName: 'Order', stepAssignedto: '$stepperCustomerName'),
                                      OrderStepModel(
                                          stepName: 'Master',
                                          stepAssignedto: assignyNameStrict('mastertailor', item.id!)),
                                      OrderStepModel(
                                          stepName: 'Stitching',
                                          stepAssignedto: assignyNameStrict('stitching', item.id!)),
                                      OrderStepModel(stepName: 'QC', stepAssignedto: assignyNameStrict('qc', item.id!)),
                                      OrderStepModel(
                                          stepName: 'Delivered',
                                          stepAssignedto: assignyNameStrict('delivery', item.id!)),
                                    ],
                                    onStepTap: (stepIndex, step) {
                                      // Prefer live status from socket for media
                                      final effectiveStatus = liveStatus.value ?? status;
                                      if (step.stepName == 'Master') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        if (effectiveStatus?.masterStatus != null &&
                                            (effectiveStatus?.masterStatus?.isNotEmpty ?? false)) {
                                          // Build candidate productIds to increase robustness for alterations
                                          final qos = lastQos.value ?? statusToQos();
                                          final aligned = (qos['aligned'] as List?)?.cast<dynamic>().firstWhere(
                                                (e) => (e is Map) && e['productId'] == item.id,
                                                orElse: () => null,
                                              ) as Map?;
                                          final alignedPid = aligned?['productId']?.toString();
                                          final candidates = {
                                            item.id,
                                            effectiveStatus?.productAlterationID,
                                            effectiveStatus?.productID,
                                            alignedPid,
                                          }..removeWhere((e) => e == null || e.isEmpty);

                                          final list = effectiveStatus!.masterStatus!;
                                          final entries = list.where((e) => candidates.contains(e.productId)).toList();
                                          final source = entries.isNotEmpty ? entries : list;
                                          for (final entry in source) {
                                            final log = entry.workerLog;
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                            } else {
                                              photos.addAll(parseMediaUrls(log?.workPhoto));
                                            }
                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                            } else {
                                              videos.addAll(parseMediaUrls(log?.workVideo));
                                            }
                                          }
                                          // Fallback: if still empty, scan all master entries irrespective of product match
                                          if (photos.isEmpty && videos.isEmpty) {
                                            for (final entry in list) {
                                              final log = entry.workerLog;
                                              photos.addAll(log?.allPhotos ?? parseMediaUrls(log?.workPhoto));
                                              videos.addAll(log?.allVideos ?? parseMediaUrls(log?.workVideo));
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          ReusableSnackbar(message: 'No media found', isDefault: false)
                                              .showSnackMessage();
                                          return;
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Master Tailor Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      } else if (step.stepName == 'Stitching') {
                                        final List<String> photos = [];
                                        final List<String> videos = [];

                                        if (effectiveStatus?.stichingStatus != null &&
                                            (effectiveStatus?.stichingStatus?.isNotEmpty ?? false)) {
                                          final qos = lastQos.value ?? statusToQos();
                                          final aligned = (qos['aligned'] as List?)?.cast<dynamic>().firstWhere(
                                                (e) => (e is Map) && e['productId'] == item.id,
                                                orElse: () => null,
                                              ) as Map?;
                                          final alignedPid = aligned?['productId']?.toString();
                                          final candidates = {
                                            item.id,
                                            effectiveStatus?.productAlterationID,
                                            effectiveStatus?.productID,
                                            alignedPid,
                                          }..removeWhere((e) => e == null || e.isEmpty);

                                          final list = effectiveStatus!.stichingStatus!;
                                          final entries = list.where((e) => candidates.contains(e.productId)).toList();
                                          final source = entries.isNotEmpty ? entries : list;
                                          for (final entry in source) {
                                            final log = entry.workerLog;
                                            if (log?.allPhotos != null && log!.allPhotos!.isNotEmpty) {
                                              photos.addAll(log.allPhotos!);
                                            } else {
                                              photos.addAll(parseMediaUrls(log?.workPhoto));
                                            }
                                            if (log?.allVideos != null && log!.allVideos!.isNotEmpty) {
                                              videos.addAll(log.allVideos!);
                                            } else {
                                              videos.addAll(parseMediaUrls(log?.workVideo));
                                            }
                                          }
                                          // Fallback: if still empty, scan all stitching entries irrespective of product match
                                          if (photos.isEmpty && videos.isEmpty) {
                                            for (final entry in list) {
                                              final log = entry.workerLog;
                                              photos.addAll(log?.allPhotos ?? parseMediaUrls(log?.workPhoto));
                                              videos.addAll(log?.allVideos ?? parseMediaUrls(log?.workVideo));
                                            }
                                          }
                                        }

                                        if (photos.isEmpty && videos.isEmpty) {
                                          ReusableSnackbar(message: 'No media found', isDefault: false)
                                              .showSnackMessage();
                                          return;
                                        }

                                        showWorkerMediaBottomSheet(
                                          context,
                                          title: 'Stitching Media',
                                          photos: photos,
                                          videos: videos,
                                        );
                                      }
                                    },
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Wrap(
                                    crossAxisAlignment: WrapCrossAlignment.start,
                                    runAlignment: WrapAlignment.spaceEvenly,
                                    alignment: WrapAlignment.spaceBetween,
                                    direction: Axis.horizontal,
                                    verticalDirection: VerticalDirection.down,
                                    runSpacing: 10.w,
                                    spacing: 5.w,
                                    children: [
                                      ShrinkButton(
                                        onPressed: () {
                                          showMeasurementBottomSheet(
                                            context,
                                            measurements: measurmentsAlteration.isNotEmpty
                                                ? (measurmentsAlteration[0].products != null &&
                                                        measurmentsAlteration[0].products!.isNotEmpty
                                                    ? (measurmentsAlteration[0]
                                                            .products!
                                                            .where((e) => e.productId == item.id)
                                                            .firstOrNull
                                                            ?.mesurments ??
                                                        [])
                                                    : [])
                                                : [],
                                            readymadePref: measurmentsAlteration.isNotEmpty
                                                ? (measurmentsAlteration[0].products != null &&
                                                        measurmentsAlteration[0].products!.isNotEmpty
                                                    ? measurmentsAlteration[0]
                                                            .products!
                                                            .where((e) => e.productId == item.id)
                                                            .firstOrNull
                                                            ?.measurmentSizePreference ??
                                                        ''
                                                    : '')
                                                : '',
                                            voiceNote: measurmentsAlteration.isNotEmpty
                                                ? (measurmentsAlteration[0].products != null &&
                                                        measurmentsAlteration[0].products!.isNotEmpty
                                                    ? measurmentsAlteration[0]
                                                            .products!
                                                            .where((e) => e.productId == item.id)
                                                            .firstOrNull
                                                            ?.measurmentVoiceRecording ??
                                                        []
                                                    : [])
                                                : [],
                                          );
                                        },
                                        child: Container(
                                          width: orderType != 'Online'
                                              ? (tablet.value ? 160.w : 120.w)
                                              : MediaQuery.of(context).size.width,
                                          padding: EdgeInsets.all(11.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9.r),
                                            border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                          ),
                                          child: Center(
                                            child: ReusableText(
                                              text: "Measurement",
                                              fontSize: tablet.value ? 16.sp : 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ),
                                      ),
                                      orderType != 'Online'
                                          ? ShrinkButton(
                                              onPressed: () {
                                                showSpecialInstructionsBottomSheet(context,
                                                    specialInstructions: specialInstructionAlteration.isNotEmpty
                                                        ? (specialInstructionAlteration[0].products != null &&
                                                                specialInstructionAlteration[0].products!.isNotEmpty
                                                            ? (specialInstructionAlteration[0]
                                                                    .products!
                                                                    .where((e) => e.productId == item.id)
                                                                    .firstOrNull
                                                                    ?.specialInstructions ??
                                                                [])
                                                            : [])
                                                        : []);
                                              },
                                              child: Container(
                                                width: tablet.value ? 200.w : 160.w,
                                                padding: EdgeInsets.all(11.w),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(9.r),
                                                  border: Border.all(color: AppColor.pinkButton, width: 1.w),
                                                ),
                                                child: Center(
                                                  child: ReusableText(
                                                    text: "Special Instruction",
                                                    fontSize: tablet.value ? 16.sp : 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColor.pinkButton,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : SizedBox.shrink(),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: readyMade.isNotEmpty ? 10.h : 0,
                ),
                readyMade.isNotEmpty
                    ? AnimatedList(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        initialItemCount: readyMade.length,
                        itemBuilder: (context, i, animation) {
                          return SizeTransition(
                            axis: Axis.vertical,
                            sizeFactor: animation,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
                              margin: EdgeInsets.only(bottom: 20.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Color.fromARGB(246, 201, 3, 208), width: 0.5.w),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableImage(
                                        reusableImageType: ReusableImageType.Network,
                                        imageUrl: readyMade[i].productImage ??
                                            'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                        height: tablet.value ? 120.w : 99.w,
                                        width: tablet.value ? 120.w : 99.w,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Expanded(
                                        flex: 7,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                              child: Center(
                                                child: ReusableText(
                                                  textAlign: TextAlign.center,
                                                  text: "${readyMade[i].productName.toString().toTitleCase()}",
                                                  maxLines: 1,
                                                  fontSize: readyMade[i].productName!.length > 8
                                                      ? (tablet.value ? 16.sp : 12.sp)
                                                      : (tablet.value ? 17.sp : 13.sp),
                                                  color: Colors.white,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 9.h,
                                            ),
                                            ReusableText(
                                              textAlign: TextAlign.center,
                                              text: 'P ID: $orderNumber/R${i + 1}',
                                              color: AppColor.black,
                                              fontSize: tablet.value ? 16.sp : 13.sp,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: AppFont.poppins,
                                              textDecoration: TextDecoration.underline,
                                              decorationColor: Color(0xff000000),
                                              decorationStyle: TextDecorationStyle.solid,
                                              decorationThickness: 1.5.w,
                                            ),
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                            ReusableText(
                                              text: 'Price: ₹${readyMade[i].productPrice}',
                                              fontSize: tablet.value ? 20.sp : 16.sp,
                                              maxLines: 1,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                ReusableText(
                                                  text: "Size:",
                                                  maxLines: 1,
                                                  fontSize: tablet.value ? 16.sp : 12.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(
                                                  width: 5.w,
                                                ),
                                                ReusableText(
                                                  text: readyMade[i].size != null
                                                      ? (readyMade[i].size!.m != null
                                                          ? "M : ${readyMade[i].size!.m}"
                                                          : readyMade[i].size!.l != null
                                                              ? "L : ${readyMade[i].size!.l}"
                                                              : readyMade[i].size!.s != null
                                                                  ? "S : ${readyMade[i].size!.s}"
                                                                  : readyMade[i].size!.xl != null
                                                                      ? "XL : ${readyMade[i].size!.xl}"
                                                                      : readyMade[i].size!.xxl != null
                                                                          ? "XXL : ${readyMade[i].size!.xxl}"
                                                                          : readyMade[i].size!.xxxl != null
                                                                              ? "XXXL : ${readyMade[i].size!.xxxl}"
                                                                              : readyMade[i].size!.xs != null
                                                                                  ? "XS : ${readyMade[i].size!.xs}"
                                                                                  : "M : 1")
                                                      : "M : 1",
                                                  maxLines: 1,
                                                  fontSize: tablet.value ? 16.sp : 12.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: "Order Date- ${orderDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff8C8C8C),
                                          ),
                                          ReusableText(
                                            text: "Delivery Date- ${deliveryDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xffC80404),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: readyMade.isNotEmpty ? 10.h : 0,
                ),
                accesories.isNotEmpty
                    ? AnimatedList(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        initialItemCount: accesories.length,
                        itemBuilder: (context, i, animation) {
                          return SizeTransition(
                            axis: Axis.vertical,
                            sizeFactor: animation,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
                              margin: EdgeInsets.only(bottom: 20.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Color.fromARGB(246, 201, 3, 208), width: 0.5.w),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableImage(
                                        reusableImageType: ReusableImageType.Network,
                                        imageUrl: accesories[i].accessoriesImage ??
                                            'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                        height: tablet.value ? 120.w : 99.w,
                                        width: tablet.value ? 120.w : 99.w,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Expanded(
                                        flex: 7,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                              child: Center(
                                                child: ReusableText(
                                                  textAlign: TextAlign.center,
                                                  text: "${accesories[i].accessoriesName.toString().toTitleCase()}",
                                                  fontSize: accesories[i].accessoriesName!.length > 8
                                                      ? (tablet.value ? 16.sp : 12.sp)
                                                      : (tablet.value ? 17.sp : 13.sp),
                                                  maxLines: 1,
                                                  color: Colors.white,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 9.h,
                                            ),
                                            ReusableText(
                                              textAlign: TextAlign.center,
                                              text: 'P ID: $orderNumber/A${i + 1}',
                                              color: AppColor.black,
                                              fontSize: tablet.value ? 16.sp : 13.sp,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: AppFont.poppins,
                                              textDecoration: TextDecoration.underline,
                                              decorationColor: Color(0xff000000),
                                              decorationStyle: TextDecorationStyle.solid,
                                              decorationThickness: 1.5.w,
                                            ),
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                            ReusableText(
                                              text: 'Price: ₹${accesories[i].accessoriesPrice}',
                                              fontSize: tablet.value ? 20.sp : 16.sp,
                                              maxLines: 1,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 1.h,
                                            ),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                ReusableText(
                                                  text: "Quantity:",
                                                  maxLines: 1,
                                                  fontSize: tablet.value ? 16.sp : 12.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(
                                                  width: 5.w,
                                                ),
                                                ReusableText(
                                                  text: "${accesories[i].quantity}",
                                                  maxLines: 1,
                                                  fontSize: tablet.value ? 16.sp : 12.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: "Order Date- ${orderDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff8C8C8C),
                                          ),
                                          ReusableText(
                                            text: "Delivery Date- ${deliveryDate}",
                                            fontFamily: AppFont.poppins,
                                            fontSize: tablet.value ? 16.sp : 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xffC80404),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: 30.h,
                ),
              ],
            ),
          );
        });
      },
    );
  }
}
