// import 'package:farmer/core/bases/network/interceptors/host_interceptor.dart';
// import 'package:farmer/core/bases/network/interceptors/info_interceptor.dart';
// import 'package:farmer/core/bases/network/interceptors/response_interceptor.dart';
// import 'package:farmer/core/mobile_info/mobile_info.dart';
// import 'package:farmer/core/routes/app_router.dart';
// import 'package:farmer/core/routes/app_router.gr.dart';
// import 'package:farmer/core/tokens.dart';
import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Intercepts requests to check token expiration and renew.
class TokenInterceptor extends Interceptor {
  @override
  void onRequest(options, handler) async {
    // if (Tokens.access != null) {
    //   final expiry = Tokens.accessExpiry!.millisecondsSinceEpoch;
    //   final diff = expiry - DateTime.now().millisecondsSinceEpoch;

    //   if (diff < 15000) {
    //     Response? resp;
    //     try {
    //       final dio = Dio()
    //         ..interceptors.addAll([
    //           HostInterceptor(),
    //           InfoInterceptor(),
    //           if (kDebugMode)
    //             PrettyDioLogger(
    //               requestHeader: true,
    //               requestBody: true,
    //               responseBody: true,
    //             ),
    //           ResponseInterceptor(),
    //         ]);

    //       dio.options.headers = options.headers;

    //       resp = await dio.post(
    //         '/connect/token',
    //         data: {
    //           'grant_type': 'refresh_token',
    //           'refresh_token': Tokens.refresh,
    //           'client_id': clientId,
    //           'client_secret': clientSecret,
    //         },
    //       );

    //       int? expiresIn = resp.data['expires_in'];
    //       String? accessToken = resp.data['access_token'];
    //       String? refreshToken = resp.data['refresh_token'];

    //       if (expiresIn != null && accessToken != null) {
    //         Tokens.save(accessToken, refreshToken, expiresIn);
    //       }
    //     } catch (err) {
    //       if (resp?.statusCode == 401 || resp?.statusCode == 403) {
    //         router.replaceAll([const Login()]);
    //       } else if (router.current.name != LoginTechnicalError.name) {
    //         router.push(
    //           LoginTechnicalError(
    //             message: err is DioException ? "" : err.toString(),
    //           ),
    //         );
    //       }
    //     }
    //   }
    // }

    handler.next(options);
  }
}
