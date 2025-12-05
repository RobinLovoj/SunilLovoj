import 'dart:async';

class OrderStepUpdate {
  final String? orderId;
  final String orderNumber;
  final String productId;
  final int step;
  OrderStepUpdate({this.orderId, required this.orderNumber, required this.productId, required this.step});
}

class OrderStepBus {
  OrderStepBus._();
  static final OrderStepBus instance = OrderStepBus._();
  final StreamController<OrderStepUpdate> _controller = StreamController<OrderStepUpdate>.broadcast();

  Stream<OrderStepUpdate> get stream => _controller.stream;
  void emit(OrderStepUpdate update) {
    try {
      _controller.add(update);
    } catch (_) {}
  }
}


