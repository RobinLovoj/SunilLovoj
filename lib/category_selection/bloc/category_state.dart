import 'package:equatable/equatable.dart';
import '../../auth/state/auth_bloc_state.dart';
import '../../root/api_status_enum/api_status_enum.dart';
import '../model/category_model.dart';

class CategoryState extends AuthBlocState implements EquatableMixin {
  const CategoryState({
    this.categoryModel,
    this.apiStatusEnum,
  });

  final CategoryModel? categoryModel;
  final ApiStatusEnum? apiStatusEnum;

  @override
  List<Object> get props => [];
}

class CategoryLoadingState extends AuthBlocState {}
