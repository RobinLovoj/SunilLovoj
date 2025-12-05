import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_state.dart';

class QuickOrderFormState extends QuickOrderAddProductState {
  static final QuickOrderFormState _instance = QuickOrderFormState._internal();

  factory QuickOrderFormState() {
    return _instance;
  }

  QuickOrderFormState._internal() {
    print("Quick Order Form SingleTon Created");
  }
}
