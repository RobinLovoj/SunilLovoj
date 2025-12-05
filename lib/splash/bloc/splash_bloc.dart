import 'dart:async';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/html_view/html_viewer.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final Dio _dio;

  SplashBloc({Dio? dio})
      : _dio = dio ?? Dio(),
        super(SplashInitial()) {
    on<SplashGetPrivacyEvent>(_getPrivacy);
  }

  Future<void> _getPrivacy(
    SplashGetPrivacyEvent event,
    Emitter<SplashState> emit,
  ) async {
    emit(SplashLoading());

    try {
      // If specific type requested, only fetch that one
      if (event.htmlType != null) {
        await _fetchSingleContent(event.htmlType!, event.context, emit);
      } else {
        // Otherwise fetch both
        await _fetchAllContent(event.context, emit);
      }
    } catch (e) {
      emit(SplashError('Failed to load content: ${e.toString()}'));
      debugPrint("Error Getting Terms and Policies: $e");
    }
  }

  Future<void> _fetchSingleContent(
    HtmlType htmlType,
    BuildContext context,
    Emitter<SplashState> emit,
  ) async {
    final url = htmlType == HtmlType.PRIVACY_POLICY
        ? 'https://d12hs8wunnl6k1.cloudfront.net/privacy-policy.html'
        : 'https://d12hs8wunnl6k1.cloudfront.net/terms-of-use.html';

    final response = await _dio.get(url);

    if (response.statusCode == 200) {
      final processedContent = _processContent(response.data.toString(), htmlType);

      if (htmlType == HtmlType.PRIVACY_POLICY) {
        context.read<GlobalDataCubit>().update(
              privacy_policy: processedContent,
            );
      } else {
        context.read<GlobalDataCubit>().update(
              terms_of_use: processedContent,
            );
      }

      emit(SplashPrivacySuccess(
        privacyPolicy: htmlType == HtmlType.PRIVACY_POLICY ? processedContent : null,
        termsOfUse: htmlType == HtmlType.TERMS_OF_USE ? processedContent : null,
      ));
    } else {
      throw Exception('Failed to load ${htmlType.name}');
    }
  }

  Future<void> _fetchAllContent(
    BuildContext context,
    Emitter<SplashState> emit,
  ) async {
    try {
      final responses = await Future.wait([
        _dio.get('https://d12hs8wunnl6k1.cloudfront.net/privacy-policy.html'),
        _dio.get('https://d12hs8wunnl6k1.cloudfront.net/terms-of-use.html'),
      ]);

      final privacyContent = _processContent(responses[0].data.toString(), HtmlType.PRIVACY_POLICY);
      final termsContent = _processContent(responses[1].data.toString(), HtmlType.TERMS_OF_USE);

      context.read<GlobalDataCubit>().update(
            privacy_policy: privacyContent,
          );

      context.read<GlobalDataCubit>().update(
            terms_of_use: termsContent,
          );

      emit(SplashPrivacySuccess(
        privacyPolicy: privacyContent,
        termsOfUse: termsContent,
      ));
    } catch (e) {
      // Try to fetch at least one if both fail
      try {
        await _fetchSingleContent(HtmlType.PRIVACY_POLICY, context, emit);
      } catch (_) {
        rethrow;
      }
    }
  }

  String _processContent(String content, HtmlType htmlType) {
    return content.replaceAll('href=', 'target="_blank" href=').replaceAll(
          '<title>${htmlType == HtmlType.PRIVACY_POLICY ? 'Document' : 'Terms Of Use'}</title>',
          '',
        );
  }
}
