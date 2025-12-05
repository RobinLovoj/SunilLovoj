// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/app_bar/reusable_appbar.dart';
// import 'package:lovoj/native_view/model/model_3d.dart';
// import 'package:lovoj/native_view/widget/model_manager.dart';
// import 'package:lovoj/native_view/widget/tiling_manager.dart';

// class FlutterNativeView extends HookWidget {
//   const FlutterNativeView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: ReusableAppBar(
//         title: ReusableText(text: "Native View"),
//         leading: ReusablebackButton(),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               flex: 6,
//               child: ModelManagerWidget(
//                 model3d: Model3d(
//                   tileX: 5.0,
//                   tileY: 5.0,
//                   rotationAxis: 0,
//                   selectedModelName: "TrenchCoat",
//                   models: [
//                     GLBModel(
//                         name: "TrenchCoat",
//                         modelPath: "https://lovojs3.s3.ap-south-1.amazonaws.com/website/TrenchCoat.glb",
//                         textureName: "https://lovojs3.s3.ap-south-1.amazonaws.com/fabImage/1741787357123.jpg",
//                         roughness: 0.8)
//                   ],
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 3,
//               child: TilingManagerWidget(
//                 defaultSelectedModel: 'TrenchCoat',
//                 defaultTileX: 5.0,
//                 defaultTileY: 5.0,
//                 defaultRotation: 0,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
