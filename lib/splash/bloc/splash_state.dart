part of 'splash_bloc.dart';

abstract class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object> get props => [];
}

class SplashInitial extends SplashState {}

class SplashLoading extends SplashState {}

class SplashPrivacySuccess extends SplashState {
  final String? privacyPolicy;
  final String? termsOfUse;

  const SplashPrivacySuccess({this.privacyPolicy, this.termsOfUse});

  @override
  List<Object> get props => [
        privacyPolicy ?? '',
        termsOfUse ?? '',
      ];
}

class SplashError extends SplashState {
  final String message;

  const SplashError(this.message);

  @override
  List<Object> get props => [message];
}
