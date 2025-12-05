class ApiUrls {
  /// Live Server base url
  // static const String serverUrl = "https://app.lovoj.com:443/";

  /// Dev Server base url
  static const String serverUrl = "https://app.lovoj.com:444/";

  /// Live Stylist Socket
  // static const String stylistSocketUrl = "https://app.lovoj.com:447/";

  /// Dev Stylist Socket
  static const String stylistSocketUrl = "https://app.lovoj.com:446/";

  /// Live API Base URL // production
  // static String baseUrl = 'https://app.lovoj.com:443/api/v1';

  /// Developement API BASE URL // staging
  static const baseUrl = "https://app.lovoj.com:444/api/v1";

  //Live 3D url
  // static String Three_d_Viewurl = 'https://b2b-production.dmjwd3wc0skzu.amplifyapp.com/fabric-form';
  // Dev 3D View Url
   static String Three_d_Viewurl = 'https://b2b-3d-view.dmjwd3wc0skzu.amplifyapp.com/fabric-form';

  /// 3D Order EndPoints

  /// Dev 3d Order Url
  /// //new push
  static String three_d_base_url = "https://mohan.d14exscwm7p90s.amplifyapp.com/";

  /// 3D Order Nav Path
  static String three_d_model_endpoint = "/product/list";

  //API END POINTS

  /*
  * Authorization end points
  */
  static const registrationUrl = '/auth/createStore';

  static const checkUserUrl = '/auth/me';
  static const checkStylistUrl = '/auth/meStylist';
  static const deactivate = '/auth/acount-deactive';
  static const loginUrl = '/auth/login';
  static const loginWithOtpUrl = '/auth/login-otp';
  static const sessionAdmin = '/auth/me';
  static const sessionWorker = '/auth/meUser';
  static const verifyEmailUrl = '/auth/checkemail';
  static const resendOtpUrl = '/auth/resendOTP';
  static const forgotPasswordUrl = '/auth/forgot-password';
  static const resetPasswordUrl = '/auth/reset-passwordd';

/*
*  Fabric end points
*/

  static const getStoreList = '/auth/stores/Fabric';
  static const getFabrics = '/fabric/getfabrics/storenumber';
  static const deleteFabric = '/fabric/deletefab/';

  /*
  * Home PAge
  */

  static const homePage = '/auth/stores?search=Fabric&page=';
  static const homeBanner = '/profile/discount';
  /////////  Home Page  \\\\\\\\\\
  static const homePageLike = '/auth/stores/action/';
  static const homePageRating = '/auth/storesRating';
  static const homePageSearch = '/auth/stores?search=';

  /**
   * Category end point
   */
  static const category = '/landing/images';

  /**
   * Add User end Point
   */
  static const addUserLoginApi = '/auth/login';

  static const userListApi = '/worker/workers';

  static const workerSignUp = '/worker/signup';
  static const deleteListApi = '/worker/workers';
  static const editUserUpdateApi = '/worker/update/';

  /***
    *  Filter Routes 
    * */

  static const filterRoutes = '/fabric/getfabricdropdowns';

  static const filterSearch = '/fabric/getfabric?search=Shirting&page=';

  /***
    * Profile
    */

  static const personalProfile = '/profile/UpdatePersonaldetails';
  static const businessProfile = '/profile/UpdateBusinessdetails';
  static const createPersonalProfile = '/profile/CreatePersonaldetails';
  static const createBusinessProfile = '/profile/CreateBusinessdetails';
  static const profileSignature = '/profile/signatureImage';
  static const profileImage = '/profile/profileImage';
  static const changePassword = '/profile/password';
  static const factoryEmail = '/profile/factoryProfile';
  static const storeProfile = '/auth/updateStore/';

  static const profileCompleteData = '/profile/data';
  static const getStoreDetails = '/auth/ownStoreDetalis';

  ////////*****
  static const findFabricHomePage = '/fabric/getfabric';
  static const findFabricSearch = '/fabric/findFabric?fabDashNumber=';

  /// */
  ///
  ///
  /// //////////// Store Page   \\\\\\\\
  static const storePage = '/auth/stores?search=Fabric&storeNumber=';

  /////////////  Shop Product  \\\\\\\\\\\
  static const shopProduct = '/fabric/findFabric?fabDashNumber=';
  static const getFabricDropdown = '/fabric/getfabricdropdowns';

  /////////  Fabric  Role \\\\\\\\\\
  static const roleCombination = '/fabric/getRollLengthV1';
  static const checkFabDashNumber = '/fabric/check-fabdashnumber';

  /* addFabricRoll */

  static const addFabricRoll = '/fabric/addFabric';
  static const getFabricQr = '/fabric/getFabric_dashNum/';

  ///QuickOrder Setup
  static const quickOrderSetupUpdateFlag = '/Setups/addflag/';

  ///Quick Order Setup Measurments
  static const quickOrderSetupAllMeasurments = '/Setups/admin_get-mesurmentSuperadmin';
  static const quickOrderSetupGetMeasurments = '/Setups/admin_get-mesurment/';
  static const quickOrderSetupAddmeasurment = '/Setups/admin_add-mesurment';

  ///Quick Order Setup Readymade And Accessories
  static const quickOrderSetupReadyMade = '/SetupsforUser/admin-add-readymadeProductForUser';
  static const quickOrderSetupReadyMadeUpdate = '/SetupsforUser/admin-update-readymadeProductForUser/';
  static const quickOrderSetupReadymadeGallery = '/SetupsforUser/admin-search-ReadymadeProductForUser';
  static const deleteReadymade = '/SetupsforUser/admin-delete-readymadeProductForUser/';

  static const quickOrderSetupAccessories = '/SetupsforUser/admin-add-readymadeAccessoriesForUser';
  static const quickOrderSetupAccessoriesUpdate = '/SetupsforUser/admin-update-readymadeAccessoriesForUser/';
  static const quickOrderSetupAccessoriesgallery = '/SetupsforUser/admin-search-readymadeAccessoriesForUser';
  static const deleteAccessories = '/SetupsforUser/admin-delete-readymadeAccessoriesForUser/';

  static const quickOrderReadyMadeSaveProduct = '/quick/order/customer/readymadeProduct';
  static const quickOrderReadymadeSaveAccessories = '/quick/order/customer/readymadeAccessories';

  ///Quick Order Setup Button Setup
  static const quickOrderSetupColor = '/Setups/admin_get-buttonthread_superadmin';
  static const quickOrderSetupGetOwnButtonThreads = '/Setups/admin_get-buttonthread';
  static const quickOrderSetupThreadColor = '/Setups/admin_get-color_superadmin';
  static const quickOrderSetupGetButtons = '/Setups/admin_get-button_superadmin';
  static const quickOrderSetupGetOwnButtons = '/Setups/admin_get-button';
  static const quickOrderSetupButtonHoles = '/Setups/admin_get-buttonhole_superadmin';
  static const quickOrderSetupGetOwnButtonHoles = '/Setups/admin_get-buttonhole';

  ///Quick Order Setup Embroidery Setup
  static const quickOrderSetupFontsList = '/Setups/admin_get-font_superadmin';
  static const quickOrderSetupGetownFontsList = '/Setups/admin_get-font';
  static const quickOrderSetupAddFont = '/Setups/admin_add-font';

  ///Quick Order Setup Buttton Setup
  static const quickOrderSetupAddButton = '/Setups/admin_add-button';
  static const quickOrderSetupAddButtonHole = '/Setups/admin_add-buttonhole';
  static const quickOrderSetupAddButtonThread = '/Setups/admin_add-buttonthread';

  ///Quick Order Setup Embroidery Setup
  static const quickOrderSetupAddEmbroideryThreadColor = '/Setups/admin_add-color';
  static const quickOrderSetupGetOwnEmbroideryThreadColor = '/Setups/admin_get-color';

  ///Quick Order Setup Product Setup
  static const quickOrderSetupSubproductsadd = '/Setups/add-subProduct_Admin';
  static const quickOrderSetupProductadd = '/Setups/admin_add-product';
  static const quickORderSetupProductGet = '/Setups/get-admindatcaby/';
  static const quickOrderSetupLibraryGet = '/Setups/getSuperadminData_byAdmin';
  static const quickOrderSetupDeleteProduct = '/Setups/admin_delete-product/';

  /* quickOrderCustomer */
  static const qucickOrderCreateCustomer = '/quick/order/customers';
  static const quickOrderCustomerUpdate = '/quick/order/customersUpdate/';
  static const quickOrdersearchUser = '/quick/customer/searchCustomer';

  ///Quick Order Product
  static const quickOrderSearchFabric = '/fabric/findFabric';
  static const quickOrderAllProducts = '/Setups/GetsubProducts';
  static const quickOrderDefaultStyles = '/Setups/GetsubProduct/';
  static const quickOrderProductSearch = '/Setups/add-product/categories';
  static const quickOrderSubProductSearch = '/Setups/searchSubproduct/';
  static const quickOrderProductUpdate = '/quick/order/customerUpdateProduct/';

  ///Quick Order Order Number Check
  static const quickOrderCheckOrderNumber = '/quick/order/check/';


  ///Quick Order Customer Produts
  static const quickOrderCustomerAddProduct = '/quick/order/customerProduct';
  static const quickOrderCustomerDeleteProduct = '/quick/order/deleteproduct';
  static const quickOrdergetAllProduct = '/quick/order/getCustomerProducts';
  static const quickOrderOrderProducts = '/quick/order/getCustomerProduct/';

  ///Quick Order Measurments
  static const quickOrderCustomeAllrMeasurement = '/quick/customer/allmesurment/';
  static const quickOrderCustomeExistingMeasurement = '/customer/getExestingMeasurement/';

  ///Quick Order Speacial Instructions
  static const quickOrderSpecialInsturctionsAdd = '/quick/order/customer/splInstructions';

  ///Quick Order Contrast
  static const quickOrderContrastAdd = '/quick/order/customer/contrast';

  ///Save Order Status
  static const quickOrderStatusMark = '/quick/customer/quickorderstatus';

  ///Search By Order Number
  static const quickOrderOrderNumberSearch = '/quick/order/orderDetails';

  ///Discard Order
  static const quickOrderDiscard = "/quick/customer/discardCustomerData";

  /// Product QR (Quick Order)
  static const quickOrderProductQr = '/quick/product_qr';

  ///
  static const quickOrderBillAndInvoice = '/quick/order/customer/ivoice';

  /// Quick Order Alteration Product
  static const alterationProduct = '/quick/order/customerAlterationProduct';
  // Stylist alteration
  static const stylistAlterationProduct = '/stylist/order/alterationProduct';
  static const alterationMeasurement = '/quick/order/customer/mesurmentAltreation';
  static const alterationSpecialInst = '/quick/order/customer/splInstructionsAltreation';

  ///Setting/Customer
  static const settingCostomerList = '/quick/order/customer';
  static const customMeasurementAddItem = '/quick/order/customer/mesurment';
  static const customerMeasurementCustome = '/customer/measurement';
  static const String getAllMeasurements = '/quick/customer/allmesurment';
  static const customerOrderDetails = '/quick/order/orderDetails';
  static const customerDelete = '/quick/customer/delete/';

  // Upload Images
  static const quickOrderProductImageUpload = '/quick/order/customer/images';
  static const quickOrderMeasurementImageUpload = '/quick/order/customer/images1';
  static const quickOrderInstructionUpload = '/quick/order/customer/splInstructions/ImgNoteVoice';
  static const quickOrderContrastImageUpload = '/quick/order/customer/contrast_StyleImage';
  static const quickOrderSetupUploadProductImages = '/Setups/add-imagesAdmin_pro_sub';
  static const quickOrderSetupMeasurementImageUpload = '/Setups/add-imagesAdmin_mesurment';
  static const quickOrderSetupButtonImageUpload = '/Setups/add-ButtonImages_admin';
  static const universalImageUpload = '/SetupsforUser/universalImage-Picker';

  /* END QUICK ORDER */

  // My Order
  static const myOrderOrderList = '/quick/order/customerListingpagination';
  static const myOrderOrderDataDetails = '/quick/order/orderDetails';
  static const myOrderUpdateStatus = '/quick/order/adminUpdateProduct';
  static const myOrderStatusChange = '/quick/order/activestatus';
  static const myOrderDelveryStatusChange = '/quick/order/adminDelivery';
  static const myorderOrders = '/designer/ordersPagination';
  static const myorderOrdersInfo = '/designer/orderInfo';

  static const myorderGetOrderListing = '/designer/order';

// Deleted Order
  static const deleteOrder = '/quick/customer/inactiveorders?page=';

  // Fabric Gallery
  static const fabricGallery = '/auth/stores?search=';
  static const fabricGalleryDetail = '/fabric/findFabric';

  // Payment Setup
  static const paymentSetup = '/Setups/admin-add/manualPayment';
  static const getPaymentMethods = '/Setups/admin-get/manualPayment';
  static const addpaymentQrImage = '/Setups/admin-/add-qrimage';

  // Tax
  static const taxGetDetails = '/store/get/setting/tax';
  static const addTax = '/store/add/setting/tax';

  // Country State List
  static const countryStateList = 'https://d12hs8wunnl6k1.cloudfront.net/csc_json.json';
  static const fullAddressList = 'https://nominatim.openstreetmap.org/reverse?';
  static const personalBusinessPhotos = '/profile/personalBusinessPhotos';

  // Notification

  static const notifications = '/store/add/setting/notifications';

// Worker API Module
  static const workerNOtAssigned = '/quick/order/productlisting/newnotassigned';
  static const workerAccept = '/quick/order/cutterUpdateProduct';
  static const workerOrdersApi = '/worker/completedorderlisting?status=';
  static const cuttrUpdateFabric = '/fabric/updatefabric';
  static const qcPassFailLog = '/quick/order/qcFail_ForMaster';

  // Master Tailor Alteration Api Module
  static const workerAltreationNotassigneds = '/quick/order/productlisting/altreationNotassigneds';
  static const masterTailorQrCodeApi = '/quick/product_qr/';
  static const masterTailorSearchByPidApi = '/quick/product_number/';

  // LovojSetup
  static const lovojSetupApply = '/auth/permessionRequest/';

  // Stylist Module
  static const stylistSignUp = '/auth/commonSignup';
  static const stylistLogin = '/auth/commonLogin';
  static const stylistPermission = '/auth/stylishPermessionRequest/';
  static const stylistAllOrders = '/quick/order/notAssignedAppointement';
  static const stylistAppointementOrders = '/quick/order/getOrdersForAppointement';
  static const stylistOtp = '/quick/order/sendFirstOtpAppointement';
  static const stylistOtpStart = '/quick/order/acceptAppointement';
  static const stylistAllTask = '/quick/order/getOrdersCompleteOrIncomplete';
  static const stylistGetMeasurements = '/quick/order/getStylihMeasurment/';
  static const stylistSaveMeasurments = '/quick/order/addMeasurmentAppointement';
  static const directAppointmentOtpSubmit = '/quick/order/directAppointment';
  static const stylistgetUploadDesignData = '/uploadDesign/getUploadDesignData';

  // Stylist New API
  static const stylistAppointmentList = '/stylist/appointments';
  static const stylistStartJourney = '/stylist/start-journey';
  static const stylistEndJourney = '/stylist/change_status/';
  static const stylistMeasruementOrderDetails = '/stylist/cart';
  static const stylistsearchproduct = '/stylist/search-product';
  static const stylistdeleteproduct = '/stylist/deleteCartData';
  static const stylistproductFabricSearch = '/stylist/search-fabric';
  static const stylistproductAddorUpdate = '/stylist/product';
  static const stylistAlterationMeasurement = '/stylist/order/mesurmentAltreation';
  static const stylistAlterationSpecialInstruction = '/stylist/order/splInstructionsAltreation';
  static const stylistGetProductMeasuremnts = '/stylist/search-mesurement';
  static const stylistproductMeasurementOrContrast = '/stylist/measurement-contrast/';
  static const stylistSearchStore = '/stylist/search-designerCreation';
  static const stylistSavingBill = '/stylist/product-pricing';
  static const stylistCompleteOrder = '/stylist/order';
  static const stylistFabricCombo = '/fabric/roll-combination';
  static const stylistAddSuperAdminProduct = '/stylist/addSuperAdminProduct';

  /// User Product and Measurement Setup
  static const userProductAdd = '/SetupsforUser/admin_add-product-foruser';
  static const userProductMeasurmentAdd = '/SetupsforUser/admin_add-measurment-foruser';
  static const userFabricGet = '/fabric/getFabricForBoth';
  static const userFabricAdd = '/fabric/addFabricForStartingPage';

  // Upload Short
  static const uploadShort = '/auth/createLovojShort';

  // Chat
  static const chatApi = 'https://osue2igov9.execute-api.us-east-1.amazonaws.com/chat';
}
