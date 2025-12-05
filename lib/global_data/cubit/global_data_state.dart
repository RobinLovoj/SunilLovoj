part of 'global_data_cubit.dart';

@JsonSerializable()
class GlobalDataState extends Equatable {
  final String? token;
  final String? storeNumber;
  final String? userId;
  final String? userName;
  final String? storeName;
  final String? storeType;
  final String? storeEmail;
  final String? storeMobile;
  final String? storeCity;
  final String? storeExperience;
  final String? profileImage;
  final String? storeImage;
  final String? profession;
  final String? shopName;
  final String? shopAdress;
  final LoginModel? loginModel;
  final bool? isHomeSearchPage;
  @JsonKey(name: 'privacy_policy')
  final String? privacy_policy;
  @JsonKey(name: 'terms_of_use')
  final String? terms_of_use;

  const GlobalDataState({
    this.token,
    this.storeNumber,
    this.userId,
    this.userName,
    this.storeName,
    this.storeType,
    this.storeEmail,
    this.storeMobile,
    this.storeCity,
    this.storeExperience,
    this.profileImage,
    this.storeImage,
    this.profession,
    this.shopName,
    this.shopAdress,
    this.loginModel,
    this.isHomeSearchPage,
    this.privacy_policy,
    this.terms_of_use,
  });

  GlobalDataState copyWith({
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
    return GlobalDataState(
      token: token ?? this.token,
      storeNumber: storeNumber ?? this.storeNumber,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      storeName: storeName ?? this.storeName,
      storeType: storeType ?? this.storeType,
      storeEmail: storeEmail ?? this.storeEmail,
      storeMobile: storeMobile ?? this.storeMobile,
      storeCity: storeCity ?? this.storeCity,
      storeExperience: storeExperience ?? this.storeExperience,
      profileImage: profileImage ?? this.profileImage,
      storeImage: storeImage ?? this.storeImage,
      profession: profession ?? this.profession,
      shopName: shopName ?? this.shopName,
      shopAdress: shopAdress ?? this.shopAdress,
      loginModel: loginModel ?? this.loginModel,
      isHomeSearchPage: isHomeSearchPage ?? this.isHomeSearchPage,
      privacy_policy: privacy_policy ?? this.privacy_policy,
      terms_of_use: terms_of_use ?? this.terms_of_use,
    );
  }

  @override
  List<Object?> get props => [
        token,
        storeNumber,
        userId,
        userName,
        storeName,
        storeType,
        storeEmail,
        storeMobile,
        storeCity,
        storeExperience,
        profileImage,
        storeImage,
        profession,
        shopName,
        shopAdress,
        loginModel,
        isHomeSearchPage,
        privacy_policy,
        terms_of_use,
      ];

  factory GlobalDataState.fromJson(Map<String, dynamic> json) => _$GlobalDataStateFromJson(json);

  Map<String, dynamic> toJson() => _$GlobalDataStateToJson(this);
}
