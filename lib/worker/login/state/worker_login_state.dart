// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class WorkerLoginState extends AuthBlocState {
  final String? email;
  final String? password;
  final String? role;
  final LoginModel? workerLoginModel;
  final bool? isAuthorized;
  final ApiStatusEnum? apiStatusEnum;
  WorkerLoginState({
    this.email,
    this.password,
    this.role,
    this.workerLoginModel,
    this.isAuthorized,
    this.apiStatusEnum,
  });

  WorkerLoginState copyWith({
    String? email,
    String? password,
    String? role,
    ApiStatusEnum? apiStatusEnum,
    LoginModel? workerLoginModel,
    bool? isAuthorized,
  }) {
    return WorkerLoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
      workerLoginModel: workerLoginModel ?? this.workerLoginModel,
      isAuthorized: isAuthorized ?? this.isAuthorized,
    );
  }

  @override
  List<Object> get props => [email ?? '', password ?? '', role ?? ''];
}
