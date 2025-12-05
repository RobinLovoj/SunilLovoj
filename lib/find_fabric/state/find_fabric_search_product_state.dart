// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lovoj/find_fabric/model/find_fabric_search_model/find_fabric_search_product_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

import 'find_fabric_state.dart';

class FindFabricSearchProductState extends FindFabricHomeState {
  final ApiStatusEnum? apiStatusEnum;
  final bool? isLike;
  final FindFabricSearchProductModel? findFabricSearchProductModel;
  FindFabricSearchProductState({
    this.apiStatusEnum,
    this.findFabricSearchProductModel,
    this.isLike,
  });
}
