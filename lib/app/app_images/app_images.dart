class AppImages {
  static AppImages? _instance;

  static const String logo = 'assets/images/lovoj_splsh.jpeg';
  static const String otpImage = 'assets/images/otp.png';

  static const String beauty = 'assets/jpg/beauty.png';

  static const String factory01 = 'assets/jpg/factory01.png';

  static const String productShirt = 'assets/jpg/productShirt.jpg';

  AppImages._();
  AppImages get instance {
    _instance ??= AppImages._();

    return _instance!;
  }
}
