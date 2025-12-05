import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'global_data_state.dart';
part 'global_data_cubit.g.dart';

class GlobalDataCubit extends HydratedCubit<GlobalDataState> {
  GlobalDataCubit() : super(GlobalDataState());

  String? get token => state.token;
  String? get storeNumber => state.storeNumber;
  String? get userId => state.userId;
  String? get userName => state.userName;
  String? get storeName => state.storeName;
  String? get storeType => state.storeType;
  String? get storeEmail => state.storeEmail;
  String? get storeMobile => state.storeMobile;
  String? get storeCity => state.storeCity;
  String? get storeExperience => state.storeExperience;
  String? get profileImage => state.profileImage;
  String? get storeImage => state.storeImage;
  String? get profession => state.profession;
  String? get shopName => state.shopName;
  String? get shopAdress => state.shopAdress;
  LoginModel? get loginModel => state.loginModel;
  bool? get isHomeSearchPage => state.isHomeSearchPage;
  String? get privacy_policy => state.privacy_policy;
  String? get terms_of_use => state.terms_of_use;

  void update({
    String? token,
    String? storeNumber,
    String? userId,
    String? userName,
    String? storeName,
    String? storeType,
    String? storeEmail,
    String? storeMobile,
    String? storeCity,
    String? storeExperience,
    String? profileImage,
    String? storeImage,
    String? profession,
    String? shopName,
    String? shopAdress,
    LoginModel? loginModel,
    bool? isHomeSearchPage,
    String? privacy_policy,
    String? terms_of_use,
  }) {
    emit(state.copyWith(
      token: token,
      storeNumber: storeNumber,
      userId: userId,
      userName: userName,
      storeName: storeName,
      storeType: storeType,
      storeEmail: storeEmail,
      storeMobile: storeMobile,
      storeCity: storeCity,
      storeExperience: storeExperience,
      profileImage: profileImage,
      storeImage: storeImage,
      profession: profession,
      shopName: shopName,
      shopAdress: shopAdress,
      loginModel: loginModel,
      isHomeSearchPage: isHomeSearchPage,
      privacy_policy: privacy_policy,
      terms_of_use: terms_of_use,
    ));
  }

   @override
  Future<void> clear() async {
    await super.clear();
    emit(const GlobalDataState());
  }

  @override
  GlobalDataState? fromJson(Map<String, dynamic> json) {
    return GlobalDataState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(GlobalDataState state) {
    return state.toJson();
  }
}
