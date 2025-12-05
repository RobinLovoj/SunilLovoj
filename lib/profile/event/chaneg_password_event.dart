// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:lovoj/profile/bloc/profile_bloc.dart';

// class ChangePasswordProfileEvent extends ProfileEvent {
//   final ApiStatusEnum? apiStatusEnum;
//   final String? currentPassword;
//   final String? newPassword;

//   final BuildContext? context;
//   final String? token;
//   ChangePasswordProfileEvent({
//     this.apiStatusEnum,
//     this.currentPassword,
//     this.newPassword,
//     this.context,
//     this.token,
//   }): super();

//   ChangePasswordProfileEvent copyWith({
//     ApiStatusEnum? apiStatusEnum,
//     String? currentPassword,
//     String? newPassword,
//     BuildContext? context,
//     String? token,
//   }) {
//     return ChangePasswordProfileEvent(
//       apiStatusEnum: apiStatusEnum ?? this.apiStatusEnum,
//       currentPassword: currentPassword ?? this.currentPassword,
//       newPassword: newPassword ?? this.newPassword,
//       context: context ?? this.context,
//       token: token ?? this.token,
//     );
//   }
// }

// class ChangePasswordProfileEvent extends AuthBlocEvent {
//   final String? currentPassword;
//   final String? newPassword;
//   final String? token;
//   final BuildContext? context;

//   ChangePasswordProfileEvent({
//     this.currentPassword,
//     this.newPassword,
//     this.context,
//     this.token,
//   });
// }

class ChangePasswordProfileEvent extends ProfileEvent {
  final String? currentPassword;
  final String? newPassword;

  ChangePasswordProfileEvent({
    this.currentPassword,
    this.newPassword,
  });

  ChangePasswordProfileEvent copyWith({
    String? currentPassword,
    String? newPassword,
  }) {
    return ChangePasswordProfileEvent(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
    );
  }
}
