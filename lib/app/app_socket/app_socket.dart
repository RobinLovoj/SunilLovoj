import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';

class LovojSocket with WidgetsBindingObserver {
  late io.Socket socket;
  final String baseUrl;
  final bool debugLog;
  DateTime? lastEventAt;

  LovojSocket({
    this.baseUrl = ApiUrls.serverUrl,
    this.debugLog = true,
  }) {
    // Automatically connect on instance creation
    connect();

    // Listen to app lifecycle changes
    WidgetsBinding.instance.addObserver(this);
  }

  void connect() {
    final token = _tryGetToken();
    final options = <String, dynamic>{
      'autoConnect': false, // explicit manual connect
      'transports': ['websocket', 'polling'], // allow fallback for flaky networks
      'reconnection': true,
      'reconnectionAttempts': 10,
      'reconnectionDelay': 1000,
      'secure': baseUrl.startsWith('https'),
      'path': '/socket.io/',
    };
    if (token != null && token.isNotEmpty) {
      options['query'] = {'token': token};
      options['extraHeaders'] = {'Authorization': 'Bearer $token'};
    }
    socket = io.io(baseUrl, options);
    socket.connect();

    socket.onConnect((_) {
      if (debugLog) {
        debugPrint('Connection established');
      }
    });
    socket.onConnectError((error) {
      if (debugLog) {
        debugPrint('Establishing Connection Failed with $baseUrl, Reason $error');
      }
    });
    socket.onError((err) => debugPrint("Socket Error ---> $err"));
    socket.onReconnect((_) {
      if (debugLog) debugPrint('Socket reconnected');
    });
    socket.onReconnectAttempt((attempt) {
      if (debugLog) debugPrint('Socket reconnect attempt: $attempt');
    });
    socket.onDisconnect((_) {
      if (debugLog) debugPrint('Socket disconnected');
    });
    // Track any incoming event time for health checks
    try {
      socket.onAny((event, data) {
        lastEventAt = DateTime.now();
        if (debugLog) {
          try { debugPrint('[SOCKET][ANY][health] '+event.toString()); } catch (_) {}
        }
      });
    } catch (_) {}
    // Global payload logger for designer updates
    try {
      socket.on('designer_order_update', (data) {
        if (!debugLog) return;
        try {
          if (data == null) {
            debugPrint('[SOCKET][GLOBAL] designer_order_update payload: <null>');
            return;
          }
          final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
          debugPrint('[SOCKET][GLOBAL] designer_order_update payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}');
        } catch (e) {
          try {
            debugPrint('[SOCKET][GLOBAL] designer_order_update raw: '+(data?.toString() ?? '<null>'));
          } catch (_) {}
        }
      });
    } catch (_) {}
  }

  String? _tryGetToken() {
    try {
      final dio = sl<DioClient>();
      return dio.token;
    } catch (_) {
      return null;
    }
  }

  void disConnect() {
    socket.disconnect();
    socket.onDisconnect((_) => debugPrint('Connection Disconnection'));
    socket.onError((err) => debugPrint("Socket Error ---> $err"));
  }

  void dispose() {
    socket.disconnect();
    socket.close();
    socket.dispose();

    // Remove lifecycle observer
    WidgetsBinding.instance.removeObserver(this);
  }

  void emit(String channel, dynamic message) {
    socket.emit(channel, message);
    socket.onError((err) => debugPrint("Socket Error ---> $err"));
  }

  // Listen to a specific channel as stream
  Stream<dynamic> listen(String channel) {
    final controller = StreamController<dynamic>.broadcast();
    // Keep a reference so we can unsubscribe on cancel
    late void Function(dynamic) handler;
    handler = (data) {
      if (!controller.isClosed) controller.add(data);
    };
    socket.on(channel, handler);
    controller.onCancel = () {
      try {
        socket.off(channel, handler);
      } catch (_) {}
      if (!controller.isClosed) controller.close();
    };
    return controller.stream;
  }

  // Listen to any event for debugging purposes
  void onAny(void Function(String event, dynamic data) handler) {
    try {
      socket.onAny((event, data) => handler(event, data));
    } catch (e) {
      if (debugLog) debugPrint('onAny not supported: $e');
    }
  }

  // Helper to join server-side rooms if supported
  void join(dynamic roomPayload) {
    emit('join', roomPayload);
  }

  // Expose connect lifecycle hooks
  void onConnect(VoidCallback cb) {
    socket.onConnect((_) => cb());
  }

  void onConnectError(void Function(dynamic error) cb) {
    socket.onConnectError(cb);
  }

  bool isConnected() {
    return socket.connected;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Ensure connection on resume
      if (!isConnected()) {
        try {
          connect();
        } catch (e) {
          if (debugLog) debugPrint('Reconnect on resume failed: $e');
        }
      }
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      // Keep the socket instance but let server know we paused; avoid closing to retain room
      // If needed, you can uncomment to hard disconnect
      // disConnect();
    }
  }

  // ============== Health / Diagnostics ==============
  Future<bool> _waitForConnect({Duration timeout = const Duration(seconds: 5)}) async {
    if (socket.connected) return true;
    final completer = Completer<bool>();
    late void Function() onOk;
    late void Function(dynamic) onErr;
    bool done = false;
    onOk = () {
      if (done) return;
      done = true;
      try { socket.off('connect', (_) => onOk()); } catch (_) {}
      try { socket.off('connect_error', (e) => onErr(e)); } catch (_) {}
      completer.complete(true);
    };
    onErr = (e) {
      if (done) return;
      done = true;
      try { socket.off('connect', (_) => onOk()); } catch (_) {}
      try { socket.off('connect_error', (er) => onErr(er)); } catch (_) {}
      if (debugLog) debugPrint('[SOCKET][HEALTH] connect_error: $e');
      completer.complete(false);
    };
    socket.onConnect((_) => onOk());
    socket.onConnectError(onErr);
    // ensure attempting
    try { socket.connect(); } catch (_) {}
    try {
      return await completer.future.timeout(timeout, onTimeout: () => false);
    } catch (_) {
      return false;
    }
  }

  Future<bool> _listenOnce(String event, {Duration timeout = const Duration(seconds: 5)}) async {
    final completer = Completer<bool>();
    late void Function(dynamic) handler;
    handler = (data) {
      try { socket.off(event, handler); } catch (_) {}
      if (!completer.isCompleted) completer.complete(true);
    };
    socket.on(event, handler);
    try {
      return await completer.future.timeout(timeout, onTimeout: () {
        try { socket.off(event, handler); } catch (_) {}
        return false;
      });
    } catch (_) {
      try { socket.off(event, handler); } catch (_) {}
      return false;
    }
  }

  Future<SocketHealth> checkDesignerOrderUpdate({
    String? storeId,
    String? role,
    Duration timeout = const Duration(seconds: 5),
  }) async {
    final connected = await _waitForConnect(timeout: timeout);
    if (!connected) {
      return SocketHealth(
        connected: false,
        joined: false,
        receivedDesignerUpdate: false,
        lastEventAt: lastEventAt,
      );
    }
    bool joined = false;
    if (storeId != null && role != null) {
      try {
        emit('join-store', {'storeId': storeId, 'role': role});
        joined = true; // best-effort (no server ack available)
      } catch (_) {}
    }
    final gotUpdate = await _listenOnce('designer_order_update', timeout: timeout);
    return SocketHealth(
      connected: true,
      joined: joined,
      receivedDesignerUpdate: gotUpdate,
      lastEventAt: lastEventAt,
    );
  }
}

class SocketHealth {
  final bool connected;
  final bool joined;
  final bool receivedDesignerUpdate;
  final DateTime? lastEventAt;
  SocketHealth({
    required this.connected,
    required this.joined,
    required this.receivedDesignerUpdate,
    required this.lastEventAt,
  });
  @override
  String toString() {
    return '[HEALTH] connected='+connected.toString()+
        ' joined='+joined.toString()+
        ' receivedDesignerUpdate='+receivedDesignerUpdate.toString()+
        ' lastEventAt='+(lastEventAt?.toIso8601String() ?? 'null');
  }
}
