import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:lovoj/native_view/model/model_3d.dart';

class ModelManagerWidget extends HookWidget {
  final Model3d model3d;
  const ModelManagerWidget({super.key, required this.model3d});

  @override
  Widget build(BuildContext context) {
    const String viewType = 'Native-View';
    return Platform.isIOS
        ? UiKitView(
            key: UniqueKey(),
            viewType: viewType,
            creationParams: model3d.toJson(),
            creationParamsCodec: const StandardMessageCodec(),
          )
        : Platform.isAndroid
            ? AndroidView(
                viewType: viewType,
                creationParams: {"modelUrl": model3d.models.first.modelPath},
                creationParamsCodec: const StandardMessageCodec(),
              )
            : SizedBox.shrink();
  }
}
