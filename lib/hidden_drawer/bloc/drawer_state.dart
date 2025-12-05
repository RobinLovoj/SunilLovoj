// ignore_for_file: public_member_api_docs, sort_constructors_first

class DrawerOpenState {
  DrawerOpenState({
    required this.isOpenDrawer,
    this.scaleFactor = 1,
    this.scaleFactorInner = 1,
    this.xOffset = 0,
    this.yOffset = 0,
    this.isHomeOpen = false,
  });
  bool isOpenDrawer;
  double xOffset;
  double yOffset;
  bool isHomeOpen;
  double scaleFactor;
  double scaleFactorInner;
}

class DrawerCloseState extends DrawerOpenState {
  DrawerCloseState({
    required this.isOpenDrawer,
    this.scaleFactor = 1,
    this.scaleFactorInner = 1,
    this.isHomeOpen = false,
    this.xOffset = 0,
    this.yOffset = 0,
  }) : super(isOpenDrawer: false);
  bool isOpenDrawer;
  double xOffset;
  double yOffset;
  bool isHomeOpen;
  double scaleFactor;
  double scaleFactorInner;
}
