import 'package:equatable/equatable.dart';
import '../../auth/event/auth_bloc_event.dart';
import '../model/category_model.dart';

class CategoryEvent extends AuthBlocEvent implements EquatableMixin {
  const CategoryEvent({this.categoryModel});
  final CategoryModel? categoryModel;
  @override
  List<Object> get props => [];
}
