import 'package:equatable/equatable.dart';
import 'package:lovoj/category_selection/model/image.dart';

class CategoryImages with EquatableMixin {
  String? id;
  String? category;
  List<Images>? images;
  int? v;
  String? subTittle;
  String? titleImages;

  CategoryImages({
    this.id,
    this.category,
    this.images,
    this.v,
    this.subTittle,
    this.titleImages,
  });

  @override
  List<Object?> get props => [id, category, images, v];

  CategoryImages copyWith({
    String? id,
    String? category,
    List<Images>? images,
    int? v,
  }) =>
      CategoryImages(
        id: id ?? this.id,
        category: category ?? this.category,
        images: images ?? this.images,
        v: v ?? this.v,
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'category': category,
        'Images': images,
        '__v': v,
      };

  factory CategoryImages.fromJson(Map<String, dynamic> json) => CategoryImages(
        id: json['_id'] as String?,
        category: json['category'] as String?,
        subTittle: json['subtitle'] as String?,
        titleImages: json['titleImages'] as String?,
        images: (json['Images'] as List<dynamic>?)
            ?.map((e) => Images.fromJson(e as Map<String, dynamic>))
            .toList(),
        v: json['__v'] as int?,
      );
}
