class Model3d {
  final double tileX;
  final double tileY;
  final double rotationAxis;
  final String selectedModelName;
  final List<GLBModel> models;

  Model3d({
    required this.tileX,
    required this.tileY,
    required this.rotationAxis,
    required this.selectedModelName,
    required this.models,
  });

  factory Model3d.fromJson(Map<String, dynamic> json) {
    return Model3d(
      tileX: (json['tileX'] as num).toDouble(),
      tileY: (json['tileY'] as num).toDouble(),
      rotationAxis: (json['rotationAxis'] as num).toDouble(),
      selectedModelName: json['selectedModelName'],
      models: (json['models'] as List).map((item) => GLBModel.fromJson(item)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'tileX': tileX,
        'tileY': tileY,
        'rotationAxis': rotationAxis,
        'selectedModelName': selectedModelName,
        'models': models.map((m) => m.toJson()).toList(),
      };
}

class GLBModel {
  final String name;
  final String modelPath;
  final String? textureName;
  final double roughness;

  GLBModel({
    required this.name,
    required this.modelPath,
    required this.textureName,
    required this.roughness,
  });

  factory GLBModel.fromJson(Map<String, dynamic> json) {
    return GLBModel(
      name: json['name'] ?? '',
      modelPath: json['modelPath'],
      textureName: json['textureName'],
      roughness: (json['roughness'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'modelPath': modelPath,
        'textureName': textureName,
        'roughness': roughness,
      };
}
