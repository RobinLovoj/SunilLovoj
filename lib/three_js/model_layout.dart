// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/app_bar/reusable_appbar.dart';
// import 'package:lovoj/three_js/model_viewer.dart';

// class ModelLayout extends HookWidget {
//   const ModelLayout({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var tileX = useState<double>(5);
//     var tileY = useState<double>(5);
//     var rotation = useState<double>(0);
//     var selected = useState<String>('TrenchCoat');
//     // var selectedTexture = useState<String>('');
//     return Scaffold(
//       appBar: ReusableAppBar(
//         leading: ReusablebackButton(),
//         centerTitle: false,
//         title: ReusableText(
//           text: "Custom Model Viewer",
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//       body: SafeArea(
//         child: SizedBox(
//           width: double.maxFinite,
//           height: double.maxFinite,
//           child: Stack(
//             children: [
//               SizedBox(
//                 width: MediaQuery.sizeOf(context).width,
//                 height: 520.h,
//                 child: WebglModifierSimplifier(
//                   width: 360.w,
//                   height: 520.h,
//                   selected: selected.value,
//                   tileX: tileX.value,
//                   tileY: tileY.value,
//                   rotation: rotation.value,
//                   glbList: [
//                     GlbListClass(
//                       modelName: 'TrenchCoat',
//                       src: 'assets/glb/TrenchCoat.glb',
//                       texture: 'assets/glb/check_green.png',
//                     ),
//                     GlbListClass(
//                       modelName: 'TrenchCoat_Pants',
//                       src: 'assets/glb/TrenchCoat_Pants.glb',
//                       texture: 'assets/glb/grey_check.png',
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 top: 10,
//                 left: 10,
//                 child: GestureDetector(
//                   onTap: () {
//                     selected.value = selected.value == 'TrenchCoat_Pants' ? 'TrenchCoat' : 'TrenchCoat_Pants';
//                   },
//                   child: Container(
//                     width: 120.w,
//                     padding: EdgeInsets.all(4.w),
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: selected.value == 'TrenchCoat_Pants' ? Colors.green : Colors.grey,
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                     child: Text(
//                       "Pant",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18.sp,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               // Positioned(
//               //   top: 10,
//               //   right: 10,
//               //   child: GestureDetector(
//               //     onTap: () {},
//               //     child: Container(
//               //       width: 120.w,
//               //       padding: EdgeInsets.all(6.w),
//               //       alignment: Alignment.center,
//               //       decoration: BoxDecoration(
//               //         color: Colors.grey,
//               //         borderRadius: BorderRadius.circular(12.r),
//               //       ),
//               //       child: Text(
//               //         "Pick Texture",
//               //         style: TextStyle(
//               //           color: Colors.white,
//               //           fontSize: 20.sp,
//               //         ),
//               //       ),
//               //     ),
//               //   ),
//               // ),
//               Positioned(
//                 bottom: 5,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 20.w),
//                   width: double.maxFinite,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("Tile-X ${tileX.value.toStringAsFixed(0)}"),
//                       Slider.adaptive(
//                         min: 1,
//                         max: 40,
//                         value: tileX.value.toDouble(),
//                         activeColor: Color.fromARGB(100, 255, 0, 255),
//                         onChanged: (value) {
//                           tileX.value = value;
//                         },
//                       ),
//                       SizedBox(
//                         height: 5,
//                       ),
//                       Text("Tile-Y ${tileY.value.toStringAsFixed(0)}"),
//                       Slider.adaptive(
//                         min: 1,
//                         max: 40,
//                         value: tileY.value.toDouble(),
//                         activeColor: Color.fromARGB(100, 255, 0, 255),
//                         onChanged: (value) {
//                           tileY.value = value;
//                         },
//                       ),
//                       SizedBox(
//                         height: 5,
//                       ),
//                       Text("Rotation ${rotation.value.toStringAsFixed(0)}"),
//                       Slider.adaptive(
//                         min: 0,
//                         max: 360,
//                         divisions: 45,
//                         allowedInteraction: SliderInteraction.slideOnly,
//                         activeColor: Color.fromARGB(100, 255, 0, 255),
//                         value: rotation.value.toDouble(),
//                         onChanged: (value) {
//                           rotation.value = value;
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
