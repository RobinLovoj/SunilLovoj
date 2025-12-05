part of 'splash_bloc.dart';

abstract class SplashEvent extends Equatable {
  const SplashEvent();

  @override
  List<Object> get props => [];
}

class SplashGetPrivacyEvent extends SplashEvent {
  final BuildContext context;
  final HtmlType? htmlType;

  const SplashGetPrivacyEvent({
    required this.context,
    this.htmlType,
  });

  @override
  List<Object> get props => [context, htmlType ?? ''];
}
