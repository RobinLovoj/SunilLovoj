import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/url_launcher/app_urls_sender.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/mock_data/order_methods.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/my_order_product_card_details.dart';
import 'package:lovoj/pdf_download/pdf_preview_page.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:url_launcher/url_launcher.dart';

part 'my_order_components.dart';

class MyOrderListItemWidget extends HookWidget {
  const MyOrderListItemWidget({
    super.key,
    required this.item,
    required this.index,
    this.orderType = "Offline",
    this.onDelete,
    required this.isDelete,
    required this.onDeliveryChange,
  });

  final OfflineCustomer item;
  final int index;
  final VoidCallback? onDelete;
  final String orderType;
  final bool isDelete;
  final VoidCallback onDeliveryChange;

  @override
  Widget build(BuildContext context) {
    // State hooks
    final isExpanded = useState<bool>(false);
    final orderStatus = useState<List<int>>([]);
    final deliveryDetails = useState<bool>(false);
    final animationController = useAnimationController(duration: const Duration(milliseconds: 300), initialValue: 0);
    final tablet = useListenable(isTablet);

    // Initialize orderMethods only once with relevant dependencies
    final orderMethods = useMemoized(
      () => OrderMethods(
        context,
        item: item,
        isDelete: isDelete,
        orderType: orderType,
        orderStatus: orderStatus,
        onDeliveryChange: onDeliveryChange,
      ),
      [item, isDelete, orderType],
    );

    // Effect hook to update order status
    useEffect(() {
      Future.microtask(() {
        try {
          orderMethods.updateOrderStatus();
        } catch (e) {
          debugPrint("Error Updating Status: $e");
        }
      });
      return null;
    }, []);

    // Memoize component creation to prevent unnecessary rebuilds
    final orderComponents = useMemoized(
      () => OrderListComponents(
        context: context,
        item: item,
        index: index,
        orderType: orderType,
        onDelete: onDelete,
        isDelete: isDelete,
        onDeliveryChange: onDeliveryChange,
        orderMethods: orderMethods,
        isExpanded: isExpanded,
        animationController: animationController,
        deliveryDetails: deliveryDetails,
        orderStatus: orderStatus,
        isTablet: tablet.value,
      ),
      [orderStatus.value, deliveryDetails.value, isExpanded.value],
    );

    return Stack(
      children: [
        Container(
          width: double.infinity,
          child: Column(
            children: [
              orderComponents.buildHeaderSection(),
              orderComponents.buildDivider(),
              orderComponents.buildExpandableContent(),
            ],
          ),
        ),
        orderComponents.buildExpandCollapseButton(),
      ],
    );
  }
}
