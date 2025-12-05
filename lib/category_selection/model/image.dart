import 'package:equatable/equatable.dart';

class Images with EquatableMixin {
  String? designerImage;

  Images({
    this.designerImage,
  });

  @override
  List<Object?> get props => [designerImage];

  Images copyWith({
    String? designerImage,
  }) {
    return Images(
      designerImage: designerImage ?? this.designerImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'designerImage': designerImage,
    };
  }

  factory Images.fromJson(Map<String, dynamic> json) {
    return Images(
      designerImage: json['designerImage'] as String?,
    );
  }
}
