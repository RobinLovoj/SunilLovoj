part of 'order_list_item.dart';

class OrderListComponents {
  final BuildContext context;
  final OrderMethods orderMethods;
  final ValueNotifier<bool> isExpanded;
  final ValueNotifier<bool> deliveryDetails;
  final OfflineCustomer item;
  final String orderType;
  final int index;
  final ValueNotifier<List<int>> orderStatus;
  final VoidCallback? onDelete;
  final VoidCallback? onDeliveryChange;
  final bool isDelete;
  final AnimationController animationController;
  final bool isTablet;

  OrderListComponents({
    required this.context,
    required this.orderMethods,
    required this.isExpanded,
    required this.deliveryDetails,
    required this.item,
    required this.orderType,
    required this.index,
    required this.orderStatus,
    required this.animationController,
    this.onDelete,
    this.onDeliveryChange,
    this.isDelete = false,
    this.isTablet = false,
  });

  // Helper getters to reduce repetitive null checks
  String get _orderId => item.quickOrderStatus?.orderNumber?.toString() ?? "??";
  String get _customerName {
    if (orderType == "Offline") {
      return item.billingData?.firstOrNull?.customersSection?.firstOrNull?.customerName ??
          item.customerData?.firstOrNull?.customerName ??
          'NA';
    }
    return item.stylistData?.name ?? 'NA';
  }

  String get _email {
    if (orderType == "Offline") {
      return item.billingData?.firstOrNull?.customersSection?.firstOrNull?.email ??
          item.customerData?.firstOrNull?.email ??
          'NA';
    }
    return item.stylistData?.email ?? 'NA';
  }

  String get _phoneNumber {
    if (orderType == "Offline") {
      return item.billingData?.firstOrNull?.customersSection?.firstOrNull?.phoneNumber ??
          item.customerData?.firstOrNull?.phoneNumber ??
          'NA';
    }
    return item.stylistData?.mobileNumber ?? 'NA';
  }

  bool get _isUrgentOrder => item.billingData?.firstOrNull?.customersSection?.firstOrNull?.urgentOrder == true;

  bool get _isIncompleteStatus =>
      item.quickOrderStatus?.markedStatus?.toString().toLowerCase() == "incomplete" ||
      item.quickOrderStatus?.status == false;

  DateTime get _createdAt => item.billingData?.firstOrNull?.createdAt ?? DateTime.now();

  // Main build methods
  Widget buildHeaderSection() {
    final markedStatus = item.quickOrderStatus?.markedStatus;
    final headerColor = orderMethods.getHeaderColor(markedStatus);
    final textColor = orderMethods.getHeaderTextColor(markedStatus);

    return GestureDetector(
      onTap: () => isExpanded.value = !isExpanded.value,
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 10.w).copyWith(top: 10.h),
        padding: EdgeInsets.fromLTRB(18.w, 22.h, 18.w, 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
          color: headerColor,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLeftHeaderContent(textColor),
            _buildRightHeaderContent(textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildLeftHeaderContent(Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: "Order Id: $_orderId",
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
        ReusableText(
          text: _customerName,
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 20.sp : 16.sp,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ],
    );
  }

  Widget _buildRightHeaderContent(Color textColor) {
    return Column(
      children: [
        ReusableText(
          text: DateFormat('dd-MM-yyyy').format(_createdAt),
          color: textColor,
          fontSize: isTablet ? 16.sp : 12.sp,
        ),
        Row(
          children: [
            if (_isUrgentOrder) _buildUrgentOrderIndicator(),
            SizedBox(width: _isUrgentOrder ? 10.w : 0),
            ReusableText(
              text: orderMethods.getStausText(item.quickOrderStatus?.markedStatus),
              color: textColor,
              fontSize: isTablet ? 16.sp : 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUrgentOrderIndicator() {
    return Container(
      width: isTablet ? 19.w : 15.w,
      child: Icon(
        MaterialCommunityIcons.truck,
        color: Colors.red,
        size: isTablet ? 20.sp : 16.sp,
      ),
    );
  }

  Widget buildContactInfoSection() {
    final indicatorColor = orderMethods.getIndicatorColor(item.quickOrderStatus?.markedStatus);
    final textColor = orderMethods.getHeaderTextColor(item.quickOrderStatus?.markedStatus);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w).copyWith(top: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildContactItem(
            icon: Icons.email,
            color: indicatorColor,
            text: _email,
            textColor: textColor,
            onTap: () => AppUrlsSender().sendMail(mailTO: _email),
          ),
          _buildContactItem(
            icon: Icons.call,
            color: indicatorColor,
            text: _phoneNumber,
            textColor: textColor,
            onTap: () => _launchPhoneCall(_phoneNumber),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required Color color,
    required String text,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: isTablet ? 24.sp : 20.sp),
          SizedBox(width: 10.w),
          Container(
            constraints: BoxConstraints(maxWidth: 150.w),
            child: ReusableText(
              text: text,
              color: textColor,
              fontSize: isTablet ? 18.sp : 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchPhoneCall(String phoneNumber) async {
    final Uri smsLaunchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
      queryParameters: {'body': Uri.encodeComponent('Hi There I have Query For You')},
    );
    if (await canLaunchUrl(smsLaunchUri)) {
      await launchUrl(smsLaunchUri);
    }
  }

  Widget buildExpandableContent() {
    final markedStatus = item.quickOrderStatus?.markedStatus;
    final headerColor = orderMethods.getHeaderColor(markedStatus);

    return ClipRRect(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(15.r)),
      child: Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 10.w).copyWith(bottom: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15.r)),
          color: headerColor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildContactInfoSection(),
            SizedBox(height: 10.h),
            _buildCollapsibleContent(headerColor),
          ],
        ),
      ),
    );
  }

  Widget _buildCollapsibleContent(Color headerColor) {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(18.r)),
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.fromLTRB(
          18.w,
          10.h,
          18.w,
          isExpanded.value ? 55.h : 25.h,
        ),
        decoration: BoxDecoration(
          color: isExpanded.value ? Color(0xffF6F6F9) : Colors.transparent,
          border: isExpanded.value
              ? Border.all(
                  width: 1.w,
                  color: headerColor,
                )
              : null,
        ),
        child: AnimatedBuilder(
          animation: isExpanded,
          builder: (context, _) => isExpanded.value
              ? Align(alignment: Alignment.topLeft, child: _buildExpandedContent())
              : const SizedBox.shrink(),
        ),
      ),
    );
  }

  Widget _buildExpandedContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildProductCard(),
        _buildActionButtons(),
        if (deliveryDetails.value) _buildDeliveryDetailsSection(),
      ],
    );
  }

  Widget _buildProductCard() {
    final hasProducts = item.productData?.firstOrNull?.product?.isNotEmpty == true;
    final hasAlterations = item.producAltreationtData?.firstOrNull?.alteration?.isNotEmpty == true;
    final hasReadyMade = item.readymadeProductData?.firstOrNull?.products?.isNotEmpty == true;
    final hasAccessories = item.readymadeAccessoriesData?.firstOrNull?.accessories?.isNotEmpty == true;

    if (!hasProducts && !hasAlterations && !hasReadyMade && !hasAccessories) {
      return const SizedBox.shrink();
    }

    return MyOrderProductCard(
      orderType: orderType,
      index: index,
      status: item.quickOrderStatus,
      orderId: item.id,
      orderNumber: item.quickOrderStatus?.orderNumber?.toString() ?? '',
      orderDate: DateFormat('dd-MM-yyyy').format(_createdAt.toLocal()),
      deliveryDate: DateFormat('dd-MM-yyyy').format(
        item.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryDate?.toLocal() ??
            DateTime.now().add(Duration(days: 10)).toLocal(),
      ),
      products: item.productData?.firstOrNull?.product ?? [],
      alteration: item.producAltreationtData?.firstOrNull?.alteration ?? [],
      readyMade: item.readymadeProductData?.firstOrNull?.products
              ?.map((e) => ReadyMadetProducts.fromJson(e.toJson()))
              .toList() ??
          [],
      accesories: item.readymadeAccessoriesData?.firstOrNull?.accessories
              ?.map((e) => Accessory.fromJson(e.toJson()))
              .toList() ??
          [],
      customerName: _customerName,
      orderStatus: orderStatus.value,
      billData: item.billingData?.firstOrNull ?? BillingDatum(),
      hideEdit: _isIncompleteStatus,
      onStatusChange: (orderStatus) {
        if (orderStatus.updatedOrder != null) {
          item.quickOrderStatus = QuickOrderStatus.fromJson(orderStatus.updatedOrder!.toJson());
          orderMethods.updateOrderStatus();
          onDeliveryChange?.call();
        }
      },
      measurments: item.measurementData ?? [],
      specialInstruction: item.specialInstructionData ?? [],
      measurmentsAlteration: item.measurementAlterationData ?? [],
      specialInstructionAlteration: item.specialInstructionAlterationData ?? [],
      contrast: item.contrastData ?? [],
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!item.isOnline) _buildPrimaryActionButton(),
          SizedBox(width: _isIncompleteStatus ? 10.w : 0),
          if (_isIncompleteStatus) _buildSecondaryActionButton(),
        ],
      ),
    );
  }

  Widget _buildPrimaryActionButton() {
    return Expanded(
      flex: 2,
      child: ReusableButton(
        suffixIcon: AnimatedBuilder(
          animation: animationController,
          builder: (context, _) => Transform.rotate(
            angle: animationController.value * 1.6,
            child: Icon(
              Icons.arrow_forward_ios_outlined,
              color: AppColor.pinkButton,
              size: isTablet ? 22.sp : 18.sp,
            ),
          ),
        ),
        onPressed: _handlePrimaryButtonPress,
        text: _isIncompleteStatus ? "Complete Order" : "Billing Details   ",
        fontSize: isTablet ? 20.sp : 16.sp,
        fontFamily: AppFont.poppins,
        width: double.maxFinite,
        fontWeight: FontWeight.w600,
        textColor: Color(0xffF603D0),
        buttonBackgroundColor: Color(0xffF6F6F9),
        borderSideColor: Color(0xffF603D0),
        hight: 47.h,
        borderRadius: 15.r,
      ),
    );
  }

  void _handlePrimaryButtonPress() {
    if (_isIncompleteStatus) {
      if (item.quickOrderStatus?.orderNumber != null) {
        BlocProvider.of<QuickOrderBloc>(context).add(QuickOrderSearchOrderEvent(
          orderNumber: item.quickOrderStatus!.orderNumber.toString(),
          isOrder: true,
        ));
        BlocProvider.of<DrawerCubit>(context).changepageCubit(5);
      } else {
        ReusableSnackbar(
          message: "No Order Id Found",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
      }
    } else {
      deliveryDetails.value = !deliveryDetails.value;
      if (deliveryDetails.value) {
        animationController.forward();
      } else {
        animationController.reverse();
      }
    }
  }

  Widget _buildSecondaryActionButton() {
    return Expanded(
      child: GestureDetector(
        onTap: () => _handleSecondaryButtonPress(),
        child: isDelete ? _buildRestoreButton() : _buildDeleteButton(),
      ),
    );
  }

  void _handleSecondaryButtonPress() {
    final billingData = item.billingData?.firstOrNull;
    final customerData = item.customerData?.firstOrNull;

    orderMethods.showpop(
      customerId: billingData?.customerId ?? customerData?.id ?? '',
      productID: item.quickOrderStatus?.productID ?? '',
      callback: onDelete ?? () {},
    );
  }

  Widget _buildRestoreButton() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1.w, color: Color(0xff01DB17)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(vertical: 13.h),
      alignment: Alignment.center,
      child: ReusableText(
        text: 'Re-Store',
        fontWeight: FontWeight.w600,
        color: AppColor.black,
        fontSize: isTablet ? 18.sp : 14.sp,
        fontFamily: AppFont.poppins,
      ),
    );
  }

  Widget _buildDeleteButton() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1.w, color: Color(0xffCBCBCB)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(vertical: 11.h),
      alignment: Alignment.center,
      child: Icon(
        Feather.trash,
        size: isTablet ? 28.sp : 24.sp,
        color: AppColor.pinkButton,
      ),
    );
  }

  Widget _buildDeliveryDetailsSection() {
    final billingData = item.billingData?.firstOrNull;
    final coastSection = billingData?.coastSection?.firstOrNull;

    return Column(
      children: [
        SizedBox(height: 15.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColor.pinkButton, width: 0.5.w),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBillingDetailsText(coastSection),
                  _buildActionIcons(),
                ],
              ),
              SizedBox(height: 10.h),
              if (orderMethods.getStausText(item.quickOrderStatus?.markedStatus) != "Delivered")
                _buildPaymentButton(billingData),
              SizedBox(height: 5.h),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBillingDetailsText(CoastSection? coastSection) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: 'Billing details',
          fontWeight: FontWeight.w600,
          color: AppColor.black,
          fontSize: isTablet ? 20.sp : 16.sp,
          fontFamily: AppFont.poppins,
        ),
        SizedBox(height: 10.h),
        Dash(
          dashColor: Color(0xffCBCBCB),
          dashLength: 4.w,
          dashThickness: isTablet ? 2.h : 1.h,
          dashGap: 2.w,
          length: isTablet ? 400.w : 200.w,
        ),
        SizedBox(height: 18.h),
        ReusableRichText(
          richData: [
            RichTextModel(
              textColor: Colors.black,
              text: 'Total Payment : ',
              fontSize: isTablet ? 18.sp : 14.sp,
              fontWeight: FontWeight.w600,
            ),
            RichTextModel(
              text: '₹ ${coastSection?.totalAmount ?? "??"}',
              textColor: Colors.black,
              fontSize: isTablet ? 20.sp : 16.sp,
              fontWeight: FontWeight.w700,
            )
          ],
        ),
        SizedBox(height: 9.h),
        ReusableText(
          fontWeight: FontWeight.w500,
          fontSize: isTablet ? 18.sp : 14.sp,
          text: 'Payment Advance : ₹ ${coastSection?.paymentAdvance ?? "??"}',
          fontFamily: AppFont.poppins,
          color: Colors.black,
        ),
        SizedBox(height: 9.h),
        ReusableRichText(
          richData: [
            RichTextModel(
              textColor: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: isTablet ? 18.sp : 14.sp,
              text: 'Pending Amount: ₹ ',
            ),
            RichTextModel(
              text: '${coastSection?.pendingAmount ?? "??"}',
              fontWeight: FontWeight.w500,
              fontSize: isTablet ? 18.sp : 14.sp,
              textColor: Color(0XFFC80404),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildActionIcons() {
    return Column(
      children: [
        GestureDetector(
          onTap: () async {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PDFPreviewPage(
                  orderNumber: item.quickOrderStatus?.productID ?? '',
                ),
              ),
            );
          },
          child: _buildIconContainer(
            child: Image.asset(
              PngImages.pdfImg,
              height: isTablet ? 44.w : 33.w,
              width: isTablet ? 44.w : 33.w,
              fit: BoxFit.fitHeight,
            ),
          ),
        ),
        SizedBox(height: 7.h),
        _buildIconContainer(
          child: Icon(
            Icons.share_outlined,
            color: AppColor.pinkButton,
            size: isTablet ? 24.sp : 20.sp,
          ),
        ),
        SizedBox(height: 7.h),
        _buildIconContainer(
          child: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.mail_outline_outlined,
              color: AppColor.pinkButton,
              size: isTablet ? 24.sp : 20.sp,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconContainer({required Widget child}) {
    return Container(
      height: isTablet ? 56.w : 46.w,
      width: isTablet ? 56.w : 46.w,
      decoration: BoxDecoration(
        border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Center(child: child),
    );
  }

  Widget _buildPaymentButton(BillingDatum? billingData) {
    return ReusableButton(
      isBoxDecoration: true,
      onPressed: () {
        MyOrderAdminDeliveryEvent event = MyOrderAdminDeliveryEvent(
          storeId: item.quickOrderStatus?.storeId ?? 'NA',
          customerId: billingData?.customerId ?? 'NA',
          invoiceId: billingData?.id ?? 'NA',
          productId: item.quickOrderStatus?.productID ?? item.quickOrderStatus?.productAlterationID ?? 'NA',
          productIds: [],
        );
        orderMethods.showSheet(
          context,
          event,
          onSuccess: orderMethods.updateOrderStatus,
        );
      },
      width: isTablet ? 320.w : 250.w,
      hight: 47.h,
      text: 'Collect Amount & Deliver',
      borderRadius: 15.r,
      fontFamily: AppFont.poppins,
      fontSize: isTablet ? 20.sp : 16.sp,
      fontWeight: FontWeight.w600,
    );
  }

  Widget buildExpandCollapseButton() {
    final arrowColor = orderMethods.getArrowColor(item.quickOrderStatus?.markedStatus);

    return Positioned(
      bottom: 0,
      left: (MediaQuery.sizeOf(context).width - 20.w) / 2,
      child: AnimatedBuilder(
        animation: isExpanded,
        builder: (context, _) => GestureDetector(
          onTap: () => isExpanded.value = !isExpanded.value,
          child: Column(
            children: [
              if (isExpanded.value)
                ReusableText(
                  text: "View less",
                  fontSize: isTablet ? 14.sp : 10.sp,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                ),
              if (isExpanded.value) SizedBox(height: 10.h),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 1.w,
                    color: arrowColor,
                  ),
                  color: Color(0xffF6F6F9),
                ),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: Duration(milliseconds: 600),
                    child: Icon(
                      isExpanded.value ? Icons.keyboard_arrow_up_outlined : Icons.keyboard_arrow_down_outlined,
                      color: arrowColor,
                      size: isTablet ? 28.sp : 24.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDivider() {
    return Container(
      width: double.maxFinite,
      color: orderMethods.getHeaderColor(item.quickOrderStatus?.markedStatus),
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      alignment: Alignment.center,
      child: Dash(
        dashColor: Color(0xffCBCBCB),
        dashLength: 4.w,
        dashThickness: isTablet ? 2.h : 1.h,
        dashGap: 2.w,
        length: double.infinity,
      ),
    );
  }
}
