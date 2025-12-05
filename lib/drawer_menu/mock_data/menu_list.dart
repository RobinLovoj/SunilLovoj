import 'package:lovoj/app/app_svg_images/svg_images.dart';

class MenuItem {
  final String iconName;
  final String title;
  final bool isSvg;

  MenuItem({
    required this.iconName,
    required this.title,
    this.isSvg = false,
  });
}

List<MenuItem> designerMenuTypeoneList = [
  MenuItem(iconName: SvgImages.Home, title: 'home', isSvg: true),
  MenuItem(iconName: SvgImages.DashBoard, title: 'dashboard', isSvg: true),
  MenuItem(iconName: SvgImages.drawer3D, title: '3d_view', isSvg: true),
  MenuItem(iconName: SvgImages.quickOrderIcon, title: 'quick_order', isSvg: true),
  MenuItem(iconName: SvgImages.ThreeDDOrder, title: '3D Order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'my_order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'New My Order', isSvg: true),
  // Removed New UI entry; keep only original My Orders
  // MenuItem(
  //     iconName: SvgImages.drawerAppointment, title: 'appointment', isSvg: true),
  MenuItem(iconName: SvgImages.drawerSettings, title: 'setting', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];
List<MenuItem> designerMenuTypetwoList = [
  MenuItem(iconName: SvgImages.findFabric, title: 'find_fabric', isSvg: true),
  MenuItem(iconName: SvgImages.DashBoard, title: 'dashboard', isSvg: true),
  MenuItem(iconName: SvgImages.drawer3D, title: '3d_view', isSvg: true),
  MenuItem(iconName: SvgImages.quickOrderIcon, title: 'quick_order', isSvg: true),
  MenuItem(iconName: SvgImages.ThreeDDOrder, title: '3D Order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'my_order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'New My Order', isSvg: true),
  // Removed New UI entry; keep only original My Orders
  // MenuItem(
  //     iconName: SvgImages.drawerAppointment, title: 'appointment', isSvg: true),
  MenuItem(iconName: SvgImages.drawerSettings, title: 'setting', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];

List<MenuItem> fabricMenuTypeOneList = [
  MenuItem(iconName: SvgImages.Home, title: 'home', isSvg: true),
  MenuItem(iconName: SvgImages.DashBoard, title: 'dashboard', isSvg: true),
  MenuItem(iconName: SvgImages.take_order, title: 'My Order', isSvg: true),
  MenuItem(iconName: SvgImages.take_order, title: 'Fabric Setup', isSvg: true),
  // MenuItem(iconName: SvgImages.take_order, title: 'User', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'Supplier', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerMyOrder, title: 'Customer', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerMyOrder, title: 'Finance', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'POS', isSvg: true),
  MenuItem(iconName: SvgImages.drawerSettings, title: 'Setting', isSvg: true),
  MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];
// List<MenuItem> fabricMenuTypeTwoList = [
//   MenuItem(iconName: SvgImages.findFabric, title: 'find_store', isSvg: true),
//   MenuItem(iconName: SvgImages.DashBoard, title: 'dashboard', isSvg: true),
//   MenuItem(iconName: SvgImages.take_order, title: 'quick_order', isSvg: true),
//   MenuItem(iconName: SvgImages.drawerMyOrder, title: 'my_order', isSvg: true),
//   MenuItem(iconName: SvgImages.drawerSettings, title: 'setting', isSvg: true),
//   // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
//   MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
// ];

List<MenuItem> salesMenuTypeoneList = [
  MenuItem(
    iconName: SvgImages.Home,
    title: 'home',
    isSvg: true,
  ),
  MenuItem(iconName: SvgImages.drawer3D, title: '3d_view', isSvg: true),
  MenuItem(
      iconName: SvgImages.quickOrderIcon, title: 'quick_order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'my_order', isSvg: true),
  // MenuItem(
  //     iconName: SvgImages.drawerAppointment, title: 'appointment', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];
List<MenuItem> salesMenuTypetwoList = [
  MenuItem(iconName: SvgImages.findFabric, title: 'find_fabric', isSvg: true),
  MenuItem(iconName: SvgImages.drawer3D, title: '3d_view', isSvg: true),
  MenuItem(
      iconName: SvgImages.quickOrderIcon, title: 'quick_order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'my_order', isSvg: true),
  // MenuItem(
  //     iconName: SvgImages.drawerAppointment, title: 'appointment', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];

List<MenuItem> managerMenuTypeoneList = [
  MenuItem(
    iconName: SvgImages.Home,
    title: 'home',
    isSvg: true,
  ),
  MenuItem(iconName: SvgImages.DashBoard, title: 'dashboard', isSvg: true),
  MenuItem(iconName: SvgImages.drawer3D, title: '3d_view', isSvg: true),
  MenuItem(
      iconName: SvgImages.quickOrderIcon, title: 'quick_order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'my_order', isSvg: true),
  // MenuItem(
  //     iconName: SvgImages.drawerAppointment, title: 'appointment', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];
List<MenuItem> managerMenuTypetwoList = [
  MenuItem(iconName: SvgImages.findFabric, title: 'find_fabric', isSvg: true),
  MenuItem(iconName: SvgImages.DashBoard, title: 'dashboard', isSvg: true),
  MenuItem(iconName: SvgImages.drawer3D, title: '3d_view', isSvg: true),
  MenuItem(
      iconName: SvgImages.quickOrderIcon, title: 'quick_order', isSvg: true),
  MenuItem(iconName: SvgImages.drawerMyOrder, title: 'New My Order', isSvg: true),
  // MenuItem(
  //     iconName: SvgImages.drawerAppointment, title: 'appointment', isSvg: true),
  // MenuItem(iconName: SvgImages.drawerHelp, title: 'help', isSvg: true),
  MenuItem(iconName: SvgImages.drawerLogout, title: 'logout', isSvg: true),
];
