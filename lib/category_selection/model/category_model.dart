import 'package:equatable/equatable.dart';
import 'category_images.dart';

class CategoryModel with EquatableMixin {
  bool? success;
  List<CategoryImages>? categoryImages;

  CategoryModel({
    this.success,
    this.categoryImages,
  });

  @override
  List<Object?> get props => [success, categoryImages];

  CategoryModel copyWith({
    bool? success,
    List<CategoryImages>? categoryImages,
  }) {
    return CategoryModel(
      success: success ?? this.success,
      categoryImages: categoryImages ?? this.categoryImages,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'categoryImages': categoryImages,
    };
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      success: json['success'] as bool?,
      categoryImages: (json['categoryImages'] as List<dynamic>?)
          ?.map((e) => CategoryImages.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
