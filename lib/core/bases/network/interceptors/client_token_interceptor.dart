import 'dart:async';

import 'package:farmer/core/bases/network/interceptors/host_interceptor.dart';
import 'package:farmer/core/bases/network/interceptors/info_interceptor.dart';
import 'package:farmer/core/bases/network/interceptors/response_interceptor.dart';
import 'package:farmer/core/mobile_info/mobile_info.dart';
import 'package:farmer/core/tokens.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ClientTokenInterceptor extends Interceptor {
  ClientTokenInterceptor({required this.dio});

  final Dio dio;
  static Completer<void> _tokenFetchCompleter = Completer();
  static bool _isFetching = false;

  @override
  void onRequest(options, handler) async {
    late final String? token;

    !_isFetching
        ? Tokens.client ??= await _fetchClientToken()
        : await _tokenFetchCompleter.future;
    token = Tokens.client;

    options.headers['Authorization'] = 'Bearer $token';

    handler.next(options);
  }

  Future<String?> _fetchClientToken() async {
    _isFetching = true;

    final dio = Dio(BaseOptions())
      ..interceptors.addAll([
        HostInterceptor(),
        InfoInterceptor(),
        if (kDebugMode)
          PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
          ),
        ResponseInterceptor(),
      ]);

    final res = await dio.post(
      '/connect/token',
      data: {
        'client_id': clientId,
        'client_secret': clientSecret,
        'grant_type': 'client_credentials',
        'scope': 'openid offline_access profile gateway_api roles email phone',
      },
    );
    _isFetching = false;
    _tokenFetchCompleter.complete();
    _tokenFetchCompleter = Completer<void>();

    return res.data['access_token'];
  }
}
